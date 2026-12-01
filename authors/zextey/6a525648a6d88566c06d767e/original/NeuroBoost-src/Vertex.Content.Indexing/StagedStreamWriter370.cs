using System;
using System.Runtime.InteropServices;

namespace Vertex.Content.Indexing;

internal static class StagedStreamWriter370
{
	public const uint _remoteTelemetry606 = 1024u;

	public const uint _pendingVector758 = 256u;

	public const uint _bufferedBatch961 = 32u;

	public const uint _transientPolicy602 = 64u;

	public const int _stagedConnector448 = -11;

	public const uint _transientTrace954 = 4u;

	[DllImport("psapi.dll", SetLastError = true)]
	public static extern bool EmptyWorkingSet(IntPtr hProcess);

	[DllImport("kernel32.dll", SetLastError = true)]
	public static extern IntPtr OpenProcess(uint processAccess, bool bInheritHandle, int processId);

	[DllImport("kernel32.dll", SetLastError = true)]
	[return: MarshalAs(UnmanagedType.Bool)]
	public static extern bool CloseHandle(IntPtr hObject);

	[DllImport("ntdll.dll", SetLastError = true)]
	public static extern int NtSetTimerResolution(uint DesiredResolution, bool SetResolution, out uint CurrentResolution);

	[DllImport("kernel32.dll", SetLastError = true)]
	public static extern UIntPtr SetThreadAffinityMask(IntPtr hThread, UIntPtr dwThreadAffinityMask);

	[DllImport("kernel32.dll", SetLastError = true)]
	public static extern IntPtr OpenThread(uint dwDesiredAccess, bool bInheritHandle, uint dwThreadId);

	[DllImport("kernel32.dll", SetLastError = true)]
	public static extern IntPtr GetStdHandle(int nStdHandle);

	[DllImport("kernel32.dll", SetLastError = true)]
	public static extern bool GetConsoleMode(IntPtr hConsoleHandle, out uint lpMode);

	[DllImport("kernel32.dll", SetLastError = true)]
	public static extern bool SetConsoleMode(IntPtr hConsoleHandle, uint dwMode);
}
