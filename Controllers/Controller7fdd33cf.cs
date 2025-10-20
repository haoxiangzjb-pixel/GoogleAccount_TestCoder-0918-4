using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleDataController : ControllerBase
    {
        // GET: api/<SampleDataController>
        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            return new string[] { "value1", "value2" };
        }

        // GET api/<SampleDataController>/5
        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            return "value";
        }

        // POST api/<SampleDataController>
        [HttpPost]
        public void Post([FromBody] string value)
        {
            // Implementation here
        }

        // PUT api/<SampleDataController>/5
        [HttpPut("{id}")]
        public void Put(int id, [FromBody] string value)
        {
            // Implementation here
        }

        // DELETE api/<SampleDataController>/5
        [HttpDelete("{id}")]
        public void Delete(int id)
        {
            // Implementation here
        }
    }
}