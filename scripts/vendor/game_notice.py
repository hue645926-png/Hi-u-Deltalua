"""Change the two welcome text constants; retain every other chunk field."""
from lua53_codec import Reader,dump,walk

def replace_welcome(game,settings):
    replacements={
        '歡迎使用封神榜！\n頻道：@ANSEN_666\n反饋：@ANSEN15357595'.encode():settings['message'].encode(),
        '我知道了，继续'.encode():settings['continue_label'].encode(),
    }
    assert all(isinstance(settings[k],str)and 0<len(settings[k])<=500 for k in ('message','continue_label'))
    chunk=Reader(game).chunk();assert dump(chunk)==game
    changed=[]
    for proto in walk(chunk['proto']):
        for i,(tag,value)in enumerate(proto['constants']):
            if tag in (4,20)and value in replacements:
                changed.append((proto,i,(tag,value)))
                proto['constants'][i]=(tag,replacements[value])
    assert len(changed)==2 and len({old[1]for _,_,old in changed})==2,'WELCOME_CONSTANTS_NOT_FOUND'
    result=dump(chunk)
    for proto,i,old in changed:proto['constants'][i]=old
    assert dump(chunk)==game,'UNRELATED_GAME_DATA_CHANGED'
    return result
