using Qt.Quick;
using System.Text.Json;

namespace LinCtrlDesktop;

public class Program
{
    internal static void Main(string[] args)
    {
        Qml.LoadFromRootModule("Main");
        Qml.WaitForExit();
    }
}
