// Order Processing Service Definition
namespace java com.example.order
namespace cpp order
namespace py order

// Product structure
struct Product {
  1: i32 id,
  2: string name,
  3: double price,
  4: i32 quantity
}

// Address structure
struct Address {
  1: string street,
  2: string city,
  3: string state,
  4: string zipCode,
  5: string country
}

// Order item structure
struct OrderItem {
  1: i32 productId,
  2: string productName,
  3: i32 quantity,
  4: double unitPrice,
  5: double totalPrice
}

// Order structure
struct Order {
  1: i64 orderId,
  2: i64 userId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: string status,
  6: i64 createdAt,
  7: i64 updatedAt,
  8: Address shippingAddress,
  9: Address billingAddress
}

// Order request structure
struct CreateOrderRequest {
  1: i64 userId,
  2: list<OrderItem> items,
  3: Address shippingAddress,
  4: Address billingAddress
}

// Order response structure
struct CreateOrderResponse {
  1: bool success,
  2: string message,
  3: Order order
}

// Exception for order processing
exception OrderException {
  1: string message,
  2: i32 errorCode
}

// Main Order Processing Service
service OrderService {
  // Create a new order
  CreateOrderResponse createOrder(1: CreateOrderRequest request) throws (1: OrderException ex),
  
  // Get order details by ID
  Order getOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Update order status
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderException ex),
  
  // Cancel an order
  bool cancelOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // List orders for a user
  list<Order> getUserOrders(1: i64 userId) throws (1: OrderException ex),
  
  // Process payment for an order
  bool processPayment(1: i64 orderId) throws (1: OrderException ex)
}