using System;

namespace AsBuiltReportChart
{
    internal static class ChartStyle
    {
        internal static readonly string[] DefaultCategory =
        {
            "#012456", "#FFD02B", "#1F5FD0", "#1B9388",
            "#DA6C1E", "#9DB7E8", "#7F366A", "#4D5A12"
        };

        internal static readonly string[] DefaultLine =
        {
            "#012456", "#1F5FD0", "#1B9388", "#DA6C1E",
            "#7F366A", "#4D5A12", "#FFD02B", "#9DB7E8"
        };

        internal static readonly string[] DefaultStatus =
        {
            "#3FA66B", "#FFD02B", "#B3261E", "#1F5FD0", "#A9B6CC"
        };

        internal static readonly string[] DefaultCapacity =
        {
            "#1F5FD0", "#C5D2E6"
        };

        internal static readonly string[] DefaultSequential =
        {
            "#E9EFF8", "#C5D2E6", "#9DB7E8", "#5F8AE0",
            "#1F5FD0", "#123F93", "#012456"
        };

        internal static string[] Category { get; private set; } = (string[])DefaultCategory.Clone();
        internal static string[] Line { get; private set; } = (string[])DefaultLine.Clone();
        internal static string[] Status { get; private set; } = (string[])DefaultStatus.Clone();
        internal static string[] Capacity { get; private set; } = (string[])DefaultCapacity.Clone();
        internal static string[] Sequential { get; private set; } = (string[])DefaultSequential.Clone();

        internal static string TitleColor { get; private set; } = "#012456";
        internal static string TextColor { get; private set; } = "#012456";
        internal static string AxisColor { get; private set; } = "#012456";
        internal static string FontName { get; private set; } = "Arial";

        internal static void Set(
            string[] category = null,
            string[] line = null,
            string[] status = null,
            string[] capacity = null,
            string[] sequential = null,
            string titleColor = null,
            string textColor = null,
            string axisColor = null,
            string fontName = null)
        {
            Category = ValidatePalette(category, nameof(category), Category);
            Line = ValidatePalette(line, nameof(line), Line);
            Status = ValidatePalette(status, nameof(status), Status);
            Capacity = ValidatePalette(capacity, nameof(capacity), Capacity);
            Sequential = ValidatePalette(sequential, nameof(sequential), Sequential);
            TitleColor = ValidateColor(titleColor, nameof(titleColor), TitleColor);
            TextColor = ValidateColor(textColor, nameof(textColor), TextColor);
            AxisColor = ValidateColor(axisColor, nameof(axisColor), AxisColor);

            if (fontName != null)
            {
                if (string.IsNullOrWhiteSpace(fontName))
                    throw new ArgumentException("FontName cannot be empty.", nameof(fontName));
                FontName = fontName;
            }
        }

        internal static void Reset()
        {
            Category = (string[])DefaultCategory.Clone();
            Line = (string[])DefaultLine.Clone();
            Status = (string[])DefaultStatus.Clone();
            Capacity = (string[])DefaultCapacity.Clone();
            Sequential = (string[])DefaultSequential.Clone();
            TitleColor = "#012456";
            TextColor = "#012456";
            AxisColor = "#012456";
            FontName = "Arial";
        }

        internal static string[] GetPalette(Enums.ColorPalettes palette)
        {
            switch (palette)
            {
                case Enums.ColorPalettes.AsBuiltReport:
                    return Category;
                case Enums.ColorPalettes.AsBuiltReportStatus:
                    return Status;
                case Enums.ColorPalettes.AsBuiltReportCapacity:
                    return Capacity;
                case Enums.ColorPalettes.AsBuiltReportSequential:
                    return Sequential;
                default:
                    return null;
            }
        }

        private static string[] ValidatePalette(string[] value, string name, string[] current)
        {
            if (value == null)
                return current;
            if (value.Length == 0)
                throw new ArgumentException($"{name} cannot be empty.", name);

            string[] clone = (string[])value.Clone();
            foreach (string color in clone)
                ValidateColor(color, name, null);
            return clone;
        }

        private static string ValidateColor(string value, string name, string current)
        {
            if (value == null)
                return current;
            if (!Chart.IsValidHexColor(value))
                throw new ArgumentException($"'{value}' is not a valid hex color code.", name);
            return value;
        }
    }
}
