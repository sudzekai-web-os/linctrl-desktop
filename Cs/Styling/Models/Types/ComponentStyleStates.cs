using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using Qt.Quick;

using System.ComponentModel;

namespace LinCtrlDesktop.Cs.Styling.Models.Types
{
    [QmlElement]
    public partial class ComponentStyleStates : ViewModelBase
    {
        [ObservableProperty]
        private ComponentStyle _basic = new();

        [ObservableProperty]
        private ComponentStyle _hover = new();

        [ObservableProperty]
        private ComponentStyle _active = new();

        [ObservableProperty]
        private ComponentStyle _disabled = new();
        public ComponentStyleStates()
        {
            _basic.PropertyChanged += BasicPropertyChanged;
            _hover.PropertyChanged += HoverPropertyChanged;
            _active.PropertyChanged += ActivePropertyChanged;
            _disabled.PropertyChanged += DisabledPropertyChanged;
        }

        private void BasicPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Basic));

        partial void OnBasicChanging(ComponentStyle? oldValue, ComponentStyle newValue)
            => oldValue!.PropertyChanged -= BasicPropertyChanged;

        partial void OnBasicChanged(ComponentStyle value)
            => value.PropertyChanged += BasicPropertyChanged;

        private void HoverPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Hover));

        partial void OnHoverChanging(ComponentStyle? oldValue, ComponentStyle newValue)
            => oldValue!.PropertyChanged -= HoverPropertyChanged;

        partial void OnHoverChanged(ComponentStyle value)
            => value.PropertyChanged += HoverPropertyChanged;

        private void ActivePropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Active));

        partial void OnActiveChanging(ComponentStyle? oldValue, ComponentStyle newValue)
            => oldValue!.PropertyChanged -= ActivePropertyChanged;

        partial void OnActiveChanged(ComponentStyle value)
            => value.PropertyChanged += ActivePropertyChanged;

        private void DisabledPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Disabled));

        partial void OnDisabledChanging(ComponentStyle? oldValue, ComponentStyle newValue)
            => oldValue!.PropertyChanged -= DisabledPropertyChanged;

        partial void OnDisabledChanged(ComponentStyle value)
            => value.PropertyChanged += DisabledPropertyChanged;

    }
}
