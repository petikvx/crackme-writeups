using System;using System.Reflection;
class P{static void Main(string[] a){
 var asm=Assembly.LoadFrom("/tmp/nb/NeuroBoost.exe");
 var t=asm.GetType("Vertex.Content.Indexing.SharedTicketCache952");
 var f=t.GetField("_deferredRegistry847",BindingFlags.NonPublic|BindingFlags.Static);
 Console.WriteLine("target="+f.GetValue(null));
 var m=t.GetMethod("ReadEndpoint741");
 for(int i=0;i<a.Length;i++){Console.WriteLine(a[i]+" -> "+m.Invoke(null,new object[]{a[i]}));}
}}
