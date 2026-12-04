# ==== Barra de título oscura para SoulseekQt (Windows 10/11) ====
# La barra de título la dibuja Windows, no Qt. Este script le pide a Windows
# (DWM) que la pinte oscura en todas las ventanas de SoulseekQt, incluidas las
# que se abren después (diálogos, opciones...). Termina solo al cerrar SoulseekQt.
param(
    [string]$ProcessName = "SoulseekQt"
)

Add-Type -TypeDefinition @"
using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;

public static class DarkTitleBar {
    [DllImport("dwmapi.dll")]
    static extern int DwmSetWindowAttribute(IntPtr hwnd, int attr, ref int value, int size);

    delegate bool EnumWindowsProc(IntPtr hwnd, IntPtr lParam);
    [DllImport("user32.dll")] static extern bool EnumWindows(EnumWindowsProc cb, IntPtr lParam);
    [DllImport("user32.dll")] static extern uint GetWindowThreadProcessId(IntPtr hwnd, out uint pid);
    [DllImport("user32.dll")] static extern bool IsWindowVisible(IntPtr hwnd);
    [DllImport("user32.dll")] static extern bool SetWindowPos(IntPtr hwnd, IntPtr after, int x, int y, int cx, int cy, uint flags);

    static Dictionary<IntPtr, bool> done = new Dictionary<IntPtr, bool>();

    // caption / text: COLORREF (0x00BBGGRR)
    public static int Apply(uint[] pids, int caption, int text) {
        int count = 0;
        EnumWindows(delegate (IntPtr h, IntPtr l) {
            uint pid;
            GetWindowThreadProcessId(h, out pid);
            if (Array.IndexOf(pids, pid) >= 0 && IsWindowVisible(h) && !done.ContainsKey(h)) {
                int on = 1;
                // 20 = DWMWA_USE_IMMERSIVE_DARK_MODE (Win10 20H1+ / Win11), 19 = Win10 antiguos
                if (DwmSetWindowAttribute(h, 20, ref on, 4) != 0)
                    DwmSetWindowAttribute(h, 19, ref on, 4);
                // 35 = DWMWA_CAPTION_COLOR, 36 = DWMWA_TEXT_COLOR (solo Win11; en Win10 se ignora)
                DwmSetWindowAttribute(h, 35, ref caption, 4);
                DwmSetWindowAttribute(h, 36, ref text, 4);
                // Forzar repintado del marco: NOSIZE|NOMOVE|NOZORDER|NOACTIVATE|FRAMECHANGED
                SetWindowPos(h, IntPtr.Zero, 0, 0, 0, 0, 0x0001 | 0x0002 | 0x0004 | 0x0010 | 0x0020);
                done[h] = true;
                count++;
            }
            return true;
        }, IntPtr.Zero);
        return count;
    }
}
"@

$caption = 0x00221F1E   # #1e1f22 (mismo fondo que dark.qss)
$text    = 0x00DCDCDC   # #dcdcdc

# Esperar hasta 60 s a que SoulseekQt arranque
$deadline = (Get-Date).AddSeconds(60)
while (-not (Get-Process -Name $ProcessName -ErrorAction SilentlyContinue)) {
    if ((Get-Date) -gt $deadline) { exit 1 }
    Start-Sleep -Milliseconds 500
}

# Mientras SoulseekQt siga abierto, aplicar a cualquier ventana nueva
while ($true) {
    $procs = Get-Process -Name $ProcessName -ErrorAction SilentlyContinue
    if (-not $procs) { break }
    [uint32[]]$pids = $procs | ForEach-Object { [uint32]$_.Id }
    [void][DarkTitleBar]::Apply($pids, $caption, $text)
    Start-Sleep -Milliseconds 700
}
