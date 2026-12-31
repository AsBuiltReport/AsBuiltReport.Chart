
# Requires -Version 5.0

BeforeAll {
    # Import the module
    $ModulePath = Join-Path -Path $PSScriptRoot -ChildPath '..\AsBuiltReport.Chart\AsBuiltReport.Chart.psd1'
    Import-Module $ModulePath -Force
}

Describe 'AsBuiltReport.Chart Exported Functions' {
    It 'Should export New-PieChart' {
        Get-Command -Module AsBuiltReport.Chart -Name New-PieChart | Should -Not -BeNullOrEmpty
    }
    It 'Should export New-BarChart' {
        Get-Command -Module AsBuiltReport.Chart -Name New-BarChart | Should -Not -BeNullOrEmpty
    }
    It 'Should export New-StackedBarChart' {
        Get-Command -Module AsBuiltReport.Chart -Name New-StackedBarChart | Should -Not -BeNullOrEmpty
    }
    It 'Should export New-SignalChart' {
        Get-Command -Module AsBuiltReport.Chart -Name New-SignalChart | Should -Not -BeNullOrEmpty
    }
    It 'Should export New-SingleStackedBarChart' {
        Get-Command -Module AsBuiltReport.Chart -Name New-SingleStackedBarChart | Should -Not -BeNullOrEmpty
    }
    It 'Should export New-DonutChart' {
        Get-Command -Module AsBuiltReport.Chart -Name New-DonutChart | Should -Not -BeNullOrEmpty
    }
    It 'Should export New-RadarChart' {
        Get-Command -Module AsBuiltReport.Chart -Name New-RadarChart | Should -Not -BeNullOrEmpty
    }
    It 'Should export New-HeatMapChart' {
        Get-Command -Module AsBuiltReport.Chart -Name New-HeatMapChart | Should -Not -BeNullOrEmpty
    }
    It 'Should export chart style commands' {
        Get-Command -Module AsBuiltReport.Chart -Name Set-ChartStyle, Get-ChartStyle, Reset-ChartStyle | Should -HaveCount 3
    }

    Context 'Chart style' {
        BeforeEach {
            Reset-ChartStyle
        }

        It 'Should expose the AsBuiltReport default palettes' {
            $style = Get-ChartStyle
            $style.Category | Should -Be @('#012456', '#FFD02B', '#1F5FD0', '#1B9388', '#DA6C1E', '#9DB7E8', '#7F366A', '#4D5A12')
            $style.Status | Should -Be @('#3FA66B', '#FFD02B', '#B3261E', '#1F5FD0', '#A9B6CC')
            $style.Capacity | Should -Be @('#1F5FD0', '#C5D2E6')
            $style.Sequential | Should -Be @('#E9EFF8', '#C5D2E6', '#9DB7E8', '#5F8AE0', '#1F5FD0', '#123F93', '#012456')
        }

        It 'Should apply partial custom style changes' {
            Set-ChartStyle -Category @('#5B2A86', '#F2A65A') -Capacity @{ Used = '#5B2A86'; Free = '#E3DCEC' } -TitleColor '#123456' -FontName 'Calibri'
            $style = Get-ChartStyle
            $style.Category | Should -Be @('#5B2A86', '#F2A65A')
            $style.TitleColor | Should -Be '#123456'
            $style.FontName | Should -Be 'Calibri'
            $style.Status | Should -Be @('#3FA66B', '#FFD02B', '#B3261E', '#1F5FD0', '#A9B6CC')
        }

        It 'Should reject invalid style colors' {
            { Set-ChartStyle -Category @('not-a-color') } | Should -Throw
        }
    }

    Context 'New-PieChart' {
        It 'Should run without error with sample input' {
            { New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should return a file path as output' {
            $result = New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive
            $result | Should -BeOfType 'System.IO.FileSystemInfo'
            Test-Path $result | Should -BeTrue
        }
        It 'Should throw error for missing mandatory parameters' {
            { New-PieChart } | Should -Throw
        }
        It 'Should throw error for mismatched Values and Labels' {
            { New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A') -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw -ExpectedMessage  "Values and labels must contain the same number of items."
        }
        It 'Should throw when OutputFolderPath does not exist' {
            $missingPath = Join-Path -Path $TestDrive -ChildPath 'missing-folder'
            { New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $missingPath } | Should -Throw
        }
    }

    Context 'New-DonutChart' {
        It 'Should run without error with sample input' {
            { New-DonutChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should return a file path as output' {
            $result = New-DonutChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive
            $result | Should -BeOfType 'System.IO.FileSystemInfo'
            Test-Path $result | Should -BeTrue
        }
        It 'Should throw error for missing mandatory parameters' {
            { New-DonutChart } | Should -Throw
        }
        It 'Should throw error for mismatched Values and Labels' {
            { New-DonutChart -Title 'Test' -Values @(1, 2) -Labels @('A') -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw -ExpectedMessage  "Values and labels must contain the same number of items."
        }
    }

    Context 'New-BarChart' {
        It 'Should run without error with sample input' {
            { New-BarChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should return a file path as output' {
            $result = New-BarChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive
            $result | Should -BeOfType 'System.IO.FileSystemInfo'
            Test-Path $result | Should -BeTrue
        }
        It 'Should throw error for missing mandatory parameters' {
            { New-BarChart } | Should -Throw
        }
        It 'Should throw error for mismatched Values and Labels' {
            { New-BarChart -Title 'Test' -Values @(1, 2) -Labels @('A') -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw -ExpectedMessage  "Values and labels must contain the same number of items."
        }
    }

    Context 'New-StackedBarChart' {
        It 'Should run without error with sample input' {
            { New-StackedBarChart -Title 'Test' -Values @(@(1, 2), @(3, 4)) -Labels @('A', 'B') -LegendCategories @('X', 'Y') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should return a file path as output' {
            $result = New-StackedBarChart -Title 'Test' -Values @(@(1, 2), @(3, 4)) -Labels @('A', 'B') -LegendCategories @('X', 'Y') -Format 'png' -OutputFolderPath $TestDrive
            $result | Should -BeOfType 'System.IO.FileSystemInfo'
            Test-Path $result | Should -BeTrue
        }
        It 'Should throw error for missing mandatory parameters' {
            { New-StackedBarChart } | Should -Throw
        }
        It 'Should throw error for mismatched Values and Labels' {
            { New-StackedBarChart -Title 'Test' -Values @(@(1, 2), @(3, 4)) -Labels @('A') -LegendCategories @('X', 'Y') -OutputFolderPath $TestDrive -Format 'png' } | Should -Throw -ExpectedMessage "Error: Value sets and Label length must be equal."
        }
        It 'Should throw error for mismatched Values and LegendCategories' {
            { New-StackedBarChart -Title 'Test' -Values @(@(1, 2), @(3, 4)) -Labels @('A', 'B') -LegendCategories @('X') -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw -ExpectedMessage "Error: Each set of values must have the same length as category names."
        }
        It 'Should run without error with a single element (single-bar chart)' {
            { New-StackedBarChart -Title 'Test' -Values @(, [double[]]@(1, 2)) -Labels @('A') -LegendCategories @('X', 'Y') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should return a file path as output for a single element' {
            $result = New-StackedBarChart -Title 'Test' -Values @(, [double[]]@(1, 2)) -Labels @('A') -LegendCategories @('X', 'Y') -Format 'png' -OutputFolderPath $TestDrive
            $result | Should -BeOfType 'System.IO.FileSystemInfo'
            Test-Path $result | Should -BeTrue
        }
    }

    Context 'New-SingleStackedBarChart' {
        It 'Should run without error with sample input' {
            { New-SingleStackedBarChart -Title 'Test' -Values @(40, 50, 10) -Label 'Total' -LegendCategories @('A', 'B', 'C') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should return a file path as output' {
            $result = New-SingleStackedBarChart -Title 'Test' -Values @(40, 50, 10) -Label 'Total' -LegendCategories @('A', 'B', 'C') -Format 'png' -OutputFolderPath $TestDrive
            $result | Should -BeOfType 'System.IO.FileSystemInfo'
            Test-Path $result | Should -BeTrue
        }
        It 'Should throw error for missing mandatory parameters' {
            { New-SingleStackedBarChart } | Should -Throw
        }
        It 'Should throw error for mismatched Values and LegendCategories' {
            { New-SingleStackedBarChart -Title 'Test' -Values @(40, 50) -Label 'Total' -LegendCategories @('A') -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw -ExpectedMessage "Error: Values and category names length must be equal."
        }
        It 'Should run without error with legend enabled' {
            { New-SingleStackedBarChart -Title 'Test' -Values @(40, 50, 10) -Label 'Total' -LegendCategories @('A', 'B', 'C') -Format 'png' -OutputFolderPath $TestDrive -EnableLegend -LegendOrientation Horizontal -LegendAlignment LowerCenter } | Should -Not -Throw
        }
        It 'Should run without error with watermark enabled' {
            { New-SingleStackedBarChart -Title 'Test' -Values @(40, 50, 10) -Label 'Total' -LegendCategories @('A', 'B', 'C') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark } | Should -Not -Throw
        }
        It 'Should run without error with horizontal orientation' {
            { New-SingleStackedBarChart -Title 'Test' -Values @(40, 50, 10) -Label 'Total' -LegendCategories @('A', 'B', 'C') -Format 'png' -OutputFolderPath $TestDrive -AreaOrientation Horizontal } | Should -Not -Throw
        }
        It 'Should run without error with custom color palette' {
            { New-SingleStackedBarChart -Title 'Test' -Values @(40, 50, 10) -Label 'Total' -LegendCategories @('A', 'B', 'C') -Format 'png' -OutputFolderPath $TestDrive -EnableCustomColorPalette -CustomColorPalette @('#4472C4', '#ED7D31', '#A5A5A5') } | Should -Not -Throw
        }
        It 'Should run without error with no suffix (generic numeric data)' {
            { New-SingleStackedBarChart -Title 'Test' -Values @(1.5, 2.3, 0.8) -Label 'Total' -LegendCategories @('A', 'B', 'C') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should run without error with a custom ValueSuffix' {
            { New-SingleStackedBarChart -Title 'Test' -Values @(512, 1024, 256) -Label 'Disk' -LegendCategories @('OS', 'Data', 'Swap') -Format 'png' -OutputFolderPath $TestDrive -ValueSuffix ' GB' } | Should -Not -Throw
        }
        It 'Should run without error with percent suffix' {
            { New-SingleStackedBarChart -Title 'Test' -Values @(40, 50, 10) -Label 'Total' -LegendCategories @('A', 'B', 'C') -Format 'png' -OutputFolderPath $TestDrive -ValueSuffix '%' } | Should -Not -Throw
        }
    }

    Context 'New-SignalChart' {
        It 'Should run without error with a single signal line' {
            { New-SignalChart -Title 'Test' -Values @(, [double[]]@(1, 2, 3, 4)) -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should return a file path as output' {
            $result = New-SignalChart -Title 'Test' -Values @(, [double[]]@(1, 2, 3, 4)) -Format 'png' -OutputFolderPath $TestDrive
            $result | Should -BeOfType 'System.IO.FileSystemInfo'
            Test-Path $result | Should -BeTrue
        }
        It 'Should run without error with multiple signal lines' {
            { New-SignalChart -Title 'Test' -Values @(@(1, 2, 3), @(4, 5, 6)) -Labels @('Line1', 'Line2') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should run without error with DateTime ticks' {
            $xOffset = (Get-Date '2024-01-01').ToOADate()
            { New-SignalChart -Title 'Test' -Values @(, [double[]]@(1, 2, 3)) -XOffset $xOffset -Period 1.0 -DateTimeTicksBottom -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should run without error in scatter mode with explicit X values' {
            $xValues = @(, [double[]]@(1.0, 2.0, 3.0, 4.0))
            { New-SignalChart -Title 'Test' -Values @(, [double[]]@(1, 2, 3, 4)) -ScatterXValues $xValues -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should return a file path as output in scatter mode' {
            $xValues = @(, [double[]]@(1.0, 2.0, 3.0, 4.0))
            $result = New-SignalChart -Title 'Test' -Values @(, [double[]]@(1, 2, 3, 4)) -ScatterXValues $xValues -Format 'png' -OutputFolderPath $TestDrive
            $result | Should -BeOfType 'System.IO.FileSystemInfo'
            Test-Path $result | Should -BeTrue
        }
        It 'Should run without error in scatter mode with DateTime X values' {
            $startDate = (Get-Date '2024-01-01').ToOADate()
            {
                $xArr = [double[]]@($startDate, ($startDate + 1.0), ($startDate + 2.0))
                New-SignalChart -Title 'Test' -Values @(, [double[]]@(1, 2, 3)) -ScatterXValues @(, $xArr) -DateTimeTicksBottom -Format 'png' -OutputFolderPath $TestDrive
            } | Should -Not -Throw
        }
        It 'Should run without error in scatter mode with multiple lines' {
            $xValues = @(@(1.0, 2.0, 3.0), @(1.0, 2.0, 3.0))
            { New-SignalChart -Title 'Test' -Values @(@(1, 2, 3), @(4, 5, 6)) -ScatterXValues $xValues -Labels @('Line1', 'Line2') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should throw error when ScatterXValues count does not match Values count' {
            $xValues = @(, [double[]]@(1.0, 2.0, 3.0))
            { New-SignalChart -Title 'Test' -Values @(@(1, 2, 3), @(4, 5, 6)) -ScatterXValues $xValues -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw -ExpectedMessage "Error: XValues and Values must have the same number of arrays."
        }
        It 'Should throw error when XValues elements count does not match Values elements count' {
            $xValues = @(, [double[]]@(1.0, 2.0))
            { New-SignalChart -Title 'Test' -Values @(, [double[]]@(1, 2, 3)) -ScatterXValues $xValues -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw -ExpectedMessage "Error: XValues and Values at index 0 must have the same number of elements."
        }
        It 'Should throw error for missing mandatory parameters' {
            { New-SignalChart } | Should -Throw
        }
        It 'Should throw error when Values is null or empty' {
            { New-SignalChart -Title 'Test' -Values $null -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw
        }
        Context 'ONTAP-NAS day data (Scatter + DateTimeTicksBottom)' {
            BeforeAll {
                # Simulate ONTAP-NAS day data: 24 hourly data points for multiple NFS metrics
                $baseDate = (Get-Date '2024-01-01').ToOADate()
                $script:OntapXArr = [double[]](0..23 | ForEach-Object { $baseDate + ($_ / 24.0) })
                $script:OntapNfsRead = [double[]]@(10.2, 12.5, 8.7, 6.3, 5.1, 7.4, 11.8, 15.6, 18.2, 20.1, 22.4, 19.8, 17.3, 16.5, 18.9, 21.2, 23.6, 20.8, 17.4, 14.2, 12.1, 10.5, 9.3, 8.8)
                $script:OntapNfsWrite = [double[]]@(5.1, 6.2, 4.3, 3.1, 2.5, 3.7, 5.9, 7.8, 9.1, 10.0, 11.2, 9.9, 8.6, 8.2, 9.4, 10.6, 11.8, 10.4, 8.7, 7.1, 6.0, 5.2, 4.6, 4.4)
            }
            It 'Should run without error with ONTAP-NAS day data in scatter mode with DateTimeTicksBottom' {
                {
                    New-SignalChart `
                        -Title 'ONTAP-NAS NFS Throughput (Day)' `
                        -Values @($script:OntapNfsRead, $script:OntapNfsWrite) `
                        -ScatterXValues @($script:OntapXArr, $script:OntapXArr) `
                        -Labels @('NFS Read', 'NFS Write') `
                        -LabelXAxis 'Time' `
                        -LabelYAxis 'Throughput (MB/s)' `
                        -DateTimeTicksBottom `
                        -EnableLegend `
                        -Format 'png' `
                        -OutputFolderPath $TestDrive
                } | Should -Not -Throw
            }
            It 'Should return a file path for ONTAP-NAS day data chart' {
                $result = New-SignalChart `
                    -Title 'ONTAP-NAS NFS Throughput (Day)' `
                    -Values @($script:OntapNfsRead, $script:OntapNfsWrite) `
                    -ScatterXValues @($script:OntapXArr, $script:OntapXArr) `
                    -Labels @('NFS Read', 'NFS Write') `
                    -LabelXAxis 'Time' `
                    -LabelYAxis 'Throughput (MB/s)' `
                    -DateTimeTicksBottom `
                    -EnableLegend `
                    -Format 'png' `
                    -OutputFolderPath $TestDrive

                $result | Should -BeOfType 'System.IO.FileSystemInfo'
                Test-Path $result | Should -BeTrue
            }
        }
    }

    Context 'New-HeatMapChart' {
        It 'Should run without error with sample input' {
            { New-HeatMapChart -Title 'Test' -Values @(@(1, 2), @(3, 4)) -RowLabels @('R1', 'R2') -ColumnLabels @('C1', 'C2') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should return a file path as output' {
            $result = New-HeatMapChart -Title 'Test' -Values @(@(1, 2), @(3, 4)) -RowLabels @('R1', 'R2') -ColumnLabels @('C1', 'C2') -Format 'png' -OutputFolderPath $TestDrive
            $result | Should -BeOfType 'System.IO.FileSystemInfo'
            Test-Path $result | Should -BeTrue
        }
        It 'Should run without error when the color scale legend is enabled' {
            { New-HeatMapChart -Title 'Test' -Values @(@(1, 2), @(3, 4)) -RowLabels @('R1', 'R2') -ColumnLabels @('C1', 'C2') -Format 'png' -OutputFolderPath $TestDrive -EnableLegend } | Should -Not -Throw
        }
        It 'Should throw error for mismatched row counts' {
            { New-HeatMapChart -Title 'Test' -Values @(@(1, 2), @(3, 4, 5)) -RowLabels @('R1', 'R2') -ColumnLabels @('C1', 'C2') -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw -ExpectedMessage "Error: All rows in Values must have the same length."
        }
    }

    Context 'New-RadarChart' {
        It 'Should run without error with sample input' {
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should return a file path as output' {
            $result = New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive
            $result | Should -BeOfType 'System.IO.FileSystemInfo'
            Test-Path $result | Should -BeTrue
        }
        It 'Should throw error for missing mandatory parameters' {
            { New-RadarChart } | Should -Throw
        }
        It 'Should throw error for missing Title' {
            { New-RadarChart -Values @(@(1, 2, 5, 8)) -LegendLabels @('A') -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw
        }
        It 'Should throw error for missing Values' {
            { New-RadarChart -Title 'Test' -LegendLabels @('A') -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw
        }
        It 'Should throw error for missing LegendLabels' {
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8)) -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw
        }
        It 'Should throw error for mismatched Values and LegendLabels' {
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A') -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw -ExpectedMessage "Values and labels must contain the same number of items."
        }
        It 'Should throw error for mismatched Values elements and SpokeLabels' {
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive } | Should -Throw -ExpectedMessage "Every radar series must contain the same number of values*"
        }
        It 'Should run without error with legend enabled' {
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive -EnableLegend } | Should -Not -Throw
        }
        It 'Should run without error with legend positioned horizontally' {
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive -EnableLegend -LegendOrientation Horizontal -LegendAlignment UpperCenter } | Should -Not -Throw
        }
        It 'Should run without error with chart border enabled' {
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive -EnableChartBorder } | Should -Not -Throw
        }
        It 'Should run without error with custom color palette' {
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive -EnableCustomColorPalette -CustomColorPalette @('#4472C4', '#ED7D31') } | Should -Not -Throw
        }
        It 'Should run without error with bold title' {
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive -TitleFontBold } | Should -Not -Throw
        }
        It 'Should run without error with custom title font size' {
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive -TitleFontSize 20 } | Should -Not -Throw
        }
        It 'Should run without error with custom label font size' {
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive -LabelFontSize 12 } | Should -Not -Throw
        }
        It 'Should run without error with custom filename' {
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Filename 'MyRadarChart' -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'Should run without error without SpokeLabels' {
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
    }

    Context 'Watermark support' {
        Context 'New-PieChart with watermark' {
            It 'Should run without error with watermark enabled using defaults' {
                { New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark } | Should -Not -Throw
            }
            It 'Should return a file when watermark is enabled' {
                $result = New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark
                $result | Should -BeOfType 'System.IO.FileSystemInfo'
                Test-Path $result | Should -BeTrue
            }
            It 'Should run without error with custom watermark text and color' {
                { New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark -WatermarkText 'Confidential' -WatermarkColor Red } | Should -Not -Throw
            }
            It 'Should run without error with custom watermark font and size' {
                { New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark -WatermarkFontSize 36 -WatermarkFontName 'Arial' } | Should -Not -Throw
            }
            It 'Should run without error with custom watermark opacity' {
                { New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark -WatermarkOpacity 0.5 } | Should -Not -Throw
            }
            It 'Should run without error without watermark (disabled by default)' {
                { New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
            }
        }

        Context 'New-BarChart with watermark' {
            It 'Should run without error with watermark enabled using defaults' {
                { New-BarChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark } | Should -Not -Throw
            }
            It 'Should return a file when watermark is enabled' {
                $result = New-BarChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark
                $result | Should -BeOfType 'System.IO.FileSystemInfo'
                Test-Path $result | Should -BeTrue
            }
            It 'Should run without error with custom watermark color and opacity' {
                { New-BarChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark -WatermarkColor Blue -WatermarkOpacity 0.2 } | Should -Not -Throw
            }
            It 'Should run without error without watermark (disabled by default)' {
                { New-BarChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
            }
        }

        Context 'New-StackedBarChart with watermark' {
            It 'Should run without error with watermark enabled using defaults' {
                { New-StackedBarChart -Title 'Test' -Values @(@(1, 2), @(3, 4)) -Labels @('A', 'B') -LegendCategories @('X', 'Y') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark } | Should -Not -Throw
            }
            It 'Should return a file when watermark is enabled' {
                $result = New-StackedBarChart -Title 'Test' -Values @(@(1, 2), @(3, 4)) -Labels @('A', 'B') -LegendCategories @('X', 'Y') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark
                $result | Should -BeOfType 'System.IO.FileSystemInfo'
                Test-Path $result | Should -BeTrue
            }
            It 'Should run without error with custom watermark font and size' {
                { New-StackedBarChart -Title 'Test' -Values @(@(1, 2), @(3, 4)) -Labels @('A', 'B') -LegendCategories @('X', 'Y') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark -WatermarkFontSize 18 -WatermarkText 'Draft' } | Should -Not -Throw
            }
            It 'Should run without error without watermark (disabled by default)' {
                { New-StackedBarChart -Title 'Test' -Values @(@(1, 2), @(3, 4)) -Labels @('A', 'B') -LegendCategories @('X', 'Y') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
            }
        }

        Context 'New-SignalChart with watermark' {
            It 'Should run without error with watermark enabled using defaults' {
                { New-SignalChart -Title 'Test' -Values @(, [double[]]@(1, 2, 3, 4)) -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark } | Should -Not -Throw
            }
            It 'Should return a file when watermark is enabled' {
                $result = New-SignalChart -Title 'Test' -Values @(, [double[]]@(1, 2, 3, 4)) -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark
                $result | Should -BeOfType 'System.IO.FileSystemInfo'
                Test-Path $result | Should -BeTrue
            }
            It 'Should run without error with custom watermark color and opacity' {
                { New-SignalChart -Title 'Test' -Values @(, [double[]]@(1, 2, 3, 4)) -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark -WatermarkColor Green -WatermarkOpacity 0.4 } | Should -Not -Throw
            }
            It 'Should run without error without watermark (disabled by default)' {
                { New-SignalChart -Title 'Test' -Values @(, [double[]]@(1, 2, 3, 4)) -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
            }
        }

        Context 'New-RadarChart with watermark' {
            It 'Should run without error with watermark enabled using defaults' {
                { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark } | Should -Not -Throw
            }
            It 'Should return a file when watermark is enabled' {
                $result = New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark
                $result | Should -BeOfType 'System.IO.FileSystemInfo'
                Test-Path $result | Should -BeTrue
            }
            It 'Should run without error with custom watermark text, color, and opacity' {
                { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark -WatermarkText 'DRAFT' -WatermarkColor Blue -WatermarkOpacity 0.25 } | Should -Not -Throw
            }
            It 'Should run without error without watermark (disabled by default)' {
                { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
            }
        }
    }

    Context 'Output format file extensions' {
        It 'New-PieChart with Format jpg should produce a .jpg file' {
            $result = New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'jpg' -OutputFolderPath $TestDrive
            $result.Extension | Should -Be '.jpg'
            Test-Path $result | Should -BeTrue
        }
        It 'New-PieChart with Format jpeg should produce a .jpeg file' {
            $result = New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'jpeg' -OutputFolderPath $TestDrive
            $result.Extension | Should -Be '.jpeg'
            Test-Path $result | Should -BeTrue
        }
        It 'New-BarChart with Format jpg should produce a .jpg file' {
            $result = New-BarChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'jpg' -OutputFolderPath $TestDrive
            $result.Extension | Should -Be '.jpg'
            Test-Path $result | Should -BeTrue
        }
        It 'New-BarChart with Format jpeg should produce a .jpeg file' {
            $result = New-BarChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'jpeg' -OutputFolderPath $TestDrive
            $result.Extension | Should -Be '.jpeg'
            Test-Path $result | Should -BeTrue
        }
        It 'New-RadarChart with Format jpg should produce a .jpg file' {
            $result = New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'jpg' -OutputFolderPath $TestDrive
            $result.Extension | Should -Be '.jpg'
            Test-Path $result | Should -BeTrue
        }
        It 'New-RadarChart with Format jpeg should produce a .jpeg file' {
            $result = New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'jpeg' -OutputFolderPath $TestDrive
            $result.Extension | Should -Be '.jpeg'
            Test-Path $result | Should -BeTrue
        }
    }

    Context 'State isolation between cmdlet calls' {
        It 'EnableLegend should not persist from one New-PieChart call to the next' {
            # First call with legend enabled
            New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive -EnableLegend | Out-Null
            # Second call without legend - should not throw and should succeed
            { New-PieChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'EnableChartBorder should not persist from one New-BarChart call to the next' {
            New-BarChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive -EnableChartBorder | Out-Null
            { New-BarChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'EnableLegend should not persist from New-StackedBarChart to New-BarChart' {
            New-StackedBarChart -Title 'Test' -Values @(@(1, 2), @(3, 4)) -Labels @('A', 'B') -LegendCategories @('X', 'Y') -Format 'png' -OutputFolderPath $TestDrive -EnableLegend | Out-Null
            { New-BarChart -Title 'Test' -Values @(1, 2) -Labels @('A', 'B') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'EnableWatermark should not persist from one New-SignalChart call to the next' {
            New-SignalChart -Title 'Test' -Values @(, [double[]]@(1, 2, 3)) -Format 'png' -OutputFolderPath $TestDrive -EnableWatermark | Out-Null
            { New-SignalChart -Title 'Test' -Values @(, [double[]]@(1, 2, 3)) -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
        It 'EnableLegend should not persist from one New-RadarChart call to the next' {
            New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive -EnableLegend | Out-Null
            { New-RadarChart -Title 'Test' -Values @(@(1, 2, 5, 8), @(3, 5, 4, 2)) -LegendLabels @('A', 'B') -SpokeLabels @('Wins', 'Poles', 'Podiums', 'Points') -Format 'png' -OutputFolderPath $TestDrive } | Should -Not -Throw
        }
    }
}
