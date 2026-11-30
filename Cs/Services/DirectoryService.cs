using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
﻿using Qt.Quick;

namespace LinCtrlDesktop.Cs.Services
{
    [QmlElement(Singleton = true)]
    public partial class DirectoryService : ViewModelBase
    {
        public void Initialize() { }

        [ObservableProperty]
        private string _applicationPath = AppContext.BaseDirectory;

        public bool Exists(string path)
            => Directory.Exists(path);

        public void Create(string path)
            => Directory.CreateDirectory(path);

        public void Delete(string path)
            => Directory.Delete(path, true);

        public string[] GetDirectories(string path)
            => Directory.GetDirectories(path);

        public string[] GetFiles(string path)
            => Directory.GetFiles(path);
    }
}