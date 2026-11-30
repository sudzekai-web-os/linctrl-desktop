using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Styling.Models.Types;

using System.ComponentModel;

namespace LinCtrlDesktop.Cs.Styling.Models.Elements
{
    public abstract partial class SemanticTextStyle : SemanticStyle<FontStyle>
    {
        [ObservableProperty]
        private FontStyle _heading = new();

        [ObservableProperty]
        private FontStyle _subHeading = new();

        [ObservableProperty]
        private FontStyle _caption = new();
        protected SemanticTextStyle()
        {
            _heading.PropertyChanged += HeadingPropertyChanged;
            _subHeading.PropertyChanged += SubHeadingPropertyChanged;
            _caption.PropertyChanged += CaptionPropertyChanged;
        }

        private void HeadingPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Heading));

        partial void OnHeadingChanging(FontStyle? oldValue, FontStyle newValue)
            => oldValue!.PropertyChanged -= HeadingPropertyChanged;

        partial void OnHeadingChanged(FontStyle value)
            => value.PropertyChanged += HeadingPropertyChanged;

        private void SubHeadingPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(SubHeading));

        partial void OnSubHeadingChanging(FontStyle? oldValue, FontStyle newValue)
            => oldValue!.PropertyChanged -= SubHeadingPropertyChanged;

        partial void OnSubHeadingChanged(FontStyle value)
            => value.PropertyChanged += SubHeadingPropertyChanged;

        private void CaptionPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Caption));

        partial void OnCaptionChanging(FontStyle? oldValue, FontStyle newValue)
            => oldValue!.PropertyChanged -= CaptionPropertyChanged;

        partial void OnCaptionChanged(FontStyle value)
            => value.PropertyChanged += CaptionPropertyChanged;

    }
}
