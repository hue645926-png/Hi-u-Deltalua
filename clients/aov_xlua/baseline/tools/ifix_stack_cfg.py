"""Context-aware IFix stack-height validation, including measured Leave/Endfinally.

This is an analysis graph, not a proof of full C# semantic equivalence.
"""
from collections import deque
from vm_decode import records


def return_arities(patch, names):
    values = []
    for block in patch['blocks']:
        returns = {r['operand'] for r in records(block, names) if r['name'] == 'Ret'}
        values.append(next(iter(returns)) if len(returns) == 1 else None)
    return values


def validate(patch, block_index, signatures, names):
    block = patch['blocks'][block_index]
    instructions = records(block, names)
    by_pc = {r['pc']: r for r in instructions}
    arities = return_arities(patch, names)
    errors = []
    incoming = {}
    queue = deque()
    edges = []
    def seed(pc, leave, height, source):
        if pc not in by_pc:
            errors.append({'pc':pc, 'error':'target is not an instruction', 'source':source}); return
        key = (pc, leave)
        if key in incoming:
            if incoming[key] != height:
                errors.append({'pc':pc, 'leave':leave, 'error':'stack merge mismatch',
                               'heights':[incoming[key], height], 'source':source})
            return
        incoming[key] = height
        queue.append(key)
    seed(0, 0, 0, 'entry')
    # Upstream VM pushes the exception for BOTH catch and finally handlers.
    for handler in block['handlers']:
        seed(handler[4], 0, 1, 'exception-handler')
    binary = {'Add','Sub','Mul','Div','Rem','And','Or','Xor','Shl','Shr','Shr_Un',
              'Ceq','Cgt','Clt','Cgt_Un','Clt_Un'}
    branches = {'Beq','Bne_Un','Bge','Bgt','Ble','Blt','Bge_Un','Bgt_Un','Ble_Un','Blt_Un'}
    while queue:
        pc, leave = queue.popleft()
        record = by_pc[pc]
        name, operand = record['name'], record['operand']
        height = incoming[(pc, leave)]
        pop, push = 0, 0
        successors = [(pc + record['width'], leave)]
        if name in ('StackSpace','Nop','Constrained'): pass
        elif name in ('Ldloc','Ldarg','Ldloca','Ldarga','Ldstr','Ldnull','Ldtype','Ldftn','Ldsfld') or name.startswith('Ldc_'): push = 1
        elif name in ('Stloc','Starg','Stsfld','Pop','Initobj'): pop = 1
        elif name in ('Ldfld','Ldflda','Ldlen','Newarr','Box','Unbox','Unbox_Any','Castclass','Isinst','Neg','Not') or name.startswith(('Conv_', 'Ldind_')) or name == 'Ldobj': pop, push = 1, 1
        elif name == 'Stfld' or name.startswith('Stind_') or name == 'Stobj': pop = 2
        elif name in binary or name.startswith('Ldelem_') or name == 'Ldelema': pop, push = 2, 1
        elif name.startswith('Stelem_'): pop = 3
        elif name == 'Dup': pop, push = 1, 2
        elif name in ('Call','Callvirt'):
            pop, push = (operand & 0xFFFFFFFF) >> 16, arities[operand & 65535]
            if push is None:
                errors.append({'pc':pc, 'error':'VM return arity unresolved'}); continue
        elif name in ('CallExtern','Newobj'):
            index = operand & 65535
            info = signatures[index]
            candidates = [info] if info['resolved'] else info.get('candidates', [])
            choices = {(int(c['return_type'] != 'System.Void'), c['is_static']) for c in candidates}
            if len(choices) != 1:
                errors.append({'pc':pc, 'error':'external stack effect unresolved', 'method':index}); continue
            returns, is_static = next(iter(choices))
            pop = (operand & 0xFFFFFFFF) >> 16
            expected = len(info['parameters']) + (0 if name == 'Newobj' or is_static else 1)
            if pop != expected:
                errors.append({'pc':pc, 'error':'external argument count mismatch', 'counts':[pop,expected]}); continue
            push = 1 if name == 'Newobj' else returns
        elif name == 'Newanon': pop, push = patch['anon'][operand]['paramCount'], 1
        elif name == 'Br': successors = [(pc+operand, leave)]
        elif name in ('Brtrue','Brfalse'):
            pop = 1; successors.append((pc+operand, leave))
        elif name in branches:
            pop = 2; successors.append((pc+operand, leave))
        elif name == 'Switch':
            pop = 1; successors = [(target,leave) for target in record['targets']] + [(record['fallthrough'],leave)]
        elif name == 'Leave':
            # Sets leavePoint; execution falls through into the finally body.
            successors = [(pc+record['width'], operand)]
        elif name == 'Endfinally':
            if leave == 0:
                pop = 1; successors = []  # rethrows the stacked exception
            elif operand == -1:
                successors = [(leave, 0)]
            else:
                handler = block['handlers'][operand]
                successors = [(leave, 0)] if handler[2] <= leave < handler[3] else [(handler[4],leave)]
        elif name == 'Ret':
            pop = operand; successors = []
            if height != operand:
                errors.append({'pc':pc, 'leave':leave, 'error':'extra/missing values at return', 'height':height, 'arity':operand})
        elif name == 'Throw': pop = 1; successors = []
        elif name == 'Rethrow': successors = []
        else:
            errors.append({'pc':pc, 'error':'unsupported stack effect', 'opcode':name}); continue
        if height < pop:
            errors.append({'pc':pc, 'leave':leave, 'error':'stack underflow', 'height':height, 'pop':pop}); continue
        result = height - pop + push
        for target, context in successors:
            edges.append({'from':pc, 'from_leave':leave, 'to':target, 'to_leave':context})
            seed(target, context, result, pc)
    return {'block':block_index, 'errors':errors, 'instructions':len(instructions),
            'states':[{'pc':pc,'leave':leave,'stack_height':height} for (pc,leave),height in sorted(incoming.items())],
            'edges':edges, 'unvisited_instruction_pcs':sorted(set(by_pc)-{pc for pc,leave in incoming})}
