using CommunityToolkit.Mvvm.ComponentModel;
using LinCtrlDesktop.Cs.Models;
using Qt.Quick;
using System.Net.Http.Headers;
using System.Text;

namespace LinCtrlDesktop.Cs.Services
{
    [QmlElement(Singleton = true)]
    public partial class WebClientService : ViewModelBase
    {
        private static readonly HttpClient _client = new();
        [ObservableProperty]
        private string _response = string.Empty;
        [ObservableProperty]
        private int _status;
        [ObservableProperty]
        private bool _unauthorized;
        [ObservableProperty]
        private int _responseRevision;

        public void Get(string path) => Request("GET", path, string.Empty);
        public void Post(string path, string body) => Request("POST", path, body);
        public void Put(string path, string body) => Request("PUT", path, body);
        public void Patch(string path, string body) => Request("PATCH", path, body);
        public void Delete(string path) => Request("DELETE", path, string.Empty);

        public async void Request(string method, string path, string body)
        {
            Unauthorized = false;
            var server = ServersService.Instance.CurrentServer;

            if (server is null)
                return;

            var address = server.Address;
            var baseAddress = address.StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
                address.StartsWith("https://", StringComparison.OrdinalIgnoreCase)
                ? address : $"http://{address}";

            try
            {
                using var request = new HttpRequestMessage(
                    new HttpMethod(method),
                    new Uri(new Uri(baseAddress.TrimEnd('/') + "/"), path.TrimStart('/')));

                request.Headers.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));

                if (server.Jwt.Length > 0)
                    request.Headers.Authorization = new AuthenticationHeaderValue("Bearer", server.Jwt);

                if (method is not "GET" and not "DELETE")
                    request.Content = new StringContent(body, Encoding.UTF8, "application/json");

                using var response = await _client.SendAsync(request);
                var content = await response.Content.ReadAsStringAsync();

                if (!ReferenceEquals(server, ServersService.Instance.CurrentServer))
                    return;

                Status = (int)response.StatusCode;
                Unauthorized = Status == 401;
                Response = content;
                ResponseRevision++;
            }
            catch (Exception ex) when (ex is HttpRequestException or UriFormatException or TaskCanceledException)
            {
                Status = 0;
                Response = $"{{\"error\":{{\"message\":{System.Text.Json.JsonSerializer.Serialize(ex.Message)}}}}}";
                ResponseRevision++;
            }
        }
    }
}
