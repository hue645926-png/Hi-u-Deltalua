#!/usr/bin/env python3
"""Resolve IFix signatures against the measured game's metadata/native type table.

Static analysis only: never execute game code or contact payload endpoints.
"""
from __future__ import annotations
import collections
import functools
import hashlib
import json
from pathlib import Path
import re
import struct
import sys

ROOT = Path(__file__).resolve().parent
CONFIG = {
    'header_seed': 0xA8C72D,
    'header_destinations': [0x10, 0x20, 0x30, 0x40, 0x50, 0x18, 0x28, 0x38,
                            0x48, 0x58, 8, 0xC0, 0xB8, 0xB0, 0xA8, 0x60,
                            0x70, 0x80, 0x90, 0xA0, 0x68, 0x78, 0x88, 0x98],
    'header_decode_rva': [0xB00AC6C, 0xB00B06C],
    'types_count_field_rva': 0xC98EAC0,
    'types_table_rva': 0xCA03800,
    'types_count': 89121,
    'byref_mask': 0x20000000,
    'metadata_version': 29,
    'reference_commit': '4741d46ba9cd6159c5d853eb9d6fc48b4bfa2b1a',
    'native_sha256': '02924578304c18e61fd84f0365a87e8f3b6fc628b1bf6da90dcece366b37cd9c',
    'metadata_sha256': 'b2eff588a822dad60fb4ce74004eed32ab9b6322e8b695814387548f2ac15561',
}
PRIMITIVES = {1:'System.Void', 2:'System.Boolean', 3:'System.Char', 4:'System.SByte',
    5:'System.Byte', 6:'System.Int16', 7:'System.UInt16', 8:'System.Int32', 9:'System.UInt32',
    10:'System.Int64', 11:'System.UInt64', 12:'System.Single', 13:'System.Double',
    14:'System.String', 0x16:'System.TypedReference', 0x18:'System.IntPtr',
    0x19:'System.UIntPtr', 0x1C:'System.Object'}


def digest(data):
    return hashlib.sha256(data).hexdigest()


def require(condition, message):
    if not condition:
        raise ValueError(message)


def normalize_header(data):
    require(len(data) >= 256 and struct.unpack_from('<II', data) == (0xEAB11BAF, 29),
            'Unexpected metadata signature/version')
    result = bytearray(data[:256])
    for index, destination in enumerate(CONFIG['header_destinations']):
        start, size = struct.unpack_from('<II', data, 8 + index * 8)
        start = ((start - 3 * index) & 0xFFFFFFFF) ^ (CONFIG['header_seed'] + index)
        size = ((size - 7 * index) & 0xFFFFFFFF) ^ (CONFIG['header_seed'] + 2 * index)
        require(256 <= start <= len(data) and start + size <= len(data), 'Metadata table outside file')
        struct.pack_into('<II', result, destination, start, size)
    return bytes(result)


def split_top(text):
    depth = 0
    start = 0
    pieces = []
    for index, char in enumerate(text):
        if char in '[<': depth += 1
        elif char in ']>': depth -= 1
        elif char == ',' and depth == 0:
            pieces.append(text[start:index].strip()); start = index + 1
        require(depth >= 0, 'Unbalanced type name')
    require(depth == 0, 'Unbalanced type name')
    pieces.append(text[start:].strip())
    return pieces


def clr_name(text):
    """Preserve generic arguments while dropping assembly qualifiers."""
    text = split_top(text)[0]
    begin = text.find('[')
    if begin < 0 or '`' not in text[:begin]:
        return text
    depth = 0
    end = None
    for index in range(begin, len(text)):
        if text[index] == '[': depth += 1
        elif text[index] == ']':
            depth -= 1
            if depth == 0:
                end = index
                break
    require(end is not None, 'Unterminated generic type')
    args = split_top(text[begin + 1:end])
    args = [clr_name(arg[1:-1] if arg.startswith('[') and arg.endswith(']') else arg) for arg in args]
    return text[:begin] + '<' + ','.join(args) + '>' + text[end + 1:]


def generic_arguments(name):
    begin = name.find('<')
    if begin < 0: return []
    depth = 0
    for index in range(begin, len(name)):
        if name[index] == '<': depth += 1
        elif name[index] == '>':
            depth -= 1
            if depth == 0: return split_top(name[begin + 1:index])
    raise ValueError('Invalid generic canonical name')


def csharp_type(name):
    return re.sub(r'`\d+', '', name).replace('+', '.')


class Native:
    def __init__(self):
        report = json.loads((ROOT / 'ipa-inspection/report.json').read_text())
        self.info = next(item for item in report['binaries'] if Path(item['extracted']).name == 'UnityFramework.macho')
        local = ROOT / 'ipa-inspection/UnityFramework.macho'
        self.data = (local if local.exists() else Path(self.info['extracted'])).read_bytes()
        require(digest(self.data) == self.info['sha256'] == CONFIG['native_sha256'], 'Native binary hash mismatch')

    def offset(self, rva, length=1):
        for segment in self.info['segments']:
            delta = rva - segment['va']
            if 0 <= delta and delta + length <= segment['filesize']:
                return segment['fileoff'] + delta
        raise ValueError('Unmapped native RVA ' + hex(rva))

    def unpack(self, fmt, rva):
        return struct.unpack_from(fmt, self.data, self.offset(rva, struct.calcsize(fmt)))


def emulate_header(native, metadata):
    """Interpret only the measured integer header-decoder instructions, never native code."""
    sys.path.insert(0, str(ROOT / 'tools/python-deps'))
    import capstone
    dis = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
    first, end = CONFIG['header_decode_rva']
    offset = native.offset(first, end-first)
    code = native.data[offset:offset+end-first]
    registers = {}
    result = bytearray(256)
    result[:8] = metadata[:8]
    instructions = list(dis.disasm_lite(code, first))
    require(len(instructions) * 4 == len(code), 'Header decoder instruction gap')
    for address, size, op, operand in instructions:
        if op in ('ldr', 'str'):
            match = re.fullmatch(r'(w\d+), \[(x\d+), #(0x[0-9a-f]+|\d+)\]', operand)
            require(match is not None, 'Unsupported header memory instruction')
            reg, base, disp = match.groups(); displacement = int(disp, 0)
            if op == 'ldr':
                require(base == 'x21', 'Unexpected source base')
                registers[reg] = struct.unpack_from('<I', metadata, displacement)[0]
            else:
                require(base == 'x0', 'Unexpected destination base')
                struct.pack_into('<I', result, displacement, registers[reg])
        else:
            args = [part.strip() for part in operand.split(',')]
            reg = args[0]
            def value(argument):
                return int(argument[1:], 0) if argument.startswith('#') else registers[argument]
            if op == 'mov': registers[reg] = value(args[1])
            elif op == 'movk':
                shift = int(args[2].split('#')[1], 0)
                registers[reg] = (registers[reg] & ~(0xFFFF << shift)) | (value(args[1]) << shift)
            elif op in ('sub', 'add', 'eor', 'orr'):
                left, right = value(args[1]), value(args[2])
                registers[reg] = {'sub':lambda:left-right, 'add':lambda:left+right,
                                  'eor':lambda:left^right, 'orr':lambda:left|right}[op]() & 0xFFFFFFFF
            else: raise ValueError('Unsupported header operation ' + op)
    return bytes(result), {'rva_start': hex(first), 'rva_end_exclusive': hex(end),
                          'instructions': len(instructions), 'machine_code_sha256': digest(code)}


class Metadata:
    def __init__(self, native):
        self.native = native
        self.data = (ROOT / 'ipa-inspection/global-metadata.dat').read_bytes()
        require(digest(self.data) == CONFIG['metadata_sha256'], 'Metadata differs from measured build')
        self.header = normalize_header(self.data)
        emulated, self.header_proof = emulate_header(native, self.data)
        require(emulated == self.header, 'Formula disagrees with actual native header decoder')
        self.strings, self.string_size = struct.unpack_from('<II', self.header, 0x18)
        self.types = self.table(0xA0, '<8i8i8H2I')
        self.methods = self.table(0x30, '<5iI4H')
        self.parameters = self.table(0x58, '<iIi')
        self.fields = self.table(0x60, '<iiI')
        self.generic_parameters = self.table(0x68, '<iIhhHH')
        self.generic_containers = self.table(0x78, '<4i')
        self.images = self.table(0xA8, '<10i')
        count, table = native.unpack('<QQ', CONFIG['types_count_field_rva'])
        require((count, table) == (CONFIG['types_count'], CONFIG['types_table_rva']), 'Native type table mismatch')
        self.native_types = [native.unpack('<QI', native.unpack('<Q', table + i*8)[0]) for i in range(count)]
        self.byval = {}
        for index, record in enumerate(self.types):
            byval = record[2]
            require(0 <= byval < count and self.native_types[byval][0] == index,
                    'Metadata/native type identity mismatch at ' + str(index))
            require(byval not in self.byval, 'Duplicate byval type')
            self.byval[byval] = index
        self.method_index = collections.defaultdict(list)
        for index, record in enumerate(self.methods):
            require(0 <= record[1] < len(self.types), 'Invalid method declaring type')
            require(record[3] >= -1 and record[3] + record[9] <= len(self.parameters), 'Invalid parameter range')
            self.method_index[(self.definition_name(record[1]), self.string(record[0]), record[9])].append(index)

    def table(self, header_offset, fmt):
        start, size = struct.unpack_from('<II', self.header, header_offset)
        width = struct.calcsize(fmt)
        require(size % width == 0 and start + size <= len(self.data), 'Invalid table layout')
        return list(struct.iter_unpack(fmt, self.data[start:start+size]))

    @functools.lru_cache(maxsize=None)
    def string(self, index):
        require(0 <= index < self.string_size, 'Invalid metadata string index')
        start = self.strings + index
        end = self.data.find(b'\0', start, self.strings + self.string_size)
        require(end >= start, 'Unterminated metadata string')
        return self.data[start:end].decode('utf-8')

    @functools.lru_cache(maxsize=None)
    def definition_name(self, index):
        record = self.types[index]
        name, namespace = self.string(record[0]), self.string(record[1])
        if record[3] >= 0:
            parent = self.byval.get(record[3])
            require(parent is not None and parent != index, 'Unresolved declaring type')
            return self.definition_name(parent) + '+' + name
        return (namespace + '.' if namespace else '') + name

    @functools.lru_cache(maxsize=None)
    def type_at_pointer(self, pointer):
        data, flags = self.native.unpack('<QI', pointer)
        return self.type_record(data, flags)

    @functools.lru_cache(maxsize=None)
    def type_name(self, index):
        require(0 <= index < len(self.native_types), 'Invalid native type index')
        return self.type_record(*self.native_types[index])

    def type_record(self, data, flags):
        kind = (flags >> 16) & 255
        if kind in PRIMITIVES: name = PRIMITIVES[kind]
        elif kind in (0x11, 0x12): name = self.definition_name(data)
        elif kind == 0x0F: name = self.type_at_pointer(data) + '*'
        elif kind == 0x10: name = self.type_at_pointer(data) + '&'
        elif kind == 0x1D: name = self.type_at_pointer(data) + '[]'
        elif kind == 0x14:
            element, rank = self.native.unpack('<QB', data)
            require(1 <= rank <= 32, 'Invalid array rank')
            name = self.type_at_pointer(element) + '[' + ','*(rank-1) + ']'
        elif kind in (0x13, 0x1E):
            number = self.generic_parameters[data][4]
            name = ('!!' if kind == 0x1E else '!') + str(number)
        elif kind == 0x15:
            definition, inst = self.native.unpack('<QQ', data)
            count, args = self.native.unpack('<I4xQ', inst)
            require(0 < count <= 64, 'Invalid generic argument count')
            values = [self.type_at_pointer(self.native.unpack('<Q', args + i*8)[0]) for i in range(count)]
            name = self.type_at_pointer(definition) + '<' + ','.join(values) + '>'
        else: raise ValueError('Unsupported native type kind ' + hex(kind))
        if flags & CONFIG['byref_mask']: name += '&'
        return name

    def resolve_method(self, patch, method):
        owner = clr_name(patch['types'][method['declType']])
        class_args = generic_arguments(owner)
        owner_definition = owner.split('<', 1)[0]
        method_args = [clr_name(patch['types'][index]) for index in method.get('typeArgs', [])]
        expected = [clr_name(parameter['name'] if parameter['isName'] else patch['types'][parameter['id']])
                    for parameter in method['params']]
        def substitute(name):
            def replace(match):
                collection = method_args if match.group(1) == '!!' else class_args
                number = int(match.group(2))
                return collection[number] if number < len(collection) else match.group(0)
            return re.sub(r'(!!|!)(\d+)', replace, name)
        ids = self.method_index.get((owner_definition, method['name'], len(expected)), [])
        found = []
        for index in ids:
            row = self.methods[index]
            container = self.generic_containers[row[4]] if row[4] >= 0 else None
            if (container[1] if container else 0) != len(method_args): continue
            generic_names = {}
            if container:
                generic_names = {self.string(self.generic_parameters[container[3]+i][1]): '!!'+str(i)
                                 for i in range(container[1])}
            parameters = [substitute(self.type_name(self.parameters[row[3]+i][2])) for i in range(row[9])]
            wanted = [substitute(generic_names.get(value, value)) for value in expected]
            if parameters != wanted: continue
            found.append((index, row, parameters))
        if len(found) != 1:
            return {'resolved': False, 'owner': owner, 'name': method['name'], 'parameters': expected,
                    'candidate_count': len(ids), 'exact_matches': len(found),
                    'candidates': [{'metadata_method_index': i, 'return_type': substitute(self.type_name(row[2])),
                                    'is_static': bool(row[6] & 0x10), 'token': hex(row[5])}
                                   for i, row, parameters in found]}
        index, row, parameters = found[0]
        return_type = substitute(self.type_name(row[2]))
        return {'resolved': True, 'metadata_method_index': index, 'token': hex(row[5]),
                'owner': owner, 'name': method['name'], 'return_type': return_type,
                'parameters': parameters,
                'parameter_names': [self.string(self.parameters[row[3]+i][0]) for i in range(row[9])],
                'is_static': bool(row[6] & 0x10), 'flags': hex(row[6]),
                'return_type_index': row[2], 'generic_arguments': method_args,
                'signature': return_type + ' ' + owner + '::' + method['name'] + '(' + ', '.join(parameters) + ')'}

    def resolve_field(self, patch, field):
        owner = clr_name(patch['types'][field['declType']])
        wanted = owner.split('<', 1)[0]
        candidates = [i for i in range(len(self.types)) if self.definition_name(i) == wanted]
        if len(candidates) != 1:
            return {'resolved': False, 'owner': owner, 'name': field['name']}
        definition = candidates[0]
        row = self.types[definition]
        found = [i for i in range(row[8], row[8] + row[18]) if self.string(self.fields[i][0]) == field['name']]
        if len(found) != 1:
            return {'resolved': False, 'owner': owner, 'name': field['name']}
        index = found[0]
        record = self.fields[index]
        arguments = generic_arguments(owner)
        def replace(match):
            number = int(match.group(1))
            return arguments[number] if number < len(arguments) else match.group(0)
        typename = re.sub(r'(?<!!)' + r'!(\d+)', replace, self.type_name(record[1]))
        return {'resolved': True, 'owner': owner, 'name': field['name'], 'field_type': typename,
                'metadata_field_index': index, 'token': hex(record[2]),
                'is_static': bool(self.native_types[record[1]][1] & 0x10),
                'signature': typename + ' ' + owner + '::' + field['name']}


def main():
    sys.path.insert(0, str(ROOT / 'tools'))
    from ifix_decompile import Decomp, G2N
    from ifix_stack_cfg import validate, return_arities
    native = Native()
    metadata = Metadata(native)
    out = ROOT / 'readable-v6/IFix'
    out.mkdir(parents=True, exist_ok=True)
    report = {'metadata_sha256': digest(metadata.data), 'native_sha256': digest(native.data),
              'native_uuid': native.info['uuid'], 'header_proof': metadata.header_proof,
              'counts': {'type_definitions': len(metadata.types), 'methods': len(metadata.methods),
                         'parameters': len(metadata.parameters), 'native_types': len(metadata.native_types)},
              'all_type_definition_identities_verified': True, 'patches': []}
    # Resolve every native type once; a failure is explicit, never silently guessed.
    errors = []
    for index in range(len(metadata.native_types)):
        try: metadata.type_name(index)
        except (ValueError, IndexError, RecursionError) as error: errors.append({'index': index, 'error': str(error)})
    report['native_type_resolution_errors'] = errors
    for folder in sorted((ROOT / 'readable-v5/IFix').iterdir()):
        if not folder.is_dir(): continue
        patch = json.loads((folder / 'patch.json').read_text())
        methods = [metadata.resolve_method(patch, item) for item in patch['methods']]
        hooks = [dict(vm=item['vm'], **metadata.resolve_method(patch, item['method'])) for item in patch['interpret']]
        fields = [metadata.resolve_field(patch, item) for item in patch['fields']]
        dest = out / folder.name
        dest.mkdir(exist_ok=True)
        result = {'methods': methods, 'hooks': hooks, 'fields': fields}
        (dest / 'resolved-signatures.json').write_text(json.dumps(result, ensure_ascii=False, indent=2)+'\n')
        lines = ['# Chữ ký hàm từ metadata đúng build', '',
                 'Đối chiếu chính xác declaring type, tên và toàn bộ kiểu tham số. Không suy đoán kiểu trả về.', '',
                 '| VM | Chữ ký |', '|---|---|']
        for hook in hooks:
            lines.append('| ' + str(hook['vm']) + ' | `' + hook.get('signature', 'UNRESOLVED: '+hook['owner']+'::'+hook['name']) + '` |')
        lines += ['', '## Hàm được gọi', '']
        for index, method in enumerate(methods):
            lines.append('- `' + str(index) + '`: `' + method.get('signature', 'UNRESOLVED: '+method['owner']+'::'+method['name']) + '`')
        lines += ['', '## Trường dữ liệu', '']
        for index, field in enumerate(fields):
            lines.append('- `' + str(index) + '`: `' + field.get('signature', 'UNRESOLVED: '+field['owner']+'::'+field['name']) + '`')
        (dest / 'signatures.md').write_text('\n'.join(lines)+'\n')
        (dest / 'blocks').mkdir(exist_ok=True)
        decoder = Decomp(patch, method_info=methods, type_names=[csharp_type(clr_name(name)) for name in patch['types']])
        hook_map = {hook['vm']: hook for hook in hooks}
        graphs = []
        render_errors = []
        render_underflows = 0
        render_untranslated = 0
        arities = return_arities(patch, G2N)
        for index in range(len(patch['blocks'])):
            graph = validate(patch, index, methods, G2N)
            decoder.control_flow = graph
            graphs.append(graph)
            (dest / 'blocks' / f'VM_{index:05d}.cfg.json').write_text(json.dumps(graph, indent=2)+'\n')
            header = ['// Source reconstruction aid, NOT a buildable original C# method.',
                      '// Metadata-derived calls/types. Explicit stack transfers at basic-block boundaries.',
                      '// EH context, local types, reference lifetimes and full evaluation order remain unresolved.',
                      '// The accompanying cfg.json models stack heights and actual Leave/Endfinally continuations.']
            if index in hook_map:
                hook = hook_map[index]
                require(hook['resolved'], 'Hook signature unresolved')
                require(arities[index] == int(hook['return_type'] != 'System.Void'), 'Hook return arity mismatch')
                header.append('// HOOK: ' + hook['signature'])
                parameters = ([] if hook['is_static'] else [csharp_type(hook['owner'])]) + [csharp_type(t) for t in hook['parameters']]
                header.append('// VM arguments: ' + ', '.join(t+' a'+str(i) for i,t in enumerate(parameters)))
            try:
                body = decoder.block(index)
                render_underflows += body.count('stack-underflow')
                render_untranslated += body.count('/*UNK ')
            except (ValueError, IndexError) as error:
                render_errors.append({'block':index, 'error':str(error)})
                body = '// Rendering stopped: ' + str(error)
            (dest / 'blocks' / f'VM_{index:05d}.typed.cs').write_text('\n'.join(header)+'\n'+body+'\n')
        report['patches'].append({'file':folder.name, 'methods':len(methods),
            'methods_resolved':sum(item['resolved'] for item in methods), 'hooks':len(hooks),
            'hooks_resolved':sum(item['resolved'] for item in hooks), 'fields': len(fields),
            'fields_resolved': sum(item['resolved'] for item in fields),
            'cfg_blocks':len(graphs), 'cfg_errors':[dict(block=g['block'], **error) for g in graphs for error in g['errors']],
            'render_errors':render_errors, 'render_stack_underflow_markers':render_underflows,
            'render_untranslated_markers':render_untranslated})
    (ROOT / 'readable-v6/metadata-recovery.json').write_text(json.dumps(report, ensure_ascii=False, indent=2)+'\n')
    print(json.dumps(report, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    main()
