<!-- ********** DO NOT EDIT THESE LINKS ********** -->
<p align="center">
    <a href="https://www.asbuiltreport.com/">
        <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/repo-banners/AsBuiltReport.Chart.png" alt="AsBuiltReport.Chart" width="880"></a>
</p>
<p align="center">
    <a href="https://www.powershellgallery.com/packages/AsBuiltReport.Chart/" alt="PowerShell Gallery Version">
        <img src="https://img.shields.io/powershellgallery/v/AsBuiltReport.Chart.svg?color=1F5FD0" /></a>
    <a href="https://www.powershellgallery.com/packages/AsBuiltReport.Chart/" alt="PS Gallery Downloads">
        <img src="https://img.shields.io/powershellgallery/dt/AsBuiltReport.Chart.svg?color=012456" /></a>
    <a href="https://www.powershellgallery.com/packages/AsBuiltReport.Chart/" alt="PS Platform">
        <img src="https://img.shields.io/powershellgallery/p/AsBuiltReport.Chart.svg?color=FFD02B" /></a>
</p>
<p align="center">
    <a href="https://github.com/AsBuiltReport/AsBuiltReport.Chart/graphs/commit-activity" alt="GitHub Last Commit">
        <img src="https://img.shields.io/github/last-commit/AsBuiltReport/AsBuiltReport.Chart/master.svg" /></a>
    <a href="https://raw.githubusercontent.com/AsBuiltReport/AsBuiltReport.Chart/master/LICENSE" alt="GitHub License">
        <img src="https://img.shields.io/github/license/AsBuiltReport/AsBuiltReport.Chart.svg" /></a>
    <a href="https://github.com/AsBuiltReport/AsBuiltReport.Chart/graphs/contributors" alt="GitHub Contributors">
        <img src="https://img.shields.io/github/contributors/AsBuiltReport/AsBuiltReport.Chart.svg?color=012456"/></a>
</p>

<p align="center">
    <a href='https://ko-fi.com/B0B7DDGZ7' target='_blank'><img height='36' style='border:0px;height:36px;' src='https://ko-fi.com/img/githubbutton_sm.svg' border='0' alt='Want to keep alive this project? Support me on Ko-fi' /></a>
</p>
<!-- ********** DO NOT EDIT THESE LINKS ********** -->

AsBuiltReport.Chart is a PowerShell module which provides a set of cmdlets for generating charts and visualizations in As Built Reports. This module is designed to work seamlessly with the AsBuiltReport.Core module, allowing users to create visually appealing and informative reports with ease.

# <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/getting-started.svg" alt="" width="28" height="28" align="top"> Getting Started

The following simple list of instructions will get you started with the AsBuiltReport.Chart module.

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/supported-versions.svg" alt="" width="24" height="24" align="top"> Supported Versions
<!-- ********** Update supported Chart versions ********** -->

### PowerShell

This report is compatible with the following PowerShell versions;

<!-- ********** Update supported PowerShell versions ********** -->
| Windows PowerShell 5.1 |    PowerShell 7    |
| :--------------------: | :----------------: |
|   :white_check_mark:   | :white_check_mark: |

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/language-support.svg" alt="" width="24" height="24" align="top"> Language Support
<!-- ********** Update supported languages ********** -->
The AsBuiltReport Chart supports the following languages;

- English (US) (Default)

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/system-requirements.svg" alt="" width="24" height="24" align="top"> System Requirements
<!-- ********** Update system requirements ********** -->
PowerShell 5.1 or PowerShell 7, and the following PowerShell modules are required for generating an AsBuiltReport Chart.

- [AsBuiltReport.Core Module](https://www.powershellgallery.com/packages/AsBuiltReport.Core/)

### <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/required-privileges.svg" alt="" width="20" height="20" align="top"> Required Privileges

Local user privilege

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/module-installation.svg" alt="" width="24" height="24" align="top"> Module Installation

### PowerShell
<!-- ********** Add installation for any additional PowerShell module(s) ********** -->
```powershell
# Install
install-module AsBuiltReport.Chart -Force

# Update
update-module AsBuiltReport.Chart -Force
```

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/examples.svg" alt="" width="24" height="24" align="top"> Examples
Here are some examples to get you going.

### Pie Chart
```powershell
# Generate a Pie Chart with the title 'Test', values of 1 and 2, labels 'A' and 'B', and export the chart in PNG format. Enable the legend and set the width to 600 pixels, height to 400 pixels, title font size to 20, and label font size to 16.
New-PieChart -Title 'Test' -Values @(1,2) -Labels @('A','B') -Format 'png' -EnableLegend -Width 600 -Height 400 -TitleFontSize 20 -LabelFontSize 16
```
![PieChart](./Samples/PieChart.png)

### Donut Chart
```powershell
# Generate a Donut Chart with the title 'Test', values of 1 and 2, labels 'A' and 'B', and export the chart in PNG format. Enable the legend and set the width to 600 pixels, height to 400 pixels, title font size to 20, and label font size to 16.
New-DonutChart -Title 'Test' -Values @(1,2) -Labels @('A','B') -Format 'png' -EnableLegend -Width 600 -Height 400 -TitleFontSize 20 -LabelFontSize 16
```
![DonutChart](./Samples/DonutChart.png)

### Bar Chart
```powershell
# Generate a Bar Chart with the title 'Test', values of 1 and 2, labels 'A' and 'B', and export the chart in PNG format. Enable the legend and set the width to 600 pixels, height to 400 pixels, title font size to 20, and label font size to 16.
New-BarChart -Title 'Test' -Values @(1,2) -Labels @('A','B') -Format 'png' -EnableLegend -Width 600 -Height 400 -TitleFontSize 20 -LabelFontSize 16 -AxesMarginsTop 1
```
![BarChart](./Samples/BarChart.png)

### Stacked Bar Chart
```powershell
# Generate a Stacked Bar Chart with the title 'Test', values @(1,2) for bar 'A' and @(3,4) for bar 'B' (one inner -Values array per bar matching -Labels), legend categories 'Value1' and 'Value2' for the stacked segments, and export the chart in PNG format. Enable the legend, set the legend orientation to horizontal, align the legend to the upper center, set the width to 600 pixels, height to 400 pixels, title font size to 20, label font size to 16, and axes margins top to 1.
New-StackedBarChart -Title 'Test' -Values @(@(1,2),@(3,4)) -Labels @('A','B') -LegendCategories @('Value1','Value2') -Format 'png' -EnableLegend -LegendOrientation Horizontal -LegendAlignment UpperCenter -Width 600 -Height 400 -TitleFontSize 20 -LabelFontSize 16 -AxesMarginsTop 1
```
![StackedBarChart](./Samples/StackedBarChart.png)

### Single Stacked Bar Chart
```powershell
# Generate a Single Stacked Bar Chart with the title 'Test', values @(18, 15, 10, 5, 8) for bar 'A' and @(18, 15, 10, 5, 8) for bar 'B' (one inner -Values array per bar matching -Labels), legend categories 'Value1' and 'Value2' for the stacked segments, and export the chart in PNG format. Enable the legend, set the legend orientation to horizontal, align the legend to the upper center, set the width to 600 pixels, height to 400 pixels, title font size to 20, label font size to 16, and axes margins top to 1.
New-SingleStackedBarChart -Title 'Test' -Values @(18, 15, 10, 5, 8) -Label 'Workload Type' -LegendCategories @('Category 1', 'Category 2', 'Category 3', 'Category 4', 'Category 5') -Width 600 -Height 200 -Format png -AreaOrientation Horizontal -EnableLegend -LegendOrientation Horizontal -LegendAlignment UpperCenter -TitleFontBold -TitleFontSize 20
```
![SingleStackedBarChart](./Samples/SingleStackedBarChart.png)

### Radar Chart
```powershell
# Generate a Radar Chart with the title 'Test', values of 1 and 2, labels 'A' and 'B', and export the chart in PNG format. Enable the legend and set the width to 600 pixels, height to 400 pixels, title font size to 20, and label font size to 16.
New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8),@(3,5,4,2)) -LegendLabels @('A', 'B') -Format 'png' -EnableLegend -LegendOrientation Horizontal -LegendAlignment UpperCenter -Filename RadarChart -Width 600 -Height 400 -SpokeLabels @("Wins", "Poles", "Podiums", "Points") -TitleFontSize 20
```
![RadarChart](./Samples/RadarChart.png)

### Heat Map Chart
```powershell
# Generate a Heat Map Chart showing utilization across clusters and metrics.
New-HeatMapChart -Title 'Cluster Utilization' -Values @(
    @(78, 81, 74),
    @(66, 72, 80),
    @(88, 91, 85)
) -RowLabels @('Cluster A', 'Cluster B', 'Cluster C') -ColumnLabels @('CPU', 'Memory', 'Storage') -Format 'png' -OutputFolderPath $PWD
```

### <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/example-index.svg" alt="" width="20" height="20" align="top"> Example Index

All examples in the latest release of AsBuiltReport.Chart can be found in the table below.

| Name                                  | Description                                          |
| ------------------------------------- | ---------------------------------------------------- |
| [Example1](./Examples/Example01.ps1)  | Basic Pie Chart                                      |
| [Example2](./Examples/Example02.ps1)  | Pie Chart with Legend, Custom Colors and Border      |
| [Example3](./Examples/Example03.ps1)  | Basic Bar Chart                                      |
| [Example4](./Examples/Example04.ps1)  | Bar Chart with Advanced Options                      |
| [Example5](./Examples/Example05.ps1)  | Basic Stacked Bar Chart                              |
| [Example6](./Examples/Example06.ps1)  | Stacked Bar Chart with Advanced Options              |
| [Example7](./Examples/Example07.ps1)  | Basic Signal Chart (Line Chart)                      |
| [Example8](./Examples/Example08.ps1)  | Signal Chart with DateTime X-Axis (Time-Series Data) |
| [Example9](./Examples/Example09.ps1)  | Signal Chart with Multiple Lines                     |
| [Example10](./Examples/Example10.ps1) | Basic Single Stacked Bar Chart                       |
| [Example11](./Examples/Example11.ps1) | Single Stacked Bar Chart with Advanced Options       |
| [Example12](./Examples/Example12.ps1) | Basic Donut Chart                                    |
| [Example13](./Examples/Example13.ps1) | Donut Chart with Legend, Custom Colors and Border    |
| [Example14](./Examples/Example14.ps1) | Basic Radar Chart with Legend                        |
| [Example15](./Examples/Example15.ps1) | Radar Chart with Legend, Custom Colors and Border    |
| [Example16](./Examples/Example16.ps1) | Heat Map Chart for cluster utilization               |

## Chart Style

Charts use the AsBuiltReport color style by default. The style can be customized once and reused by subsequent chart commands:

```powershell
Set-ChartStyle `
    -Category @('#5B2A86', '#F2A65A', '#00857C') `
    -Capacity @{ Used = '#5B2A86'; Free = '#E3DCEC' } `
    -TitleColor '#012456' `
    -TextColor '#012456' `
    -AxisColor '#012456' `
    -FontName 'Arial'
```

Use `Get-ChartStyle` to inspect the active style and `Reset-ChartStyle` to restore the defaults. The built-in palettes are `AsBuiltReport`, `AsBuiltReportStatus`, `AsBuiltReportCapacity`, and `AsBuiltReportSequential`; pass them to `-ColorPalette` where applicable. Heat maps use the sequential style automatically, and signal charts use the line order that keeps pale colors at the end.

## Watermark Support

All chart types support an optional watermark that overlays semi-transparent text in the center of the chart. The watermark is **disabled by default** and is activated only when the `-EnableWatermark` switch is supplied.

### Watermark Parameters

| Parameter           | Type        | Default        | Description                                                            |
| ------------------- | ----------- | -------------- | ---------------------------------------------------------------------- |
| `EnableWatermark`   | Switch      | (off)          | Enables the watermark overlay.                                         |
| `WatermarkText`     | String      | `Confidential` | Text to display as the watermark.                                      |
| `WatermarkFontName` | String      | `Arial`        | Font family for the watermark text.                                    |
| `WatermarkFontSize` | Int         | `24`           | Font size (points) for the watermark text.                             |
| `WatermarkColor`    | BasicColors | `Gray`         | Color of the watermark text.                                           |
| `WatermarkOpacity`  | Double      | `0.3`          | Opacity (0.0–1.0) of the watermark. Lower values are more transparent. |

### Watermark Examples

```powershell
# Pie chart with default watermark (gray "Confidential" at 30% opacity)
New-PieChart -Title 'Sales' -Values @(10, 20, 30) -Labels @('A', 'B', 'C') -Format 'png' -EnableWatermark

# Bar chart with a custom watermark text, color, and opacity
New-BarChart -Title 'Revenue' -Values @(100, 200, 150) -Labels @('Q1', 'Q2', 'Q3') -Format 'png' `
    -EnableWatermark -WatermarkText 'CONFIDENTIAL' -WatermarkColor Red -WatermarkOpacity 0.2

# Stacked bar chart with a larger watermark font
New-StackedBarChart -Title 'Budget' -Values @(@(1,2),@(3,4)) -Labels @('A','B') -LegendCategories @('X','Y') -Format 'png' `
    -EnableWatermark -WatermarkFontSize 36 -WatermarkText 'DRAFT'

# Signal chart with a custom font and opacity
New-SignalChart -Title 'Throughput' -Values @(,[double[]]@(1,2,3,4,5)) -Format 'png' `
    -EnableWatermark -WatermarkFontName 'Arial' -WatermarkOpacity 0.5
```

## <img src="https://raw.githubusercontent.com/AsBuiltReport/.github/main/assets/section-icons/known-issues.svg" alt="" width="24" height="24" align="top"> Known Issues

 - No known issues at this time.
