// Thrift service definition with RPC methods
namespace py thrift_service
namespace java thrift_service
namespace cpp thrift_service

// Define a simple data structure
struct User {
  1: i32 id,
  2: string name,
  3: string email
}

struct Request {
  1: string action,
  2: map<string, string> params
}

struct Response {
  1: bool success,
  2: string message,
  3: string data
}

// Define the service with RPC methods
service ThriftService {
  // User management methods
  User getUser(1: i32 userId),
  bool createUser(1: User user),
  bool updateUser(1: User user),
  bool deleteUser(1: i32 userId),
  
  // General methods
  string ping(),
  Response processRequest(1: Request request),
  
  // Arithmetic operations
  i32 add(1: i32 num1, 2: i32 num2),
  i32 multiply(1: i32 num1, 2: i32 num2),
  
  // List all users
  list<User> listUsers()
}