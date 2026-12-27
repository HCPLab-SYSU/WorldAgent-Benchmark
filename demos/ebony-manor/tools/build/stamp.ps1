param(
  [Parameter(Mandatory=$true)][string]$Program,
  [Parameter(Mandatory=$true)][string]$IconFile
)
# Standard Win32 icon resources in a local copy of the unsigned Godot export template.
$ErrorActionPreference='Stop'
if (-not ('EbonyManorBuild.Brand' -as [type])) {
Add-Type -TypeDefinition @"
using System;
using System.IO;
using System.Runtime.InteropServices;
using System.ComponentModel;
namespace EbonyManorBuild {
  public static class Brand {
    [DllImport("kernel32.dll", CharSet=CharSet.Unicode, SetLastError=true)]
    static extern IntPtr BeginUpdateResource(string file, bool deleteExisting);
    [DllImport("kernel32.dll", CharSet=CharSet.Unicode, SetLastError=true)]
    static extern bool UpdateResource(IntPtr h, IntPtr type, IntPtr name, ushort lang, byte[] data, uint len);
    [DllImport("kernel32.dll", CharSet=CharSet.Unicode, SetLastError=true)]
    static extern bool EndUpdateResource(IntPtr h, bool discard);
    static void Put(IntPtr h, int type, int name, ushort language, byte[] bytes) {
      if (!UpdateResource(h,(IntPtr)type,(IntPtr)name,language,bytes,(uint)bytes.Length))
        throw new Win32Exception(Marshal.GetLastWin32Error());
    }
    public static void Apply(string file, string icon) {
      var data = File.ReadAllBytes(icon);
      if (Path.GetFileName(file)!="EbonyManor.exe" || !Path.GetExtension(icon).Equals(".png")) throw new ArgumentException();
      var table = new MemoryStream();
      var stream = new BinaryWriter(table);
      stream.Write((ushort)0); stream.Write((ushort)1); stream.Write((ushort)1);
      stream.Write((uint)0); stream.Write((ushort)1); stream.Write((ushort)32);
      stream.Write((uint)data.Length); stream.Write((ushort)742);
      var h=BeginUpdateResource(file,false);
      if(h==IntPtr.Zero)throw new Win32Exception(Marshal.GetLastWin32Error());
      try {
        Put(h,3,742,1033,data);
        IntPtr group = Marshal.StringToHGlobalUni("GODOT_ICON");
        try {
          byte[] info=table.ToArray();
          if (!UpdateResource(h,(IntPtr)14,group,1033,info,(uint)info.Length))
            throw new Win32Exception(Marshal.GetLastWin32Error());
        } finally { Marshal.FreeHGlobal(group); }
      } catch { EndUpdateResource(h,true); throw; }
      if(!EndUpdateResource(h,false))throw new Win32Exception(Marshal.GetLastWin32Error());
    }
  }
}
"@
}
[EbonyManorBuild.Brand]::Apply($Program,$IconFile)

