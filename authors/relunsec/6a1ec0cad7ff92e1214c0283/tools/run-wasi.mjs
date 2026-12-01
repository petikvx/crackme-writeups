import {WASI} from 'node:wasi';import fs from 'node:fs';
const input=process.argv[3];
fs.writeFileSync('/tmp/run/in.txt',input+"\n");
const wasi=new WASI({version:'preview1',args:['flag.wasm'],stdin:fs.openSync('/tmp/run/in.txt','r'),returnOnExit:true});
const m=await WebAssembly.compile(fs.readFileSync(process.argv[2]));
const i=await WebAssembly.instantiate(m,wasi.getImportObject());
console.log('exit',wasi.start(i));
