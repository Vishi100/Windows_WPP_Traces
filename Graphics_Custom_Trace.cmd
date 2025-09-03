rem ****************************************************************************
rem Add GpuVaPagingHistorySize to have more number of paging events
rem
rem This should not be enabled by default. Enable only if required.
rem
rem Return Values
rem
rem     0 - Success
rem     1 - Failure
rem
rem ****************************************************************************
rem reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\GraphicsDrivers\MemoryManager" /v GpuVaPagingHistorySize /t REG_DWORD /d 0x00100000 /f


rem ****************************************************************************
rem Modify existing Globallogger to log Context Switch info also
rem
rem Return Values
rem
rem     0 - Success
rem     1 - Failure
rem
rem ****************************************************************************
echo Editing existing Globallogger Register entry to log additional info
%EL% reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\GlobalLogger" /v EnableKernelFlags /t REG_BINARY /d 05200000864200000000000000000000 /f

rem ****************************************************************************
rem Enable CaptureState Tracing
rem
rem Return Values
rem
rem     0 - Success
rem     1 - Failure
rem
rem ****************************************************************************
echo CobaltPerfLogger trace Registry Enteries
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger" /v Start /t REG_DWORD /d 0x00000001 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger" /v FileMax /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger" /v FileName /t REG_SZ /d C:\Data\SystemData\ETW\CaptureState.etl /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger" /v FlushTimer /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger" /v LogFileMode /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger" /v MaxFileSize /t REG_DWORD /d 0x2000 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger" /v Guid /t REG_SZ /d "{3c599642-5af2-11ea-a1f1-12037f439358}" /f

rem TRACE_DXC
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{802ec45a-1e99-4b83-9920-87c98277ba9d}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{802ec45a-1e99-4b83-9920-87c98277ba9d}" /v EnableFlags /t REG_DWORD /d 0x10FFFF /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{802ec45a-1e99-4b83-9920-87c98277ba9d}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_UMD
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{a688ee40-d8d9-4736-b6f9-6b74935ba3b1}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{a688ee40-d8d9-4736-b6f9-6b74935ba3b1}" /v EnableFlags /t REG_DWORD /d 0xffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{a688ee40-d8d9-4736-b6f9-6b74935ba3b1}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_DXGI
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{CA11C036-0102-4A2D-A6AD-F03CFED5D3C9}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{CA11C036-0102-4A2D-A6AD-F03CFED5D3C9}" /v EnableFlags /t REG_DWORD /d 0xf /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{CA11C036-0102-4A2D-A6AD-F03CFED5D3C9}" /v EnableLevel /t REG_DWORD /d 0x6 /f

rem TRACE_D3D12
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{5d8087dd-3a9b-4f56-90df-49196cdc4f11}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{5d8087dd-3a9b-4f56-90df-49196cdc4f11}" /v EnableFlags /t REG_DWORD /d 0xffffffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{5d8087dd-3a9b-4f56-90df-49196cdc4f11}" /v EnableLevel /t REG_DWORD /d 0x6 /f

rem TRACE_D3D11
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{db6f6ddb-ac77-4e88-8253-819df9bbf140}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{db6f6ddb-ac77-4e88-8253-819df9bbf140}" /v EnableFlags /t REG_DWORD /d 0xffffffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{db6f6ddb-ac77-4e88-8253-819df9bbf140}" /v EnableLevel /t REG_DWORD /d 0x6 /f

rem TRACE_D3D10LEVEL9
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{7E7D3382-023C-43cb-95D2-6F0CA6D70381}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{7E7D3382-023C-43cb-95D2-6F0CA6D70381}" /v EnableFlags /t REG_DWORD /d 0x1 /f

rem TRACE_D3DSCACHE
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{2d4ebca6-ea64-453f-a292-ae2ea0ee513b}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{2d4ebca6-ea64-453f-a292-ae2ea0ee513b}" /v EnableFlags /t REG_DWORD /d 0xf /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{2d4ebca6-ea64-453f-a292-ae2ea0ee513b}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_MIRAGE
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{356E1338-04AD-420E-8B8A-A2EB678541CF}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{356E1338-04AD-420E-8B8A-A2EB678541CF}" /v EnableFlags /t REG_DWORD /d 0xf00000 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{356E1338-04AD-420E-8B8A-A2EB678541CF}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_DHD
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{19d9d739-da0a-41a0-b97f-24ed27abc9fb}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{19d9d739-da0a-41a0-b97f-24ed27abc9fb}" /v EnableFlags /t REG_DWORD /d 0xffffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{19d9d739-da0a-41a0-b97f-24ed27abc9fb}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_D3D9_PRESENT
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{783ACA0A-790E-4d7f-8451-AA850511C6B9}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{783ACA0A-790E-4d7f-8451-AA850511C6B9}" /v EnableFlags /t REG_DWORD /d 0xf /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\CobaltPerfLogger\{783ACA0A-790E-4d7f-8451-AA850511C6B9}" /v EnableLevel /t REG_DWORD /d 0x6 /f


rem ****************************************************************************
rem Enable NoCaptureState Tracing
rem
rem Return Values
rem
rem     0 - Success
rem     1 - Failure
rem
rem ****************************************************************************
echo NoCaptureState trace Registry Enteries
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState" /v Start /t REG_DWORD /d 0x00000001 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState" /v FileMax /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState" /v FileName /t REG_SZ /d C:\Data\SystemData\ETW\NoCaptureState.etl /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState" /v FlushTimer /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState" /v LogFileMode /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState" /v MaxFileSize /t REG_DWORD /d 0x2000 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState" /v Guid /t REG_SZ /d "{3c599640-5af2-11ea-a1f1-12037f439358}" /f

rem TRACE_XAML
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{531A35AB-63CE-4BCF-AA98-F88C7A89E455}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{531A35AB-63CE-4BCF-AA98-F88C7A89E455}" /v EnableFlags /t REG_DWORD /d 0xffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{531A35AB-63CE-4BCF-AA98-F88C7A89E455}" /v EnableLevel /t REG_DWORD /d 0x4 /f

rem TRACE_WARP
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{ee685ec4-8270-4b08-9e4e-8b356f48f92f}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{ee685ec4-8270-4b08-9e4e-8b356f48f92f}" /v EnableFlags /t REG_DWORD /d 0x0 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{ee685ec4-8270-4b08-9e4e-8b356f48f92f}" /v EnableLevel /t REG_DWORD /d 0x1 /f

rem TRACE_DXC
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{802ec45a-1e99-4b83-9920-87c98277ba9d}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{802ec45a-1e99-4b83-9920-87c98277ba9d}" /v EnableFlags /t REG_DWORD /d 0x208041 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{802ec45a-1e99-4b83-9920-87c98277ba9d}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_MF
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{f404b94e-27e0-4384-bfe8-1d8d390b0aa3}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{362007f7-6e50-4044-9082-dfa078c63a73}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{362007f7-6e50-4044-9082-dfa078c63a73}" /v EnableFlags /t REG_DWORD /d 0x000000000000ffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{362007f7-6e50-4044-9082-dfa078c63a73}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_WME
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{8f2048e0-f260-4f57-a8d1-932376291682}" /v Enabled /t REG_DWORD /d 0x1 /f

rem TRACE_SCHEDULEGUID
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{8cc44e31-7f28-4f45-9938-4810ff517464}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{8cc44e31-7f28-4f45-9938-4810ff517464}" /v EnableFlags /t REG_DWORD /d 0xffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{8cc44e31-7f28-4f45-9938-4810ff517464}" /v EnableLevel /t REG_DWORD /d 0x6 /f

rem TRACE_SC
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{30336ed4-e327-447c-9de0-51b652c86108}" /v Enabled /t REG_DWORD /d 0x1 /f

rem TRACE_WIN32K
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{8c416c79-d49b-4f01-a467-e56d3aa8234c}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{8c416c79-d49b-4f01-a467-e56d3aa8234c}" /v EnableFlags /t REG_DWORD /d 0xffff /f

rem TRACE_DWM
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{a42c77db-874f-422e-9b44-6d89fe2bd3e5}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{a42c77db-874f-422e-9b44-6d89fe2bd3e5}" /v EnableFlags /t REG_DWORD /d 0x000000007fffffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{a42c77db-874f-422e-9b44-6d89fe2bd3e5}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_DWM2
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{8c9dd1ad-e6e5-4b07-b455-684a9d879900}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{8c9dd1ad-e6e5-4b07-b455-684a9d879900}" /v EnableFlags /t REG_DWORD /d 0xFFFF /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{8c9dd1ad-e6e5-4b07-b455-684a9d879900}" /v EnableLevel /t REG_DWORD /d 0x6 /f

rem TRACE_DWM3
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{9e9bba3c-2e38-40cb-99f4-9e8281425164}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{9e9bba3c-2e38-40cb-99f4-9e8281425164}" /v EnableFlags /t REG_DWORD /d 0xFFFF /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{9e9bba3c-2e38-40cb-99f4-9e8281425164}" /v EnableLevel /t REG_DWORD /d 0x6 /f

rem TRACE_TESTFRAMEWORK
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{31293f4f-f7bb-487d-8b3b-f537b827352f}" /v Enabled /t REG_DWORD /d 0x1 /f

rem TRACE_TEST
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{42C4E0C1-0D92-46f0-842C-1E791FA78D52}" /v Enabled /t REG_DWORD /d 0x1 /f

rem TRACE_DSHOW
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{28cf047a-2437-4b24-b653-b9446a419a69}" /v Enabled /t REG_DWORD /d 0x1 /f

rem TRACE_AE
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{a6a00efd-21f2-4a99-807e-9b3bf1d90285}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{a6a00efd-21f2-4a99-807e-9b3bf1d90285}" /v EnableFlags /t REG_DWORD /d 0x000000000000ffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{a6a00efd-21f2-4a99-807e-9b3bf1d90285}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_DXVA2
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{a0386e75-f70c-464c-a9ce-33c44e091623}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{a0386e75-f70c-464c-a9ce-33c44e091623}" /v EnableFlags /t REG_DWORD /d 0xffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{a0386e75-f70c-464c-a9ce-33c44e091623}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_DXGIDEBUG
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{F1FF64EF-FAF3-5699-8E51-F6EC2FBD97D1}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{F1FF64EF-FAF3-5699-8E51-F6EC2FBD97D1}" /v EnableFlags /t REG_DWORD /d 0xffffffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{F1FF64EF-FAF3-5699-8E51-F6EC2FBD97D1}" /v EnableLevel /t REG_DWORD /d 0x6 /f

rem TRACE_MMCSS
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{f8f10121-b617-4a56-868b-9df1b27fe32c}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{f8f10121-b617-4a56-868b-9df1b27fe32c}" /v EnableFlags /t REG_DWORD /d 0xffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{f8f10121-b617-4a56-868b-9df1b27fe32c}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_WMDRM
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{6e03dd26-581b-4ec5-8f22-601a4de5f022}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{6e03dd26-581b-4ec5-8f22-601a4de5f022}" /v EnableFlags /t REG_DWORD /d 0xffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{6e03dd26-581b-4ec5-8f22-601a4de5f022}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_WMP
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{681069c4-b785-466a-bc63-4aa616644b68}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{681069c4-b785-466a-bc63-4aa616644b68}" /v EnableFlags /t REG_DWORD /d 0xffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{681069c4-b785-466a-bc63-4aa616644b68}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_DVD
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{75d4a1bb-7cc6-44b1-906d-d5e05be6d060}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{75d4a1bb-7cc6-44b1-906d-d5e05be6d060}" /v EnableFlags /t REG_DWORD /d 0xffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{75d4a1bb-7cc6-44b1-906d-d5e05be6d060}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_HME
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{63770680-05F1-47E0-928A-9ACFDCF52147}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{63770680-05F1-47E0-928A-9ACFDCF52147}" /v EnableFlags /t REG_DWORD /d 0xffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{63770680-05F1-47E0-928A-9ACFDCF52147}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_HDDVD
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{779d8cdc-666b-4bf4-a367-9df89d6901e8}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{779d8cdc-666b-4bf4-a367-9df89d6901e8}" /v EnableFlags /t REG_DWORD /d 0xffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{779d8cdc-666b-4bf4-a367-9df89d6901e8}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_DWMAPIGUID
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{71dd85bc-d474-4974-b0f6-93ffc5bfbd04}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{71dd85bc-d474-4974-b0f6-93ffc5bfbd04}" /v EnableLevel /t REG_DWORD /d 0x6 /f

rem TRACE_CODEC
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{ea6d6e3b-7014-4ab1-85db-4a50cda32a82}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{ea6d6e3b-7014-4ab1-85db-4a50cda32a82}" /v EnableFlags /t REG_DWORD /d 0xffff /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{ea6d6e3b-7014-4ab1-85db-4a50cda32a82}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_D2D
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{dcb453db-c652-48be-a0f8-a64459d5162e}" /v Enabled /t REG_DWORD /d 0x1 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{dcb453db-c652-48be-a0f8-a64459d5162e}" /v EnableFlags /t REG_DWORD /d 0 /f
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{dcb453db-c652-48be-a0f8-a64459d5162e}" /v EnableLevel /t REG_DWORD /d 0x5 /f

rem TRACE_D2DSCENARIOS
reg add "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\WMI\Autologger\NoCaptureState\{712909c0-6e57-4121-b639-87c8bf9004e0}" /v Enabled /t REG_DWORD /d 0x1 /f
