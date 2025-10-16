using Microsoft.AspNetCore.Mvc;

namespace Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomDataController : ControllerBase
    {
        private static readonly string[] Summaries = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        [HttpGet]
        public IEnumerable<string> Get()
        {
            return Summaries;
        }

        [HttpGet("{id}")]
        public string Get(int id)
        {
            if (id >= 0 && id < Summaries.Length)
            {
                return Summaries[id];
            }
            return "Not found";
        }

        [HttpPost]
        public IActionResult Post([FromBody] string value)
        {
            // In a real application, you would add the value to a data store
            return Ok($"Value '{value}' added successfully");
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            // In a real application, you would update the value in a data store
            return Ok($"Value at ID {id} updated to '{value}' successfully");
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // In a real application, you would remove the value from a data store
            return Ok($"Value at ID {id} deleted successfully");
        }
    }
}