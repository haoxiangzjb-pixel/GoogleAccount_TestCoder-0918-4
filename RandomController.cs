using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Name = "Random Item", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}", 
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Create([FromBody] object data)
        {
            if (data == null)
                return BadRequest("Data cannot be null");

            var result = new { 
                Success = true, 
                Message = "Item created successfully", 
                Id = new Random().Next(1, 1000) 
            };
            return CreatedAtAction(nameof(GetById), new { id = result.Id }, result);
        }

        [HttpPut("{id}")]
        public IActionResult Update(int id, [FromBody] object data)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            if (data == null)
                return BadRequest("Data cannot be null");

            var result = new { 
                Success = true, 
                Message = $"Item {id} updated successfully", 
                Id = id 
            };
            return Ok(result);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("Invalid ID");

            var result = new { 
                Success = true, 
                Message = $"Item {id} deleted successfully", 
                Id = id 
            };
            return Ok(result);
        }
    }
}