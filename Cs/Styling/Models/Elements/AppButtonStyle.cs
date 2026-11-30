using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using LinCtrlDesktop.Cs.Styling.Models.Types;
using Qt.Quick;

using System.ComponentModel;

namespace LinCtrlDesktop.Cs.Styling.Models.Elements
{
    [QmlElement]
    public partial class AppButtonStyle : ViewModelBase
    {
        [ObservableProperty]
        private SemanticStyle<ComponentStyleStates> _normal = new();

        [ObservableProperty]
        private SemanticStyle<ComponentStyleStates> _outline = new();
        public AppButtonStyle()
        {
            _normal.PropertyChanged += NormalPropertyChanged;
            _outline.PropertyChanged += OutlinePropertyChanged;
        }

        private void NormalPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Normal));

        partial void OnNormalChanging(SemanticStyle<ComponentStyleStates>? oldValue, SemanticStyle<ComponentStyleStates> newValue)
            => oldValue!.PropertyChanged -= NormalPropertyChanged;

        partial void OnNormalChanged(SemanticStyle<ComponentStyleStates> value)
            => value.PropertyChanged += NormalPropertyChanged;

        private void OutlinePropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Outline));

        partial void OnOutlineChanging(SemanticStyle<ComponentStyleStates>? oldValue, SemanticStyle<ComponentStyleStates> newValue)
            => oldValue!.PropertyChanged -= OutlinePropertyChanged;

        partial void OnOutlineChanged(SemanticStyle<ComponentStyleStates> value)
            => value.PropertyChanged += OutlinePropertyChanged;

    }
}
