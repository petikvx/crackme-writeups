using System;using System.IO;using System.Reflection;
class P{static void Main(string[] a){
 var dir=a[0]; var user=a[1]; var ser=a[2];
 var crack=Assembly.LoadFrom(Path.Combine(dir,"FTSyxcalBasicCrackMe.dll"));
 var pdir=a[3];
 foreach(var n in new[]{"SolasVirt.Core","SolasC.Runtime","SolasC.Compiler"}) Assembly.Load(File.ReadAllBytes(Path.Combine(pdir,n+".dll")));
 var rt=Assembly.Load(File.ReadAllBytes(Path.Combine(pdir,"SolasVirt.Runtime.dll")));
 var mt=crack.GetType("System.Reflection.Manager2888");
 System.Runtime.CompilerServices.RuntimeHelpers.RunClassConstructor(mt.TypeHandle);
 var run=rt.GetType("SolasVirt.Runtime.VMInterpreter").GetMethod("Run",new[]{typeof(int),typeof(object[])});
 mt.GetField("_r",BindingFlags.NonPublic|BindingFlags.Static).SetValue(null,run);
 mt.GetField("_a",BindingFlags.NonPublic|BindingFlags.Static).SetValue(null,rt);
 var pt=crack.GetType("FTSyxcalBasicCrackMe.Program");
 var m=pt.GetMethod("ValidateCredentials",BindingFlags.NonPublic|BindingFlags.Static);
 Console.WriteLine("RESULT="+m.Invoke(null,new object[]{user,ser}));
}}
