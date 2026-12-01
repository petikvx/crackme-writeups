using System;using System.IO;using System.Reflection;using System.Linq;using System.Linq.Expressions;using System.Collections.Generic;
class Rdr:TextReader{ public string key; public Func<int>hook; bool done;
 public override string ReadLine(){ if(done)return null; done=true; hook(); return key;}
 public override int Peek()=>-1; public override int Read()=>-1;}
static class L{
 public static void Log(int idx,int[] st,int sp,string ph,object[] loc){ if(idx==9&&ph=="post"){Console.Error.WriteLine("  loc n="+loc.Length+" "+string.Join("|",loc.SelectMany(x=>(object[])x).Where(o=>o!=null).Select(o=>o==null?"null":o is byte[] b?BitConverter.ToString(b):o.ToString())));} var s=string.Join(",",Enumerable.Range(Math.Max(0,sp-4),Math.Min(4,sp)).Select(i=>st[i]));Console.Error.WriteLine($"H{idx} {ph} sp={sp} top=[{s}]");}
}
class P{static void Main(string[] a){
var asm=Assembly.LoadFrom("/tmp/run/k.exe");
var B=BindingFlags.Static|BindingFlags.Public|BindingFlags.NonPublic;
var cache=asm.GetTypes().First(t=>t.Name.Contains("CacheIO01llII"));
var tj=asm.GetTypes().First(t=>t.Name=="TJpRYdHDcxydikSC3Nr");
var r=new Rdr{key=a[0]};
r.hook=()=>{
 try{tj.GetMethod("<PrivateImplementationDetails>Segmentl1oIO1O100o0ollIooI00Io",B).Invoke(null,null);}catch(Exception e){Console.Error.WriteLine("seg: "+e.Message);}
 var f=cache.GetField("<PrivateImplementationDetails>NodeOIolI01lIoOO",B);
 var arr=(Array)f.GetValue(null);
 int n=0;
 for(int i=0;i<arr.Length;i++){var d=(Delegate)arr.GetValue(i); if(d==null)continue; n++;
  var dt=d.GetType(); var inv=dt.GetMethod("Invoke"); var ps=inv.GetParameters().Select(p=>Expression.Parameter(p.ParameterType,p.Name)).ToArray();
  var orig=Expression.Constant(d,dt);
  var logm=typeof(L).GetMethod("Log");
  var body=Expression.Block(
   Expression.Call(logm,Expression.Constant(i),ps[0],ps[1],Expression.Constant("pre"),Expression.NewArrayInit(typeof(object),ps[2],ps[6],ps[7])),
   Expression.Invoke(orig,ps),
   Expression.Call(logm,Expression.Constant(i),ps[0],ps[1],Expression.Constant("post"),ps[6]));
  arr.SetValue(Expression.Lambda(dt,body,ps).Compile(),i);}
 Console.Error.WriteLine("wrapped "+n+" of "+arr.Length);
 return 0;};
Console.SetIn(r);
asm.EntryPoint.Invoke(null,new object[]{new string[0]});
}}
