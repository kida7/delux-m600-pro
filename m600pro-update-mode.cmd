@echo off
rem Puts a wired Delux M600 Pro or M900 Pro into update mode. It sends one command (report 10 08) and changes nothing else.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=(Get-Content -Raw '%~f0'); iex $s.Substring($s.LastIndexOf('#PS')+3)"
pause
exit /b
#PS
Add-Type @'
using System;using System.Runtime.InteropServices;using Microsoft.Win32.SafeHandles;
public class M600{
[DllImport("kernel32.dll",CharSet=CharSet.Unicode,SetLastError=true)]static extern SafeFileHandle CreateFile(string n,uint a,uint s,IntPtr p,uint d,uint f,IntPtr t);
[DllImport("hid.dll",SetLastError=true)]static extern bool HidD_SetFeature(SafeFileHandle h,byte[] b,int n);
public static bool Go(string p){using(var h=CreateFile(p,0xC0000000,3,IntPtr.Zero,3,0,IntPtr.Zero)){var b=new byte[262];b[0]=0x10;b[1]=8;for(int i=0;i<10;i++){if(HidD_SetFeature(h,b,262))return true;System.Threading.Thread.Sleep(200);}return false;}}}
'@
$d=@(Get-CimInstance Win32_PnPEntity -Filter "DeviceID LIKE 'HID%'" | Where-Object {$_.DeviceID -match 'VID_1D57&PID_(FA72|FA26|2250|FA73|FA24|FA29)&MI_02&COL04'})[0]
if(-not $d){'Khong thay chuot. Gat OFF, cam cap USB roi chay lai. / Mouse not found: switch OFF, plug the cable in, run again.'}
elseif([M600]::Go('\\?\'+($d.DeviceID -replace '\\','#')+'#{4d1e55b2-f16f-11cf-88cb-001111000030}')){'Xong. Quay lai trang web, lam buoc 2. / Done. Go back to the web page, step 2.'}
else{'Chuot khong nhan lenh. Rut cap, cam lai roi chay lai. / No answer: replug the cable and run again.'}
