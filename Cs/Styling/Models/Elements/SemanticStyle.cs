using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;

using System.ComponentModel;

namespace LinCtrlDesktop.Cs.Styling.Models.Elements
{
    public partial class SemanticStyle<T> : ViewModelBase
        where T : ViewModelBase, new()
    {
        [ObservableProperty]
        private T _basic = new();

        [ObservableProperty]
        private T _primary = new();

        [ObservableProperty]
        private T _secondary = new();

        [ObservableProperty]
        private T _muted = new();

        [ObservableProperty]
        private T _danger = new();

        [ObservableProperty]
        private T _success = new();

        [ObservableProperty]
        private T _information = new();

        [ObservableProperty]
        private T _warning = new();
        public SemanticStyle()
        {
            _basic.PropertyChanged += BasicPropertyChanged;
            _primary.PropertyChanged += PrimaryPropertyChanged;
            _secondary.PropertyChanged += SecondaryPropertyChanged;
            _muted.PropertyChanged += MutedPropertyChanged;
            _danger.PropertyChanged += DangerPropertyChanged;
            _success.PropertyChanged += SuccessPropertyChanged;
            _information.PropertyChanged += InformationPropertyChanged;
            _warning.PropertyChanged += WarningPropertyChanged;
        }

        private void BasicPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Basic));

        partial void OnBasicChanging(T? oldValue, T newValue)
            => oldValue!.PropertyChanged -= BasicPropertyChanged;

        partial void OnBasicChanged(T value)
            => value.PropertyChanged += BasicPropertyChanged;

        private void PrimaryPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Primary));

        partial void OnPrimaryChanging(T? oldValue, T newValue)
            => oldValue!.PropertyChanged -= PrimaryPropertyChanged;

        partial void OnPrimaryChanged(T value)
            => value.PropertyChanged += PrimaryPropertyChanged;

        private void SecondaryPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Secondary));

        partial void OnSecondaryChanging(T? oldValue, T newValue)
            => oldValue!.PropertyChanged -= SecondaryPropertyChanged;

        partial void OnSecondaryChanged(T value)
            => value.PropertyChanged += SecondaryPropertyChanged;

        private void MutedPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Muted));

        partial void OnMutedChanging(T? oldValue, T newValue)
            => oldValue!.PropertyChanged -= MutedPropertyChanged;

        partial void OnMutedChanged(T value)
            => value.PropertyChanged += MutedPropertyChanged;

        private void DangerPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Danger));

        partial void OnDangerChanging(T? oldValue, T newValue)
            => oldValue!.PropertyChanged -= DangerPropertyChanged;

        partial void OnDangerChanged(T value)
            => value.PropertyChanged += DangerPropertyChanged;

        private void SuccessPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Success));

        partial void OnSuccessChanging(T? oldValue, T newValue)
            => oldValue!.PropertyChanged -= SuccessPropertyChanged;

        partial void OnSuccessChanged(T value)
            => value.PropertyChanged += SuccessPropertyChanged;

        private void InformationPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Information));

        partial void OnInformationChanging(T? oldValue, T newValue)
            => oldValue!.PropertyChanged -= InformationPropertyChanged;

        partial void OnInformationChanged(T value)
            => value.PropertyChanged += InformationPropertyChanged;

        private void WarningPropertyChanged(object? sender, PropertyChangedEventArgs e)
            => OnPropertyChanged(nameof(Warning));

        partial void OnWarningChanging(T? oldValue, T newValue)
            => oldValue!.PropertyChanged -= WarningPropertyChanged;

        partial void OnWarningChanged(T value)
            => value.PropertyChanged += WarningPropertyChanged;

    }
}
