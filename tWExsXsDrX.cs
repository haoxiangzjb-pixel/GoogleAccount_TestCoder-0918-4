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
        public IEnumerable<string> Get()
        {
            return new string[] { "Sample", "Data" };
        }

        [HttpGet("{id}")]
        public string Get(int id)
        {
            return $"Item {id}";
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            if (data == null)
            {
                return BadRequest("Data cannot be null");
            }
            
            return CreatedAtAction(nameof(Get), new { id = 1 }, data);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (data == null)
            {
                return BadRequest("Data cannot be null");
            }
            
            _logger.LogInformation($"Updating item {id}");
            return Ok();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"Deleting item {id}");
            return Ok();
        }
    }
}