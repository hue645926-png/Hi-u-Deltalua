"""Link the same Menu34 UI body into the authenticated lobby timer's module."""
import copy
import json
from pathlib import Path
from ifix_source import assemble_module, NAMES
from vm_decode import records


def link_ui(target, signatures, intern):
    directory = Path(__file__).resolve().parents[1] / 'runtime_payload/source/HeroSkin_2'
    source, _ = assemble_module(directory)
    evidence = json.loads((directory / 'resolved-signatures.json').read_text())
    block = copy.deepcopy(source['blocks'][24])
    ops = {name: op for op, name in NAMES.items()}

    def type_index(index):
        value = source['types'][index]
        if value not in target['types']:
            target['types'].append(value)
        return target['types'].index(value)

    def link_record(group, index):
        record = copy.deepcopy(source[group][index])
        record['declType'] = type_index(record['declType'])
        if group == 'methods':
            record['typeArgs'] = [type_index(t) for t in record['typeArgs']]
            for param in record['params']:
                if not param['isName']:
                    param['id'] = type_index(param['id'])
        else:
            assert not record['isNew'] and record['ftype'] == record['ctor'] == -1
        if record not in target[group]:
            target[group].append(record)
            signatures[group].append(evidence[group][index])
        return target[group].index(record)

    for row in records(block, NAMES):
        pc, name, arg = row['pc'], row['name'], row['operand']
        # Timer supplies the tick number in arg0. Preserve slot widths and branches.
        if 26 <= pc <= 31 or name == 'Ldfld' and source['fields'][arg]['name'] == '__nvhUiCalls':
            block['instrs'][2*pc:2*pc+2] = [ops['Nop'], 0]
            continue
        if name in ('CallExtern','Newobj'):
            arg = (arg & ~65535) | link_record('methods', arg & 65535)
        elif name == 'Ldfld':
            arg = link_record('fields', arg)
        elif name in ('Initobj','Ldtype','Newarr','Castclass','Box'):
            arg = type_index(arg)
        elif name == 'Ldstr':
            arg = intern(source['strings'][arg])
        block['instrs'][2*pc+1] = arg
    for handler in block['handlers']:
        if handler[1] >= 0:
            handler[1] = type_index(handler[1])
    target['blocks'].append(block)
    target['nextAlloc'] = len(target['blocks'])
