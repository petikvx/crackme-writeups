using System;
using System.IO;
using System.Runtime.CompilerServices;
using System.Text;

internal static class __CSharpShellConsoleCursor
{
	private sealed class Tracker : TextWriter
	{
		private readonly TextWriter inner;

		public override Encoding Encoding
		{
			get
			{
				RuntimeHelpers.EnsureSufficientExecutionStack();
				return inner.Encoding;
			}
		}

		public override IFormatProvider FormatProvider
		{
			get
			{
				RuntimeHelpers.EnsureSufficientExecutionStack();
				return inner.FormatProvider;
			}
		}

		public override string NewLine
		{
			get
			{
				RuntimeHelpers.EnsureSufficientExecutionStack();
				return inner.NewLine;
			}
			set
			{
				RuntimeHelpers.EnsureSufficientExecutionStack();
				inner.NewLine = value;
			}
		}

		public Tracker(TextWriter writer)
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			inner = writer;
		}

		public override void Write(char value)
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			inner.Write(value);
			Advance(value);
		}

		public override void Write(string value)
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			inner.Write(value);
			Advance(value);
		}

		public override void Write(char[] buffer, int index, int count)
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			inner.Write(buffer, index, count);
			for (int i = 0; i < count; i++)
			{
				Advance(buffer[index + i]);
			}
		}

		public override void Flush()
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			inner.Flush();
		}
	}

	private sealed class EchoTracker : TextReader
	{
		private readonly TextReader inner;

		public EchoTracker(TextReader reader)
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			inner = reader;
		}

		public override int Peek()
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			return inner.Peek();
		}

		public override int Read()
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			int num = inner.Read();
			if (num >= 0)
			{
				Advance((char)num);
			}
			return num;
		}

		public override int Read(char[] buffer, int index, int count)
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			int num = inner.Read(buffer, index, count);
			for (int i = 0; i < num; i++)
			{
				Advance(buffer[index + i]);
			}
			return num;
		}

		public override string ReadLine()
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			string text = inner.ReadLine();
			if (text != null)
			{
				Advance('\n');
			}
			return text;
		}

		public override string ReadToEnd()
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			return inner.ReadToEnd();
		}
	}

	private sealed class InputStream : Stream
	{
		private byte[] pending = new byte[0];

		private int offset;

		private bool ended;

		public override bool CanRead => true;

		public override bool CanSeek => false;

		public override bool CanWrite => false;

		public override long Length
		{
			get
			{
				//IL_0007: Unknown result type (might be due to invalid IL or missing references)
				RuntimeHelpers.EnsureSufficientExecutionStack();
				throw new NotSupportedException();
			}
		}

		public override long Position
		{
			get
			{
				//IL_0007: Unknown result type (might be due to invalid IL or missing references)
				RuntimeHelpers.EnsureSufficientExecutionStack();
				throw new NotSupportedException();
			}
			set
			{
				//IL_0007: Unknown result type (might be due to invalid IL or missing references)
				RuntimeHelpers.EnsureSufficientExecutionStack();
				throw new NotSupportedException();
			}
		}

		public override void Flush()
		{
		}

		public override long Seek(long position, SeekOrigin origin)
		{
			//IL_0007: Unknown result type (might be due to invalid IL or missing references)
			RuntimeHelpers.EnsureSufficientExecutionStack();
			throw new NotSupportedException();
		}

		public override void SetLength(long value)
		{
			//IL_0007: Unknown result type (might be due to invalid IL or missing references)
			RuntimeHelpers.EnsureSufficientExecutionStack();
			throw new NotSupportedException();
		}

		public override void Write(byte[] buffer, int index, int count)
		{
			//IL_0007: Unknown result type (might be due to invalid IL or missing references)
			RuntimeHelpers.EnsureSufficientExecutionStack();
			throw new NotSupportedException();
		}

		public override int Read(byte[] buffer, int index, int count)
		{
			//IL_0014: Unknown result type (might be due to invalid IL or missing references)
			//IL_0041: Unknown result type (might be due to invalid IL or missing references)
			RuntimeHelpers.EnsureSufficientExecutionStack();
			if (buffer == null)
			{
				throw new ArgumentNullException("buffer");
			}
			if (index < 0 || count < 0 || buffer.Length - index < count)
			{
				throw new ArgumentOutOfRangeException((index < 0) ? "offset" : "count");
			}
			if (count == 0)
			{
				return 0;
			}
			if (offset >= pending.Length)
			{
				if (ended)
				{
					return 0;
				}
				string text = Console.In.ReadLine();
				if (text == null)
				{
					ended = true;
					return 0;
				}
				pending = InputEncoding.GetBytes(text + "\n");
				offset = 0;
			}
			int num = Math.Min(count, pending.Length - offset);
			global::System.Array.Copy((global::System.Array)pending, offset, (global::System.Array)buffer, index, num);
			offset += num;
			return num;
		}
	}

	private static readonly string Csi = "\u001b[";

	private static TextWriter sink;

	private static readonly object gate = new object();

	private static int left;

	private static int top;

	private static int foreground = 7;

	private static int background = 0;

	private static readonly int[] ansiOffsets;

	private static bool cursorVisible;

	private static int cursorSize;

	private static string title;

	private static bool treatControlCAsInput;

	private static Encoding inputEncoding;

	private static Encoding outputEncoding;

	private static ConsoleCancelEventHandler cancelKeyPress;

	public static int CursorLeft
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				return left;
			}
		}
		set
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			SetCursorPosition(value, CursorTop);
		}
	}

	public static int CursorTop
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				return top;
			}
		}
		set
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			SetCursorPosition(CursorLeft, value);
		}
	}

	public static ConsoleColor ForegroundColor
	{
		get
		{
			//IL_001e: Unknown result type (might be due to invalid IL or missing references)
			//IL_002c: Unknown result type (might be due to invalid IL or missing references)
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				return (ConsoleColor)foreground;
			}
		}
		set
		{
			//IL_0007: Unknown result type (might be due to invalid IL or missing references)
			RuntimeHelpers.EnsureSufficientExecutionStack();
			SetColor(value, isForeground: true);
		}
	}

	public static ConsoleColor BackgroundColor
	{
		get
		{
			//IL_001e: Unknown result type (might be due to invalid IL or missing references)
			//IL_002c: Unknown result type (might be due to invalid IL or missing references)
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				return (ConsoleColor)background;
			}
		}
		set
		{
			//IL_0007: Unknown result type (might be due to invalid IL or missing references)
			RuntimeHelpers.EnsureSufficientExecutionStack();
			SetColor(value, isForeground: false);
		}
	}

	public static bool CursorVisible
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				return cursorVisible;
			}
		}
		set
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				cursorVisible = value;
				Emit(Csi + (value ? "?25h" : "?25l"));
			}
		}
	}

	public static int CursorSize
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				return cursorSize;
			}
		}
		set
		{
			//IL_001c: Unknown result type (might be due to invalid IL or missing references)
			RuntimeHelpers.EnsureSufficientExecutionStack();
			if (value < 1 || value > 100)
			{
				throw new ArgumentOutOfRangeException("value");
			}
			lock (gate)
			{
				cursorSize = value;
			}
		}
	}

	public static string Title
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				return title;
			}
		}
		set
		{
			//IL_0014: Unknown result type (might be due to invalid IL or missing references)
			RuntimeHelpers.EnsureSufficientExecutionStack();
			if (value == null)
			{
				throw new ArgumentNullException("value");
			}
			lock (gate)
			{
				title = value;
			}
		}
	}

	public static bool TreatControlCAsInput
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				return treatControlCAsInput;
			}
		}
		set
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				treatControlCAsInput = value;
			}
		}
	}

	public static bool NumberLock => false;

	public static bool CapsLock => false;

	public static Encoding InputEncoding
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				return inputEncoding;
			}
		}
		set
		{
			//IL_0014: Unknown result type (might be due to invalid IL or missing references)
			RuntimeHelpers.EnsureSufficientExecutionStack();
			if (value == null)
			{
				throw new ArgumentNullException("value");
			}
			lock (gate)
			{
				inputEncoding = value;
			}
		}
	}

	public static Encoding OutputEncoding
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				return outputEncoding;
			}
		}
		set
		{
			//IL_0014: Unknown result type (might be due to invalid IL or missing references)
			RuntimeHelpers.EnsureSufficientExecutionStack();
			if (value == null)
			{
				throw new ArgumentNullException("value");
			}
			lock (gate)
			{
				outputEncoding = value;
			}
		}
	}

	public static int WindowWidth
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			return WindowSize("CSharpShell.Console.WindowWidth", 80);
		}
		set
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			RequirePositive(value, "value");
		}
	}

	public static int WindowHeight
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			return WindowSize("CSharpShell.Console.WindowHeight", 24);
		}
		set
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			RequirePositive(value, "value");
		}
	}

	public static int BufferWidth
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			return WindowWidth;
		}
		set
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			RequirePositive(value, "value");
		}
	}

	public static int BufferHeight
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			return WindowHeight;
		}
		set
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			RequirePositive(value, "value");
		}
	}

	public static int LargestWindowWidth
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			return WindowWidth;
		}
	}

	public static int LargestWindowHeight
	{
		get
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			return WindowHeight;
		}
	}

	public static int WindowLeft
	{
		get
		{
			return 0;
		}
		set
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			RequireNonNegative(value, "value");
		}
	}

	public static int WindowTop
	{
		get
		{
			return 0;
		}
		set
		{
			RuntimeHelpers.EnsureSufficientExecutionStack();
			RequireNonNegative(value, "value");
		}
	}

	public static event ConsoleCancelEventHandler CancelKeyPress
	{
		add
		{
			//IL_0024: Unknown result type (might be due to invalid IL or missing references)
			//IL_002e: Expected O, but got Unknown
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				cancelKeyPress = (ConsoleCancelEventHandler)global::System.Delegate.Combine((global::System.Delegate)(object)cancelKeyPress, (global::System.Delegate)(object)value);
			}
		}
		remove
		{
			//IL_0024: Unknown result type (might be due to invalid IL or missing references)
			//IL_002e: Expected O, but got Unknown
			RuntimeHelpers.EnsureSufficientExecutionStack();
			lock (gate)
			{
				cancelKeyPress = (ConsoleCancelEventHandler)global::System.Delegate.Remove((global::System.Delegate)(object)cancelKeyPress, (global::System.Delegate)(object)value);
			}
		}
	}

	[ModuleInitializer]
	internal static void Install()
	{
		RuntimeHelpers.EnsureSufficientExecutionStack();
		try
		{
			sink = Console.Out;
			Console.SetOut((TextWriter)(object)new Tracker(sink));
			Console.SetIn((TextReader)(object)new EchoTracker(Console.In));
			sink.Write(Csi + "?7000h");
		}
		catch
		{
		}
	}

	public static void Clear()
	{
		RuntimeHelpers.EnsureSufficientExecutionStack();
		lock (gate)
		{
			Emit(Csi + "2J");
			left = 0;
			top = 0;
		}
	}

	public static void SetCursorPosition(int leftPosition, int topPosition)
	{
		//IL_0014: Unknown result type (might be due to invalid IL or missing references)
		//IL_0027: Unknown result type (might be due to invalid IL or missing references)
		RuntimeHelpers.EnsureSufficientExecutionStack();
		if (leftPosition < 0)
		{
			throw new ArgumentOutOfRangeException("left");
		}
		if (topPosition < 0)
		{
			throw new ArgumentOutOfRangeException("top");
		}
		lock (gate)
		{
			Emit(string.Concat(new string[5]
			{
				Csi,
				(topPosition + 1).ToString(),
				";",
				(leftPosition + 1).ToString(),
				"H"
			}));
			left = leftPosition;
			top = topPosition;
		}
	}

	public static void ResetColor()
	{
		RuntimeHelpers.EnsureSufficientExecutionStack();
		lock (gate)
		{
			foreground = 7;
			background = 0;
			Emit(Csi + "0m");
		}
	}

	public static void SetWindowSize(int width, int height)
	{
		RuntimeHelpers.EnsureSufficientExecutionStack();
		RequirePositive(width, "width");
		RequirePositive(height, "height");
	}

	public static void SetBufferSize(int width, int height)
	{
		RuntimeHelpers.EnsureSufficientExecutionStack();
		RequirePositive(width, "width");
		RequirePositive(height, "height");
	}

	public static void SetWindowPosition(int left, int top)
	{
		RuntimeHelpers.EnsureSufficientExecutionStack();
		RequireNonNegative(left, "left");
		RequireNonNegative(top, "top");
	}

	public static void Beep()
	{
	}

	public static void Beep(int frequency, int duration)
	{
		//IL_0020: Unknown result type (might be due to invalid IL or missing references)
		//IL_0036: Unknown result type (might be due to invalid IL or missing references)
		RuntimeHelpers.EnsureSufficientExecutionStack();
		if (frequency < 37 || frequency > 32767)
		{
			throw new ArgumentOutOfRangeException("frequency");
		}
		if (duration <= 0)
		{
			throw new ArgumentOutOfRangeException("duration");
		}
	}

	public static Stream OpenStandardInput()
	{
		RuntimeHelpers.EnsureSufficientExecutionStack();
		return (Stream)(object)new InputStream();
	}

	public static Stream OpenStandardInput(int bufferSize)
	{
		RuntimeHelpers.EnsureSufficientExecutionStack();
		RequireNonNegative(bufferSize, "bufferSize");
		return (Stream)(object)new InputStream();
	}

	private static int WindowSize(string key, int fallback)
	{
		RuntimeHelpers.EnsureSufficientExecutionStack();
		object data = AppContext.GetData(key);
		return (data is int && (int)data > 0) ? ((int)data) : fallback;
	}

	private static void RequirePositive(int value, string name)
	{
		//IL_0013: Unknown result type (might be due to invalid IL or missing references)
		RuntimeHelpers.EnsureSufficientExecutionStack();
		if (value <= 0)
		{
			throw new ArgumentOutOfRangeException(name);
		}
	}

	private static void RequireNonNegative(int value, string name)
	{
		//IL_0010: Unknown result type (might be due to invalid IL or missing references)
		RuntimeHelpers.EnsureSufficientExecutionStack();
		if (value < 0)
		{
			throw new ArgumentOutOfRangeException(name);
		}
	}

	private static void SetColor(ConsoleColor color, bool isForeground)
	{
		//IL_0007: Unknown result type (might be due to invalid IL or missing references)
		//IL_0009: Expected I4, but got Unknown
		//IL_002d: Unknown result type (might be due to invalid IL or missing references)
		RuntimeHelpers.EnsureSufficientExecutionStack();
		int num = (int)color;
		if (num < 0 || num > 15)
		{
			throw new ArgumentException("Invalid color", isForeground ? "ForegroundColor" : "BackgroundColor");
		}
		int num2 = ((num >= 8) ? (isForeground ? 90 : 100) : (isForeground ? 30 : 40));
		lock (gate)
		{
			if (isForeground)
			{
				foreground = num;
			}
			else
			{
				background = num;
			}
			Emit(Csi + (num2 + ansiOffsets[num & 7]) + "m");
		}
	}

	private static void Emit(string sequence)
	{
		RuntimeHelpers.EnsureSufficientExecutionStack();
		try
		{
			TextWriter @out = sink;
			if (@out == null)
			{
				@out = Console.Out;
			}
			@out.Write(sequence);
			@out.Flush();
		}
		catch
		{
		}
	}

	private static void Advance(char c)
	{
		RuntimeHelpers.EnsureSufficientExecutionStack();
		lock (gate)
		{
			switch (c)
			{
			case '\n':
				top++;
				left = 0;
				break;
			case '\r':
				left = 0;
				break;
			case '\b':
				if (left > 0)
				{
					left--;
				}
				break;
			default:
				left++;
				break;
			}
		}
	}

	private static void Advance(string text)
	{
		RuntimeHelpers.EnsureSufficientExecutionStack();
		if (text != null)
		{
			for (int i = 0; i < text.Length; i++)
			{
				Advance(text[i]);
			}
		}
	}

	public static ValueTuple<int, int> GetCursorPosition()
	{
		//IL_0023: Unknown result type (might be due to invalid IL or missing references)
		//IL_0028: Unknown result type (might be due to invalid IL or missing references)
		//IL_0036: Unknown result type (might be due to invalid IL or missing references)
		RuntimeHelpers.EnsureSufficientExecutionStack();
		lock (gate)
		{
			return new ValueTuple<int, int>(left, top);
		}
	}

	static __CSharpShellConsoleCursor()
	{
		//IL_004e: Unknown result type (might be due to invalid IL or missing references)
		//IL_0058: Expected O, but got Unknown
		//IL_0059: Unknown result type (might be due to invalid IL or missing references)
		//IL_0063: Expected O, but got Unknown
		int[] array = new int[8];
		RuntimeHelpers.InitializeArray((global::System.Array)array, (RuntimeFieldHandle)/*OpCode not supported: LdMemberToken*/);
		ansiOffsets = array;
		cursorVisible = true;
		cursorSize = 100;
		title = string.Empty;
		inputEncoding = (Encoding)new UTF8Encoding(false);
		outputEncoding = (Encoding)new UTF8Encoding(false);
	}
}
