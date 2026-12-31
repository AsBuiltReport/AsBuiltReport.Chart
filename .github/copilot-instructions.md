# AsBuiltReport.Chart — Copilot Instructions

## Architecture Overview

This is a hybrid C# and PowerShell chart module. C# implements chart rendering and PowerShell cmdlet classes; the module manifest exports the cmdlets and `AsBuiltReport.Chart.psm1` selects and imports a precompiled assembly for the current PowerShell edition, operating system, and architecture.

- `Sources/` is the .NET library. `Chart.cs` owns shared static chart settings and reset behavior; chart classes implement rendering; `Sources/PowerShell/` contains one `PSCmdlet` class per exported chart; and `Sources/Enums/` contains shared enum types.
- `Sources/AsBuiltReportChart.csproj` targets `net10.0` for PowerShell 7/Core and `net48` for Windows PowerShell 5.1. ScottPlot, SkiaSharp, and platform-native assets are packaged per target.
- `AsBuiltReport.Chart/` is the PowerShell module. Its manifest exports the `New-*Chart` cmdlets plus `Set-ChartStyle`, `Get-ChartStyle`, and `Reset-ChartStyle`.
- `AsBuiltReport.Chart/Src/Assemblies/` contains the published runtime-specific DLLs loaded by the module: Core assemblies for PowerShell 7 on Linux, Windows, and macOS (x64/arm64), and a Desktop Windows x64 assembly for Windows PowerShell 5.1.
- `Tests/AsBuiltReport.Chart.Functions.Tests.ps1` contains Pester tests for module exports, parameter validation, generated files, chart options, state isolation, and platform-independent behavior.

## Build, Test, and Lint Commands

Restore and build the C# project for the current target framework:

```bash
dotnet restore ./Sources/AsBuiltReportChart.csproj -p:TargetFramework=net10.0
dotnet build ./Sources/AsBuiltReportChart.csproj -c Release -p:TargetFramework=net10.0
```

Run the C# test command used by CI:

```bash
dotnet test --no-build --verbosity normal ./Sources/AsBuiltReportChart.csproj
```

After changing anything under `Sources/`, publish the assembly for the platform being tested and copy the publish output into the matching module assembly directory. CI uses:

```powershell
dotnet publish ./Sources/AsBuiltReportChart.csproj -c Release -r linux-x64 -p:TargetFramework=net10.0
Copy-Item ./Sources/bin/Release/net10.0/linux-x64/publish/* ./AsBuiltReport.Chart/Src/Assemblies/Core/linux-x64 -Recurse
```

Use `osx-arm64`, `osx-x64`, or `win-x64` in place of `linux-x64` for PowerShell 7. For Windows PowerShell 5.1, publish with `-p:TargetFramework=net48` and copy to `AsBuiltReport.Chart/Src/Assemblies/Desktop/windows-x64`.

Run all PowerShell tests (the runner installs/imports Pester 6.2 or newer when needed):

```powershell
.\Tests\Invoke-Tests.ps1
```

Run one chart's tests by filtering the Pester full name:

```powershell
$config = New-PesterConfiguration
$config.Run.Path = '.\Tests\AsBuiltReport.Chart.Functions.Tests.ps1'
$config.Filter.FullName = '*New-PieChart*'
$config.Output.Verbosity = 'Detailed'
Invoke-Pester -Configuration $config
```

For CI-style output or coverage:

```powershell
.\Tests\Invoke-Tests.ps1 -CodeCoverage -OutputFormat NUnitXml
```

Run PowerShell linting with the repository settings:

```powershell
Invoke-ScriptAnalyzer -Path . -Recurse -Settings .\.github\workflows\PSScriptAnalyzerSettings.psd1
```

The settings exclude `PSUseToExportFieldsInManifest`, `PSReviewUnusedParameter`, `PSUseDeclaredVarsMoreThanAssignments`, and `PSAvoidGlobalVars`.

## Key Conventions

### Cross-platform assembly loading

The module loader constructs paths with `[System.IO.Path]::DirectorySeparatorChar` and chooses an assembly from `Core/` or `Desktop/` based on `$PSVersionTable.PSEdition`, OS, and architecture. Preserve this detection and its explicit errors when adding supported platforms or changing module paths; do not hardcode `/` or `\`.

### Static chart state

Chart configuration is stored in static properties. Every `ProcessRecord()` implementation must call `Chart.Reset()` before assigning parameters so options such as legends, borders, and watermarks cannot leak between cmdlet invocations. The test suite has explicit state-isolation coverage.

### Cmdlet behavior and validation

- New chart types require a rendering class in `Sources/`, a corresponding `Sources/PowerShell/<ChartType>Pwsh.cs` cmdlet, a `FunctionsToExport` entry in the module manifest, and a focused Pester context.
- `New-*Chart` cmdlets return the saved `System.IO.FileSystemInfo`, not a string path. Use `$TestDrive` for `-OutputFolderPath` in tests.
- The `ValidatePath` attribute rejects nonexistent output directories.
- `StackedBarChart -Values` is a jagged array with one inner `double[]` per label. For one bar, use the unary comma operator: `@(,[double[]]@(1, 2))`.
- Chart styles persist across chart calls until `Reset-ChartStyle` is called. The built-in `AsBuiltReport`, `AsBuiltReportStatus`, `AsBuiltReportCapacity`, and `AsBuiltReportSequential` palettes can be overridden with `Set-ChartStyle`; heat maps use the sequential palette and signal charts use the non-pale line ordering.

### Contribution workflow

Keep pull requests focused, target the `dev` branch, and update both `README.md` and `CHANGELOG.md` for user-visible features or fixes. Follow Keep a Changelog and the repository's PowerShell style guidance. Public C#, types, namespaces, and PowerShell-facing names use PascalCase.
