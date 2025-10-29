using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class WeatherForecastController : ControllerBase
    {
        private static readonly string[] Summaries = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        private readonly ILogger<WeatherForecastController> _logger;

        public WeatherForecastController(ILogger<WeatherForecastController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IEnumerable<WeatherForecast> Get()
        {
            return Enumerable.Range(1, 5).Select(index => new WeatherForecast
            {
                Date = DateTime.Now.AddDays(index),
                TemperatureC = Random.Shared.Next(-20, 55),
                Summary = Summaries[Random.Shared.Next(Summaries.Length)]
            })
            .ToArray();
        }

        [HttpGet("{id}")]
        public WeatherForecast Get(int id)
        {
            var forecasts = Get();
            if (id >= 0 && id < forecasts.Count())
            {
                return forecasts.ElementAt(id);
            }
            return new WeatherForecast
            {
                Date = DateTime.Now,
                TemperatureC = 0,
                Summary = "Index out of range"
            };
        }

        [HttpPost]
        public IActionResult Post([FromBody] WeatherForecast value)
        {
            _logger.LogInformation($"Received POST request with weather data: {value?.Summary}");
            return Ok(new { message = "Weather forecast received successfully", receivedValue = value });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] WeatherForecast value)
        {
            _logger.LogInformation($"Received PUT request for ID: {id} with weather data: {value?.Summary}");
            return Ok(new { message = $"Updated weather forecast {id} with value: {value?.Summary}" });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"Received DELETE request for ID: {id}");
            return Ok(new { message = $"Deleted weather forecast with ID: {id}" });
        }

        public class WeatherForecast
        {
            public DateTime Date { get; set; }
            public int TemperatureC { get; set; }
            public int TemperatureF => 32 + (int)(TemperatureC / 0.5556);
            public string? Summary { get; set; }
        }
    }
}