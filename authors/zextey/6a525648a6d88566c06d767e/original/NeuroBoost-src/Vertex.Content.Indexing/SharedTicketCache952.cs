using System.Diagnostics;
using System.Text;

namespace Vertex.Content.Indexing;

public static class SharedTicketCache952
{
	private static readonly object _deferredRegistry847;

	[DebuggerBrowsable(DebuggerBrowsableState.Never)]
	private static object _defaultManifest189;

	public static bool DefaultTenant243
	{
		get
		{
			_003CPrivateImplementationDetails_003ESegmentmqf._003CPrivateImplementationDetails_003ESessioniqy();
			_003CPrivateImplementationDetails_003EDescriptorlrd._003CPrivateImplementationDetails_003ENodelrk();
			_ = 0x3530 ^ 0x2BDB;
			return (bool)_defaultManifest189;
		}
		private set
		{
			_ = 0x4EC1 ^ 0x227A;
			_defaultManifest189 = value;
		}
	}

	public static bool ReadEndpoint741(string input)
	{
		_003CPrivateImplementationDetails_003ESegmentmqf._003CPrivateImplementationDetails_003ESessioniqy();
		_003CPrivateImplementationDetails_003EDescriptorlrd._003CPrivateImplementationDetails_003EBridgehgp();
		_ = 0x2131 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1618601156 ^ 0x1C9058E5) + 1509088598, 1710583441);
		if (_003CPrivateImplementationDetails_003EVectordix.Factorygos(input, _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-2121734357 ^ 0x686BBD60) + 927245132, 879748911) ^ -274613079, 0x1A414F43 ^ -982361712) || input.Length != _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-353348069 ^ 0x4BB74A85) + 1832501787, 1381397186))
		{
			return false;
		}
		Encoding encoding = _003CPrivateImplementationDetails_003EHandlenmp.Entrynuk(_003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1803115667 ^ 0x58F01933) + 1578352133, 468671650) ^ 0x3B943BE4, 0x4C512943 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x6B8641C7 ^ 0x43052851) + 1560908219, 1280499555));
		string text = input.ToUpper();
		object obj = encoding;
		string text2 = _003CPrivateImplementationDetails_003ESourcenkv.Registrygpt((byte[])_003CPrivateImplementationDetails_003EChanneleau._003CPrivateImplementationDetails_003ESessionidf(-353233441 ^ 0x35C1030C, obj, new object[1] { text }, -380398615 ^ 0x3660853A), -178945251 ^ _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-1764907001 ^ 0x688AE088) + 879609225, 1768335882), _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((0x20B42F77 ^ 0x1E5051BF) + 465171606, 1826702206) ^ -1256518130);
		if (text2 == (string)_deferredRegistry847)
		{
			DefaultTenant243 = true;
			return true;
		}
		return false;
	}

	static SharedTicketCache952()
	{
		_ = 0x510D ^ 0x13B5;
		_deferredRegistry847 = _003CPrivateImplementationDetails_003ESeJ._003CPrivateImplementationDetails_003EqLi(0x561F9A ^ 0x327160B8, 0x540EC000 | 0x3DBA, (0x2DA680C7 | 0x388301D1) + (0x2DA680C7 & 0x388301D1), _003CPrivateImplementationDetails_003EFactoryksf._003CPrivateImplementationDetails_003ERegistryfns((-204709523 ^ 0x60E70DE2) + 1588798275, 673596574));
		_defaultManifest189 = false;
	}
}
