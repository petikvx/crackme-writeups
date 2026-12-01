using System;
using System.Collections;
using System.Diagnostics;
using System.Threading;
using Microsoft.Win32;
using Vertex.Content.Indexing;

namespace Boreal.Client.Runtime;

public static class InternalTicketStrategy600
{
	public static void ConvertCursor885()
	{
		_003CPrivateImplementationDetails_003ESegmentmqf._003CPrivateImplementationDetails_003ESessioniqy();
		_003CPrivateImplementationDetails_003EDescriptorlrd._003CPrivateImplementationDetails_003ENodelrk();
		_ = 0x2310 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x2C9DE23E ^ 0x243F16C5) + 423317907, 440114740);
		_003CPrivateImplementationDetails_003ECachebpv.Tokencbu(-145113166 ^ 0x4749C76B, 0x2E1C9B1C ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1388413408 ^ 0x53027739) + 289402879, 612470178));
		int num = 0;
		long num2 = 0L;
		Process[] array = _003CPrivateImplementationDetails_003ESourcenkv.Pipelinejyx(-989834756 ^ 0x75102927, -958295692 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-2014927647 ^ 0x499E3CA9) + 682896993, 1556829332));
		foreach (Process process in array)
		{
			try
			{
				long workingSet = process.WorkingSet64;
				IntPtr intPtr = StagedStreamWriter370.OpenProcess(0x4E222B78 ^ 0x4E222E78u, bInheritHandle: false, process.Id);
				if (intPtr != IntPtr.Zero)
				{
					if (StagedStreamWriter370.EmptyWorkingSet(intPtr))
					{
						num2 += workingSet - process.WorkingSet64;
						num++;
					}
					StagedStreamWriter370.CloseHandle(intPtr);
				}
			}
			catch
			{
			}
		}
		_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003EVectordix.Bufferjky(_003CPrivateImplementationDetails_003EScSz._003CPrivateImplementationDetails_003Eqxx(0x2B48B8C3 ^ 0x21EECDBE, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0xEE6B644 ^ 0x64535D8D) + 778703813, 842128755), (0x484A8B1B | 0x1793B7BF) + (0x484A8B1B & 0x1793B7BF)), num, num2 / (0x19170911 ^ 0x19170D11) / _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1287420250 ^ 0x58A81076) + 859161598, 1822914245), 0x56A0DD38 ^ -424630813, -670224884 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1701638806 ^ 0x57A07B46) + 1587058587, 1310308571)), 0x3F3E6BD2 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-661984396 ^ 0x27C5B499) + 714556262, 774483255), _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-293890365 ^ 0x1AD88559) + 523590903, 485266033) ^ 0x1E4DE3EB);
	}

	public static void CommitAudit462()
	{
		_003CPrivateImplementationDetails_003ESegmentmqf._003CPrivateImplementationDetails_003ESessioniqy();
		_003CPrivateImplementationDetails_003EDescriptorlrd._003CPrivateImplementationDetails_003EChanneljwv();
		_ = 0x6110 ^ 0x484E;
		_003CPrivateImplementationDetails_003ECachebpv.Tokencbu(_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x45B57D81 ^ 0x15175198) + 681010015, 666204214) ^ -287436867, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x7A692EBD ^ 0x60AA0FD4) + 1063167150, 1347443433) ^ -1365156048);
		int num = 0;
		string name = _003CPrivateImplementationDetails_003EScqL._003CPrivateImplementationDetails_003Eqbns((0x4E6E6281 ^ 0x13AFFA88) + 478224502, 0x1F400000 | 0x1523E6, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-4344420 ^ 0x6BBFE4AE) + 948004552, 582627132));
		try
		{
			RegistryKey registryKey = Registry.LocalMachine.OpenSubKey(name, writable: true);
			try
			{
				if (registryKey != null)
				{
					string[] subKeyNames = registryKey.GetSubKeyNames();
					foreach (string name2 in subKeyNames)
					{
						RegistryKey registryKey2 = registryKey.OpenSubKey(name2, writable: true);
						try
						{
							if (registryKey2 != null && registryKey2.GetValue(_003CPrivateImplementationDetails_003EScqL._003CPrivateImplementationDetails_003Eqbns(0x1C0FC000 | 0x1A6, (-961284525 ^ 0x39E7AACE) + 1476754884, (0x3B054EB2 ^ 0x1D9EFAB5) + 615833334)) != null)
							{
								registryKey2.SetValue(_003CPrivateImplementationDetails_003ESbnR._003CPrivateImplementationDetails_003Eqbce(_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x3F83B33A ^ 0x6F044E7C) + 865876036, 379804392), _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1046688316 ^ 0x4585F4EC) + 780881185, 596086095), (-1467132834 ^ 0x50B7C327) + 1117969505, (0x22A435A6 | -575699020) + (0x22A435A6 & -575699020)), 1, RegistryValueKind.DWord);
								registryKey2.SetValue(_003CPrivateImplementationDetails_003EScSz._003CPrivateImplementationDetails_003Eqxx(0x7DD55091 ^ 0x1C8CAA4F, (-239413235 ^ 0x1A1D68DC) + 1153619951, 0x4FE9CE2 ^ 0x55B49E03), 1, RegistryValueKind.DWord);
								num++;
							}
						}
						finally
						{
							if (registryKey2 != null)
							{
								object obj = registryKey2;
								_003CPrivateImplementationDetails_003EChanneleau._003CPrivateImplementationDetails_003ECursorfmi(_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x4FD06918 ^ 0x266491E9) + 662290732, 1115978244), obj, new object[0], _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1507811020 ^ 0x4845C190) + 577024040, 1434758993) ^ 0x37E39D1E);
							}
						}
					}
				}
			}
			finally
			{
				if (registryKey != null)
				{
					object obj2 = registryKey;
					_003CPrivateImplementationDetails_003EChanneleau._003CPrivateImplementationDetails_003ECursorfmi(0x5A756B40 | 0x26, obj2, new object[0], 0x6D96F679 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1716754973 ^ 0x609C03DB) + 1422909189, 1313187997));
				}
			}
			_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003EScopeekg.Tokenoik(_003CPrivateImplementationDetails_003ESeJ._003CPrivateImplementationDetails_003EqbxA(0x47A71F40 | 2, 0x2337041E ^ 0x39DFFC93, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x6E44733E ^ 0x1BA8872A) + 736182182, 1653802102)), num, -919617206 ^ -1822774739, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x79BF7E5B ^ 0x4AD7FD17) + 287425150, 1480122948) ^ 0x11444122), -63556777 ^ -1505535950, 0x651F9474 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x1FEC377F ^ 0x20FA7B0B) + 1864710898, 1572117246));
		}
		catch (UnauthorizedAccessException)
		{
			_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003ESbnR._003CPrivateImplementationDetails_003EqFK(0x657BC2D3 ^ 0x55DAE80C, (0x5D390A45 | 0x9E4A254) + (0x5D390A45 & 0x9E4A254), (0x49CBDCDA ^ 0x59E851BB) + 1201418754), _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x118DC37 ^ 0x5589BD24) + 525541305, 761043983) ^ -416132358, -1700061632 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1087686149 ^ 0x12A28855) + 1268753121, 1081874389));
		}
		catch (Exception ex2)
		{
			_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003ETokenjf.Runtimegxz(_003CPrivateImplementationDetails_003EScSz._003CPrivateImplementationDetails_003EqqD((0x682A2AC0 ^ 0x51ECEC71) + 474683190, 0x66D48980 | 0x63, (-1800887234 ^ 0x5D39916B) + 1733948607), ex2.Message, -1851856533 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x1915AA7F ^ 0x2A7CB890) + 840695499, 602454071), 0x346476F1 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x59B79348 ^ 0x4952CB43) + 1517190065, 1711868613)), 0x60C73E87 ^ 0x3AB255E3, 0x3C82FC44 ^ 0x66F79723);
		}
	}

	public static void RefreshStream649(string processName)
	{
		_003CPrivateImplementationDetails_003ESegmentmqf._003CPrivateImplementationDetails_003ESessioniqy();
		_003CPrivateImplementationDetails_003EDescriptorlrd._003CPrivateImplementationDetails_003EBridgehgp();
		_ = 0x7B6C ^ 0x7613;
		if (!SharedTicketCache952.DefaultTenant243)
		{
			_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003ESbnR._003CPrivateImplementationDetails_003Eqbce(_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x11036E74 ^ 0x2324661C) + 1450671128, 670640889), (0x5DD4D0F3 | -23178702) + (0x5DD4D0F3 & -23178702), _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x10B72001 ^ 0x13A2DDAD) + 819315540, 1231808940), 0x53BD80 | 0x37), 0x275A1B71 ^ 0x52D0272, 0x75A34444 ^ 0x57D45D44);
			return;
		}
		_003CPrivateImplementationDetails_003ECachebpv.Tokencbu(_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x593FC029 ^ 0x386081DD) + 954490177, 1399698228) ^ -1431792911, 0x2C5C46DD ^ 0xE2B5FDD);
		Process[] array = _003CPrivateImplementationDetails_003ESourcenkv.Sessionkyo(processName, 0x56C2DE07 ^ 0x74B5C707, -931102678 ^ -352872150);
		if (array.Length == 0)
		{
			_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003ECachebpv.Resolverlky(_003CPrivateImplementationDetails_003EScqL._003CPrivateImplementationDetails_003EqcWY((0x4198242B ^ 0x40F69FD2) + 1540952814, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x597AF2C8 ^ 0x5F485955) + 1199052555, 345728562), (-1032076003 ^ 0x1CEDE1FC) + 917353286), processName, _003CPrivateImplementationDetails_003ESbnR._003CPrivateImplementationDetails_003EqFK(_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1330921937 ^ 0x4B425BCF) + 1743873553, 1711158902), (-1231612521 ^ 0x42337215) + 1394312027, (-1461248537 ^ 0x4066ED33) + 1370965298), -312903234 ^ -819044162, 0x709AE258 ^ 0x52EDFB58), 0x43CCDB9C ^ 0x61BBC29F, -2135069025 ^ -1563789409);
			return;
		}
		Process[] array2 = array;
		foreach (Process process in array2)
		{
			try
			{
				process.PriorityClass = (ProcessPriorityClass)970402856 ^ (ProcessPriorityClass)970403112;
				_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003EScopeekg.Tokenoik(_003CPrivateImplementationDetails_003EScSz._003CPrivateImplementationDetails_003Eqcjz((0x61FE2828 | -1614475259) + (0x61FE2828 & -1614475259), 0x1B0A4000 | 0x2948, 0x1AC95000 | 0x165, 0x3048709D ^ 0x3025602B), process.Id, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1115895980 ^ 0x1D27F065) + 1310605871, 1716095907) ^ -176720205, -1273308284 ^ -1771191676), _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x507163F8 ^ 0x5CC0368B) + 1857744096, 368448165) ^ -60442150, -781173854 ^ -217636190);
			}
			catch (Exception)
			{
				try
				{
					process.PriorityClass = ProcessPriorityClass.High;
					_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003EScopeekg.Tokenoik(_003CPrivateImplementationDetails_003ESbnR._003CPrivateImplementationDetails_003EqzJ(0x3F23C8A2 ^ 0x6CA5F6D9, 0x51B351AE ^ 0x373850C0, (0x2FEC5023 | 0x54B4C36) + (0x2FEC5023 & 0x54B4C36)), process.Id, -1061279834 ^ -490127706, -1991461033 ^ -1422152105), 0x29C24E58 ^ 0xBB5575A, -1945897350 ^ -1368068230);
				}
				catch
				{
					_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003EScopeekg.Tokenoik(_003CPrivateImplementationDetails_003EScSz._003CPrivateImplementationDetails_003EqqD((-157146476 ^ 0x1FB82B1B) + 1451185573, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x662291F6 ^ 0x2852BA55) + 1065676774, 1286553308), (0x6D406940 ^ 0x51784B55) + 592787371), process.Id, -525061071 ^ -1027396303, -1354095674 ^ -1925367098), 0x243768A5 ^ 0x64071A6, -1681958361 ^ -1178057945);
				}
			}
		}
	}

	public static void NormalizeToken569(string processName)
	{
		_003CPrivateImplementationDetails_003ESegmentmqf._003CPrivateImplementationDetails_003ESessioniqy();
		_003CPrivateImplementationDetails_003EDescriptorlrd._003CPrivateImplementationDetails_003ENodelrk();
		_ = 0x5625 ^ 0x7648;
		if (!SharedTicketCache952.DefaultTenant243)
		{
			_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003ESeJ._003CPrivateImplementationDetails_003EqLi(0x6F29B057 ^ 0x1D0FA099, (0x74D10001 ^ 0x6DA385BE) + 426010247, (-987209786 ^ 0x2364B41D) + 1520701613, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1611433226 ^ 0x5135F648) + 1677802112, 296098526)), _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x7AF55D34 ^ 0x51929E60) + 605756264, 818628121) ^ 0x7C5BA46C, 0x13071682 ^ -665766470);
			return;
		}
		_003CPrivateImplementationDetails_003ECachebpv.Tokencbu(-1068670850 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x73F85CC9 ^ 0x3D38B24B) + 943012605, 1382063393), 0x1F1B21EC ^ -733150508);
		Process[] array = _003CPrivateImplementationDetails_003ESourcenkv.Sessionkyo(processName, -2052986094 ^ 0x4EF7C82A, -813286312 ^ 0x4D01F60);
		if (array.Length == 0)
		{
			_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003ECachebpv.Resolverlky(_003CPrivateImplementationDetails_003EScqL._003CPrivateImplementationDetails_003Eqbns((0x3984F7C7 | -662388041) + (0x3984F7C7 & -662388041), _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1928241785 ^ 0x51E300B6) + 718980019, 1212991202), (0x293E9768 ^ 0x69C323A5) + 474566398), processName, _003CPrivateImplementationDetails_003ESbnR._003CPrivateImplementationDetails_003Eqbce((-592660653 ^ 0x2A11CC5B) + 1589842669, 0x4706FCA2 ^ 0x21A6B37E, 0x33200000 | 0xC229, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1879600827 ^ 0x5234726B) + 787816904, 670536474)), -1291571714 ^ 0x78520EC6, -142954267 ^ 0x3C2C93DD), -2079053952 ^ 0x4F4204BB, -1348859028 ^ 0x64CC2854);
			return;
		}
		int num = _003CPrivateImplementationDetails_003EScopeekg.Sessionhkm(0x172BB6C ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x4A57ED0 ^ 0x619D2045) + 1328943538, 1322147555), _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1046161839 ^ 0x43208A3A) + 1192785547, 1340362128) ^ 0x532F90EB);
		long num2 = 0L;
		for (int i = num / 2; i < num; i++)
		{
			num2 |= 1L << (i & 0x3F);
		}
		UIntPtr dwThreadAffinityMask = new UIntPtr((ulong)num2);
		Process[] array2 = array;
		foreach (Process process in array2)
		{
			int num3 = 0;
			IEnumerator enumerator = process.Threads.GetEnumerator();
			try
			{
				while (enumerator.MoveNext())
				{
					ProcessThread processThread = (ProcessThread)enumerator.Current;
					try
					{
						IntPtr intPtr = StagedStreamWriter370.OpenThread(0x68C184F9 ^ 0x68C18499u, bInheritHandle: false, (uint)processThread.Id);
						if (intPtr != IntPtr.Zero)
						{
							StagedStreamWriter370.SetThreadAffinityMask(intPtr, dwThreadAffinityMask);
							StagedStreamWriter370.CloseHandle(intPtr);
							num3++;
						}
					}
					catch
					{
					}
				}
			}
			finally
			{
				if (enumerator is IDisposable disposable)
				{
					object obj2 = disposable;
					_003CPrivateImplementationDetails_003EChanneleau._003CPrivateImplementationDetails_003ECursorfmi(_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1225042676 ^ 0x43385361) + 1249148551, 1115192118), obj2, new object[0], 0x5D760758 ^ -1776278432);
				}
			}
			_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003EVectordix.Bufferjky(_003CPrivateImplementationDetails_003ESbnR._003CPrivateImplementationDetails_003EqzJ((0x512D8B5F ^ 0x1CA38648) + 540722382, (0x3752226C | -876332235) + (0x3752226C & -876332235), (0x2B43D83A | 0x43A055D3) + (0x2B43D83A & 0x43A055D3)), process.Id, num3, 0x680C1F63 ^ -1554367397, 0x3E227816 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-169516531 ^ 0x6579BB80) + 582483249, 1626639184)), -249509142 ^ 0x3A76E9D0, -413779862 ^ 0x2C001B52);
		}
	}

	public static void PublishCatalog826()
	{
		_003CPrivateImplementationDetails_003ESegmentmqf._003CPrivateImplementationDetails_003ESessioniqy();
		_003CPrivateImplementationDetails_003EDescriptorlrd._003CPrivateImplementationDetails_003EChanneljwv();
		_ = 0x34E3 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1251005759 ^ 0x17A4E5C9) + 920125769, 895543358);
		int num = (Environment.TickCount ^ (-1035755857 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x30BE3C07 ^ 0x2A23A455) + 420762465, 653224005)) ^ (GC.CollectionCount(0) << (0 | 0xB)) ^ typeof(InternalTicketStrategy600).MetadataToken) + Thread.CurrentThread.ManagedThreadId;
		int num2 = -1448636738 ^ num;
		int num4 = default(int);
		uint CurrentResolution = default(uint);
		bool flag = default(bool);
		while (true)
		{
			int num3 = (num2 ^ num ^ 0x47E4FDF0) + (-801212162 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-19283209 ^ 0x54DA7CF9) + 1135413254, 597284924));
			if (num3 == (_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1460567173 ^ 0x69ED69DC) + 774630119, 1701674481) ^ 0xE32A3A9))
			{
				num2 = -1448636766 ^ num;
			}
			else if (num3 < (0xE32A3A1 ^ 0xE32A3A9))
			{
				if (num3 == (0x71969ED ^ 0x71969E9))
				{
					num2 = -1448636766 ^ num;
				}
				else if (num3 < (0x71969ED ^ 0x71969E9))
				{
					if (num3 == (-2087924461 ^ -2087924463))
					{
						_ = (_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1694989178 ^ 0x30DC7996) + 819994173, 1803705754) ^ 0x6636AFAB) - _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x22CC0FDA ^ 0x220CD632) + 631330441, 1843620987);
						num2 = -1448636738 ^ num;
					}
					else if (num3 < (-2087924461 ^ -2087924463))
					{
						if (num3 == (_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x487871B2 ^ 0x6F6C23C6) + 924422675, 1482472858) ^ 0x41C67EA7))
						{
							_003CPrivateImplementationDetails_003ECachebpv.Tokencbu(-2018361668 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x420151BE ^ 0x5BF6C33B) + 1733758348, 1802941489), -1476003543 ^ -1815759202);
							num2 = -1448636740 ^ num;
						}
						else if (num3 < (0x41C67EA6 ^ 0x41C67EA7) && num3 == (0x3039 ^ 0x3039))
						{
							_ = (-607493368 ^ 0x35D49028) + 1842530902 + (0x37AB8870 | 1) - (0x38857590 | 0);
							num2 = -288761057 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x71DAEE91 ^ 0x67272642) + 1082831266, 404259371) ^ num;
						}
					}
					else if (num3 == (-984409216 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1883636017 ^ 0x2F94A57E) + 452846457, 1557514836)))
					{
						_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003EScopeekg.Tokenoik(_003CPrivateImplementationDetails_003EScqL._003CPrivateImplementationDetails_003Eqbns((0x201B261B ^ 0x6F49EEE5) + 524940289, (0x34500735 | 0x120A33D8) + (0x34500735 & 0x120A33D8), (0x1BC85E80 | 0xCF7B039) + (0x1BC85E80 & 0xCF7B039)), num4, 0x7DA368EA ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x139D46A8 ^ 0x38328135) + 1485156766, 1173564194), -1679863701 ^ -1608572964), _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x604F3EEB ^ 0x45B5193E) + 1086553927, 1453837743) ^ -502081200, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1120617062 ^ 0x16C232FC) + 652422935, 291338977) ^ -849629579);
						num2 = -1448636741 ^ num;
					}
				}
				else if (num3 == (-1968830777 ^ -1968830783))
				{
					num2 = ((num4 != 0) ? (-1448636742 ^ num) : (-1448636765 ^ num));
				}
				else if (num3 < (-1968830777 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x17CB14FE ^ 0x419D1254) + 1290038281, 536033038)))
				{
					if (num3 == (0x48DFB85A ^ 0x48DFB85F))
					{
						uint desiredResolution = 0x57F873E2 ^ 0x57F8606Au;
						num4 = StagedStreamWriter370.NtSetTimerResolution(desiredResolution, SetResolution: true, out CurrentResolution);
						num2 = -1448636739 ^ num;
					}
				}
				else if (num3 == (_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-795687330 ^ 0x2AA7EE6D) + 328291628, 769129375) ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-615584223 ^ 0x2F358015) + 1834800816, 427258142)))
				{
					flag = !SharedTicketCache952.DefaultTenant243;
					num2 = -1448636767 ^ num;
				}
			}
			else if (num3 == (0x154BDD55 ^ 0x154BDD59))
			{
				_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003EScopeekg.Tokenoik(_003CPrivateImplementationDetails_003ESeJ._003CPrivateImplementationDetails_003EqLi(_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x1FC081 ^ 0x3F23D545) + 1748228873, 1586702523), 0x599B95D5 ^ 0x1CF1D538, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1226508134 ^ 0x5D6AE0ED) + 1213657422, 549333264), 0x1ADE5641 ^ 0x1AE46D28), (double)CurrentResolution / 10000.0, -2096762101 ^ -1195000644, -1084037690 ^ -2069714319), -1606232323 ^ -1685939896, 0x522F2DA5 ^ 0x69EF6212);
				num2 = -1448636763 ^ num;
			}
			else if (num3 < (0x154BDD55 ^ 0x154BDD59))
			{
				if (num3 == (-1849737093 ^ -1849737103))
				{
					num2 = ((!flag) ? (-1448636744 ^ num) : (-1448636762 ^ num));
				}
				else if (num3 < (-1849737093 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x3B100D9C ^ 0x432A5E6E) + 1719025602, 1875789476)))
				{
					if (num3 == (0x4FF8F20E ^ 0x4FF8F207))
					{
						_ = 0x7721E778 ^ 0x5C0DDF27;
						num2 = -1448636738 ^ num;
					}
				}
				else if (num3 == (_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1492424388 ^ 0x156D4EF2) + 1284100740, 1002841113) ^ -746221853))
				{
					break;
				}
			}
			else if (num3 == (-1730643409 ^ -1730643423))
			{
				num2 = -1122416845 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1504892110 ^ 0x50B7488D) + 474259954, 1447292136) ^ num;
			}
			else if (num3 < (-1730643409 ^ -1730643423))
			{
				if (num3 == (_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x26038DF3 ^ 0x5E74C0A8) + 809884936, 1866929649) ^ 0x57122BCF))
				{
					_ = 0x140278EE ^ 0x5F15B616;
					num2 = _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1978946524 ^ 0x4190B2B3) + 472369179, 1650762423) ^ 0x476E55A1 ^ num;
				}
			}
			else if (num3 == (-627128164 ^ -627128173))
			{
				_003CPrivateImplementationDetails_003ETokenjf.Bufferntx(_003CPrivateImplementationDetails_003ESeJ._003CPrivateImplementationDetails_003Eqcoj(0x59AF0CEC ^ 0x6E88DB6F, 0x1E3E8D9A ^ 0x32406316, (-354755814 ^ 0x44DE6AC8) + 1835163879), -830055320 ^ -179956772, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1322446297 ^ 0x3517F2B0) + 1080113665, 1377874981) ^ 0x3C7639BA);
				num2 = _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-2146786343 ^ 0x42C6A4C2) + 1404201467, 893438187) ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x233238A4 ^ 0x492E4657) + 1830156055, 1138136990) ^ num;
			}
		}
	}
}
