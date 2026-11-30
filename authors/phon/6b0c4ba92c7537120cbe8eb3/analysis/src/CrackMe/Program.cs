using System;
using System.Diagnostics;
using System.IO;
using System.Runtime.CompilerServices;
using System.Security.Cryptography;
using System.Text;

namespace CrackMe;

internal class Program
{
	private static void Main()
	{
		RuntimeHelpers.EnsureSufficientExecutionStack();
		__CSharpShellConsoleCursor.Title = "CrackMe";
		if (Debugger.IsAttached)
		{
			Console.WriteLine("[-] Ошибка инициализации.");
			return;
		}
		string text = "/storage/emulated/0/CSharpShell/Projects/CrackMe/CrackMe";
		string text2 = (Directory.Exists(text) ? text : AppContext.BaseDirectory);
		string text3 = Path.Combine(text2, "CrackMe.exe");
		if (!File.Exists(text3))
		{
			text3 = Path.Combine(text2, "Program.cs");
		}
		string text4 = Path.Combine(text2, "data.jkp");
		if (!File.Exists(text4))
		{
			if (!File.Exists(text3))
			{
				Console.WriteLine("[-] Не найден файл: " + text3);
				Console.ReadLine();
				return;
			}
			GenerateDataJkp(text3, text4);
		}
		try
		{
			byte[] fileHash = ComputeFileHash(text3);
			byte[] blob = File.ReadAllBytes(text4);
			byte[] array = DecryptJkpCascade(blob, fileHash);
			Console.WriteLine("=== CrackMe ===");
			Console.Write("Введите пароль (до 25 цифр): ");
			string text5 = Console.ReadLine() ?? string.Empty;
			if (CryptographicOperations.FixedTimeEquals(global::System.ReadOnlySpan<byte>.op_Implicit(Encoding.ASCII.GetBytes(text5)), global::System.ReadOnlySpan<byte>.op_Implicit(array)))
			{
				__CSharpShellConsoleCursor.ForegroundColor = (ConsoleColor)10;
				Console.WriteLine("[+] Доступ разрешен! Пароль верный.");
			}
			else
			{
				__CSharpShellConsoleCursor.ForegroundColor = (ConsoleColor)12;
				Console.WriteLine("[-] Неверный пароль.");
			}
			global::System.Array.Clear((global::System.Array)array, 0, array.Length);
		}
		catch (CryptographicException)
		{
			__CSharpShellConsoleCursor.ForegroundColor = (ConsoleColor)4;
			Console.WriteLine("[!] Нарушена целостность файлов! Запуск невозможен.");
		}
		finally
		{
			__CSharpShellConsoleCursor.ResetColor();
			Console.ReadLine();
		}
	}

	private static void GenerateDataJkp(string targetFile, string outPath)
	{
		//IL_0068: Unknown result type (might be due to invalid IL or missing references)
		//IL_00c0: Unknown result type (might be due to invalid IL or missing references)
		//IL_00c7: Expected O, but got Unknown
		//IL_0100: Unknown result type (might be due to invalid IL or missing references)
		//IL_0107: Expected O, but got Unknown
		//IL_012c: Unknown result type (might be due to invalid IL or missing references)
		//IL_0133: Expected O, but got Unknown
		RuntimeHelpers.EnsureSufficientExecutionStack();
		int @int = RandomNumberGenerator.GetInt32(8, 26);
		byte[] array = GC.AllocateArray<byte>(@int, false);
		for (int i = 0; i < @int; i++)
		{
			array[i] = (byte)(48 + RandomNumberGenerator.GetInt32(0, 10));
		}
		byte[] array2 = ComputeFileHash(targetFile);
		byte[] bytes = RandomNumberGenerator.GetBytes(16);
		byte[] bytes2 = RandomNumberGenerator.GetBytes(12);
		byte[] bytes3 = RandomNumberGenerator.GetBytes(12);
		byte[] array3 = Rfc2898DeriveBytes.Pbkdf2(array2, bytes, 100000, HashAlgorithmName.SHA256, 64);
		byte[] subArray = array3[..global::System.Index.op_Implicit(32)];
		byte[] subArray2 = array3[global::System.Index.op_Implicit(32)..global::System.Index.op_Implicit(64)];
		byte[] array4 = GC.AllocateArray<byte>(array.Length, false);
		byte[] array5 = GC.AllocateArray<byte>(16, false);
		AesGcm val = new AesGcm(subArray2, 16);
		try
		{
			val.Encrypt(bytes3, array, array4, array5, (byte[])null);
		}
		finally
		{
			((global::System.IDisposable)val)?.Dispose();
		}
		byte[] array6 = GC.AllocateArray<byte>(array4.Length, false);
		byte[] array7 = GC.AllocateArray<byte>(16, false);
		ChaCha20Poly1305 val2 = new ChaCha20Poly1305(subArray);
		try
		{
			val2.Encrypt(bytes2, array4, array6, array7, (byte[])null);
		}
		finally
		{
			((global::System.IDisposable)val2)?.Dispose();
		}
		FileStream val3 = new FileStream(outPath, (FileMode)2, (FileAccess)2);
		try
		{
			((Stream)val3).Write(global::System.ReadOnlySpan<byte>.op_Implicit(bytes));
			((Stream)val3).Write(global::System.ReadOnlySpan<byte>.op_Implicit(bytes2));
			((Stream)val3).Write(global::System.ReadOnlySpan<byte>.op_Implicit(array7));
			((Stream)val3).Write(global::System.ReadOnlySpan<byte>.op_Implicit(bytes3));
			((Stream)val3).Write(global::System.ReadOnlySpan<byte>.op_Implicit(array5));
			((Stream)val3).Write(global::System.ReadOnlySpan<byte>.op_Implicit(array6));
		}
		finally
		{
			((global::System.IDisposable)val3)?.Dispose();
		}
		global::System.Array.Clear((global::System.Array)array, 0, array.Length);
		global::System.Array.Clear((global::System.Array)array3, 0, array3.Length);
	}

	private static byte[] ComputeFileHash(string filePath)
	{
		//IL_000b: Unknown result type (might be due to invalid IL or missing references)
		//IL_0011: Expected O, but got Unknown
		RuntimeHelpers.EnsureSufficientExecutionStack();
		FileStream val = new FileStream(filePath, (FileMode)3, (FileAccess)1, (FileShare)1);
		try
		{
			return SHA256.HashData((Stream)(object)val);
		}
		finally
		{
			((global::System.IDisposable)val)?.Dispose();
		}
	}

	private static byte[] DecryptJkpCascade(byte[] blob, byte[] fileHash)
	{
		//IL_0075: Unknown result type (might be due to invalid IL or missing references)
		//IL_00c5: Unknown result type (might be due to invalid IL or missing references)
		//IL_00cc: Expected O, but got Unknown
		//IL_0014: Unknown result type (might be due to invalid IL or missing references)
		//IL_010a: Unknown result type (might be due to invalid IL or missing references)
		//IL_0111: Expected O, but got Unknown
		RuntimeHelpers.EnsureSufficientExecutionStack();
		if (blob.Length < 73)
		{
			throw new CryptographicException();
		}
		global::System.ReadOnlySpan<byte> readOnlySpan = global::System.ReadOnlySpan<byte>.op_Implicit(blob);
		global::System.ReadOnlySpan<byte> readOnlySpan2 = readOnlySpan.Slice(0, 16);
		global::System.ReadOnlySpan<byte> readOnlySpan3 = readOnlySpan.Slice(16, 12);
		global::System.ReadOnlySpan<byte> readOnlySpan4 = readOnlySpan.Slice(28, 16);
		global::System.ReadOnlySpan<byte> readOnlySpan5 = readOnlySpan.Slice(44, 12);
		global::System.ReadOnlySpan<byte> readOnlySpan6 = readOnlySpan.Slice(56, 16);
		global::System.ReadOnlySpan<byte> readOnlySpan7 = readOnlySpan.Slice(72);
		byte[] array = Rfc2898DeriveBytes.Pbkdf2(global::System.ReadOnlySpan<byte>.op_Implicit(fileHash), readOnlySpan2, 100000, HashAlgorithmName.SHA256, 64);
		byte[] subArray = array[..global::System.Index.op_Implicit(32)];
		byte[] subArray2 = array[global::System.Index.op_Implicit(32)..global::System.Index.op_Implicit(64)];
		byte[] array2 = GC.AllocateArray<byte>(readOnlySpan7.Length, false);
		ChaCha20Poly1305 val = new ChaCha20Poly1305(subArray);
		try
		{
			val.Decrypt(readOnlySpan3, readOnlySpan7, readOnlySpan4, global::System.Span<byte>.op_Implicit(array2), default(global::System.ReadOnlySpan<byte>));
		}
		finally
		{
			((global::System.IDisposable)val)?.Dispose();
		}
		byte[] array3 = GC.AllocateArray<byte>(array2.Length, false);
		AesGcm val2 = new AesGcm(subArray2, 16);
		try
		{
			val2.Decrypt(readOnlySpan5, global::System.ReadOnlySpan<byte>.op_Implicit(array2), readOnlySpan6, global::System.Span<byte>.op_Implicit(array3), default(global::System.ReadOnlySpan<byte>));
		}
		finally
		{
			((global::System.IDisposable)val2)?.Dispose();
		}
		global::System.Array.Clear((global::System.Array)array, 0, array.Length);
		global::System.Array.Clear((global::System.Array)array2, 0, array2.Length);
		return array3;
	}
}
