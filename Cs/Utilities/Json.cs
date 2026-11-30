using System.Text.Encodings.Web;
using System.Text.Json;
using System.Text.Json.Serialization;

namespace LinCtrlDesktop.Cs.Utilities
{
    public static class Json
    {
        private static readonly JsonSerializerOptions _jso = new()
        {
            WriteIndented = true,
            Encoder = JavaScriptEncoder.UnsafeRelaxedJsonEscaping,
            PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
            PropertyNameCaseInsensitive = true,
            PreferredObjectCreationHandling = JsonObjectCreationHandling.Populate
        };

        public static string Serialize<T>(T value)
            => JsonSerializer.Serialize(value, _jso);

        public static T? Deserialize<T>(string json)
            => JsonSerializer.Deserialize<T>(json, _jso);
    }
}
