using System;
using System.Collections;
using System.Linq;
using System.Management.Automation;

namespace AsBuiltReportChart.PowerShell
{
    [Cmdlet(VerbsCommon.Set, "ChartStyle")]
    public sealed class SetChartStyleCommand : Cmdlet
    {
        [Parameter]
        public string[] Category { get; set; }

        [Parameter]
        public string[] Line { get; set; }

        [Parameter]
        public string[] Status { get; set; }

        [Parameter]
        public object Capacity { get; set; }

        [Parameter]
        public string[] Sequential { get; set; }

        [Parameter]
        public string TitleColor { get; set; }

        [Parameter]
        public string TextColor { get; set; }

        [Parameter]
        public string AxisColor { get; set; }

        [Parameter]
        public string FontName { get; set; }

        protected override void ProcessRecord()
        {
            ChartStyle.Set(
                Category,
                Line,
                Status,
                ToPalette(Capacity, nameof(Capacity)),
                Sequential,
                TitleColor,
                TextColor,
                AxisColor,
                FontName);
        }

        private static string[] ToPalette(object value, string name)
        {
            if (value == null)
                return null;

            if (value is IDictionary dictionary)
            {
                if (dictionary.Contains("Used") && dictionary.Contains("Free"))
                {
                    return new[]
                    {
                        dictionary["Used"]?.ToString(),
                        dictionary["Free"]?.ToString()
                    };
                }
                return dictionary.Values.Cast<object>().Select(item => item?.ToString()).ToArray();
            }

            if (value is string[] strings)
                return strings;

            if (value is IEnumerable enumerable)
                return enumerable.Cast<object>().Select(item => item?.ToString()).ToArray();

            throw new ArgumentException($"{name} must be an array or a hashtable of colors.", name);
        }
    }

    [Cmdlet(VerbsCommon.Get, "ChartStyle")]
    public sealed class GetChartStyleCommand : Cmdlet
    {
        protected override void ProcessRecord()
        {
            WriteObject(new PSObject(new
            {
                Category = (string[])ChartStyle.Category.Clone(),
                Line = (string[])ChartStyle.Line.Clone(),
                Status = (string[])ChartStyle.Status.Clone(),
                Capacity = (string[])ChartStyle.Capacity.Clone(),
                Sequential = (string[])ChartStyle.Sequential.Clone(),
                TitleColor = ChartStyle.TitleColor,
                TextColor = ChartStyle.TextColor,
                AxisColor = ChartStyle.AxisColor,
                FontName = ChartStyle.FontName
            }));
        }
    }

    [Cmdlet(VerbsCommon.Reset, "ChartStyle")]
    public sealed class ResetChartStyleCommand : Cmdlet
    {
        protected override void ProcessRecord()
        {
            ChartStyle.Reset();
        }
    }
}
