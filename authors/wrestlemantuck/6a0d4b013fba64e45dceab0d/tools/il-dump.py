import sys,struct,dnfile
from dnfile.mdtable import *
pe=dnfile.dnPE(sys.argv[1]); t=pe.net.mdtables
one={0x00:'nop',0x01:'break',0x02:'ldarg.0',0x03:'ldarg.1',0x04:'ldarg.2',0x05:'ldarg.3',0x06:'ldloc.0',0x07:'ldloc.1',0x08:'ldloc.2',0x09:'ldloc.3',0x0a:'stloc.0',0x0b:'stloc.1',0x0c:'stloc.2',0x0d:'stloc.3',0x14:'ldnull',0x15:'ldc.i4.m1',0x25:'dup',0x26:'pop',0x2a:'ret',0x46:'ldind.u1',0x47:'ldind.i2',0x4a:'ldind.u4',0x58:'add',0x59:'sub',0x5a:'mul',0x5b:'div',0x5d:'rem',0x5f:'and',0x60:'or',0x61:'xor',0x62:'shl',0x63:'shr',0x64:'shr.un',0x65:'neg',0x66:'not',0x69:'conv.i4',0x6a:'conv.i8',0x6d:'conv.u4',0x6e:'conv.u8',0xd1:'conv.u2',0xd2:'conv.u1',0xd3:'conv.i',0x8e:'ldlen',0x94:'ldelem.u1',0x91:'ldelem.u1?',0x9c:'stelem.i1',0x9e:'stelem.i1?',0x9a:'ldelem.ref',0xa2:'stelem.ref',0x90:'ldelem.i4?',0x9e:'stelem.i1',0xa0:'stelem.?'}
for i in range(9):one[0x16+i]='ldc.i4.%d'%i
sh={0x0e:'ldarg.s',0x0f:'ldarga.s',0x10:'starg.s',0x11:'ldloc.s',0x12:'ldloca.s',0x13:'stloc.s',0x1f:'ldc.i4.s',0x2b:'br.s',0x2c:'brfalse.s',0x2d:'brtrue.s',0x2e:'beq.s',0x2f:'bge.s',0x30:'bgt.s',0x31:'ble.s',0x32:'blt.s',0x33:'bne.un.s',0x34:'bge.un.s',0xde:'leave.s'}
i4={0x20:'ldc.i4',0x38:'br',0x39:'brfalse',0x3a:'brtrue',0x3b:'beq',0x3c:'bge',0x3d:'bgt',0x3e:'ble',0x3f:'blt',0x40:'bne.un',0xdd:'leave'}
tok={0x28:'call',0x6f:'callvirt',0x73:'newobj',0x72:'ldstr',0x7b:'ldfld',0x7d:'stfld',0x7e:'ldsfld',0x80:'stsfld',0x7c:'ldflda',0x8d:'newarr',0x74:'castclass',0xd0:'ldtoken',0x7f:'ldsflda',0x75:'isinst',0x8c:'box',0x1c:'?'}
two={0x01:'ceq',0x02:'cgt',0x03:'cgt.un',0x04:'clt',0x05:'clt.un',0x16:'constrained',0x0c:'ldloc',0x0d:'ldloca',0x0e:'stloc'}
us=pe.net.user_strings
def name(tk):
    tb=tk>>24;idx=tk&0xffffff
    try:
        if tb==0x0a:r=t.MemberRef.rows[idx-1];return 'MemberRef '+str(r.Name)
        if tb==0x06:return 'Method '+str(t.MethodDef.rows[idx-1].Name)
        if tb==0x04:return 'Field '+str(t.Field.rows[idx-1].Name)+'#%d'%idx
        if tb==0x70:return repr(us.get(idx).value)
        if tb==0x01:return 'TypeRef '+str(t.TypeRef.rows[idx-1].TypeName)
        if tb==0x02:return 'TypeDef '+str(t.TypeDef.rows[idx-1].TypeName)
    except Exception as e:return hex(tk)
    return hex(tk)
data=pe.get_data
for mi,m in enumerate(t.MethodDef.rows):
    if not m.Rva:continue
    if len(sys.argv)>2 and str(mi+1) not in sys.argv[2:]:continue
    off=pe.get_offset_from_rva(m.Rva);b=pe.__data__
    h=b[off]
    if h&3==2:sz=h>>2;code=b[off+1:off+1+sz];hdr=''
    else:
        fl,ms,cs,lt=struct.unpack_from('<HHII',b,off);code=b[off+12:off+12+cs];hdr='tiny/fat locals=%x'%lt
    print('\n###',mi+1,m.Name,hdr)
    p=0
    while p<len(code):
        o=code[p];s=p;p+=1
        if o in one:txt=one[o]
        elif o in sh:
            v=struct.unpack_from('<b' if o in(0x1f,) or o>=0x2b and o<0x40 or o==0xde else '<B',code,p)[0];p+=1;txt='%s %d'%(sh[o],v)
            if o>=0x2b and o<0x40 or o==0xde:txt+=' -> %04x'%(p+v)
        elif o in i4:
            v=struct.unpack_from('<i',code,p)[0];p+=4;txt='%s %d'%(i4[o],v)
            if o!=0x20:txt+=' -> %04x'%(p+v)
        elif o in tok:
            v=struct.unpack_from('<I',code,p)[0];p+=4;txt='%s %s'%(tok[o],name(v))
        elif o==0xfe:
            o2=code[p];p+=1;txt=two.get(o2,'fe%02x'%o2)
            if o2 in(0x0c,0x0d,0x0e):txt+=' %d'%struct.unpack_from('<H',code,p)[0];p+=2
            if o2==0x16:p+=4
        elif o==0x45:
            n=struct.unpack_from('<I',code,p)[0];p+=4+4*n;txt='switch'
        else:txt='?%02x'%o
        print('%04x %s'%(s,txt))
