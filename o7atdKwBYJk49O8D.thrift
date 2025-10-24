// Файл определения сервиса заказов для Apache Thrift

namespace java com.example.ecommerce.order
namespace cpp ecommerce.order
namespace py ecommerce.order_service

// Структура данных для заказа
struct Order {
  1: i64 orderId,
  2: i64 customerId,
  3: list<OrderLine> orderLines,
  4: double amount,
  5: string currency = "USD",
  6: string status,
  7: string createdTime,
  8: string lastUpdatedTime,
  9: optional string shippingAddress,
  10: optional string billingAddress
}

// Структура для строки заказа
struct OrderLine {
  1: i64 productId,
  2: string productName,
  3: i32 quantity,
  4: double unitPrice,
  5: double totalPrice
}

// Структура для ответа об ошибке
struct OrderError {
  1: string code,
  2: string message,
  3: optional string details
}

// Определение сервиса заказов
service OrderService {
  // Создать новый заказ
  Order createOrder(1: i64 customerId, 2: list<OrderLine> orderLines, 3: string currency, 4: string shippingAddress, 5: string billingAddress) throws (1: OrderError error),
  
  // Получить информацию о заказе
  Order getOrder(1: i64 orderId) throws (1: OrderError error),
  
  // Обновить статус заказа
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderError error),
  
  // Получить список заказов клиента
  list<Order> getCustomerOrders(1: i64 customerId) throws (1: OrderError error),
  
  // Отменить заказ
  bool cancelOrder(1: i64 orderId) throws (1: OrderError error),
  
  // Подтвердить заказ
  bool confirmOrder(1: i64 orderId) throws (1: OrderError error)
}