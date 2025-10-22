using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleDataController : ControllerBase
    {
        private readonly ILogger<SampleDataController> _logger;

        public SampleDataController(ILogger<SampleDataController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var sampleData = new[]
            {
                new { Id = 1, Name = "Sample Item 1", Value = 100 },
                new { Id = 2, Name = "Sample Item 2", Value = 200 },
                new { Id = 3, Name = "Sample Item 3", Value = 300 }
            };
            
            return Ok(sampleData);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var item = new { Id = id, Name = $"Sample Item {id}", Value = id * 100 };
            return Ok(item);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic data)
        {
            _logger.LogInformation("Received new data item");
            return CreatedAtAction(nameof(Get), new { id = 999 }, data);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic data)
        {
            _logger.LogInformation($"Updating data item with ID {id}");
            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"Deleting data item with ID {id}");
            return NoContent();
        }
    }
}