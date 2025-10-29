using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController_067721e3e3580fb9 : ControllerBase
    {
        private readonly ILogger<RandomController_067721e3e3580fb9> _logger;

        public RandomController_067721e3e3580fb9(ILogger<RandomController_067721e3e3580fb9> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            _logger.LogInformation("Random controller accessed");
            return Ok(new { 
                message = "Hello from the randomly named controller!", 
                timestamp = DateTime.UtcNow,
                randomId = "067721e3e3580fb9"
            });
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            _logger.LogInformation($"Random controller accessed with ID: {id}");
            return Ok(new { 
                message = $"Hello from the randomly named controller with ID {id}!", 
                id = id,
                randomId = "067721e3e3580fb9"
            });
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            _logger.LogInformation($"Received POST data in random controller: {data}");
            return Ok(new { 
                message = "Data received successfully in random controller", 
                receivedData = data,
                randomId = "067721e3e3580fb9"
            });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            _logger.LogInformation($"Received PUT request in random controller for ID: {id}");
            return Ok(new { 
                message = $"Data updated for ID {id} in random controller", 
                id = id,
                receivedData = data,
                randomId = "067721e3e3580fb9"
            });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"Received DELETE request in random controller for ID: {id}");
            return Ok(new { 
                message = $"Item with ID {id} deleted from random controller", 
                id = id,
                randomId = "067721e3e3580fb9"
            });
        }
    }
}