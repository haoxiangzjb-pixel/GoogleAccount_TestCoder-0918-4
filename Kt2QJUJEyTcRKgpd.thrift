// Определение сервиса обработки заказов с использованием Apache Thrift

namespace java com.example.orderprocessing
namespace cpp orderprocessing
namespace py order_processing

// Структура информации о продукте
struct ProductInfo {
  1: i64 productId,
  2: string name,
  3: string description,
  4: double price,
  5: i32 availableQuantity,
  6: string category
}

// Структура элемента заказа
struct OrderItem {
  1: i64 productId,
  2: string productName,
  3: i32 quantity,
  4: double unitPrice,
  5: double totalPrice
}

// Структура заказа
struct Order {
  1: i64 orderId,
  2: i64 userId,
  3: list<OrderItem> items,
  4: double subtotal,
  5: double tax,
  6: double shippingCost,
  7: double total,
  8: string currency = "USD",
  9: string status,
  10: string createdAt,
  11: optional string updatedAt,
  12: optional string shippedAt,
  13: optional string deliveredAt,
  14: string paymentMethod,
  15: optional string trackingNumber
}

// Структура пользователя
struct User {
  1: i64 userId,
  2: string firstName,
  3: string lastName,
  4: string email,
  5: string phone
}

// Структура адреса
struct Address {
  1: string street,
  2: string city,
  3: string state,
  4: string zipCode,
  5: string country,
  6: optional string apartment
}

// Возможные статусы заказа
enum OrderStatus {
  PENDING = 0,
  CONFIRMED = 1,
  PROCESSING = 2,
  READY_FOR_SHIPMENT = 3,
  SHIPPED = 4,
  OUT_FOR_DELIVERY = 5,
  DELIVERED = 6,
  CANCELLED = 7,
  REFUNDED = 8
}

// Исключение для ошибок
exception OrderProcessingException {
  1: string errorCode,
  2: string message,
  3: optional string details
}

// Результат выполнения операции
struct OperationResult {
  1: bool success,
  2: string message,
  3: optional i64 orderId
}

// Основной сервис обработки заказов
service OrderProcessingService {
  // Создать новый заказ
  Order createOrder(1: i64 userId, 2: list<OrderItem> items, 3: string paymentMethod, 4: Address shippingAddress) throws (1: OrderProcessingException ex),
  
  // Получить информацию о заказе
  Order getOrder(1: i64 orderId) throws (1: OrderProcessingException ex),
  
  // Получить все заказы пользователя
  list<Order> getUserOrders(1: i64 userId) throws (1: OrderProcessingException ex),
  
  // Обновить статус заказа
  OperationResult updateOrderStatus(1: i64 orderId, 2: OrderStatus newStatus) throws (1: OrderProcessingException ex),
  
  // Добавить элемент к существующему заказу
  OperationResult addItemToOrder(1: i64 orderId, 2: OrderItem item) throws (1: OrderProcessingException ex),
  
  // Удалить элемент из заказа
  OperationResult removeItemFromOrder(1: i64 orderId, 2: i64 productId) throws (1: OrderProcessingException ex),
  
  // Отменить заказ
  OperationResult cancelOrder(1: i64 orderId) throws (1: OrderProcessingException ex),
  
  // Получить информацию о пользователе
  User getUserInfo(1: i64 userId) throws (1: OrderProcessingException ex),
  
  // Получить информацию о продукте
  ProductInfo getProductInfo(1: i64 productId) throws (1: OrderProcessingException ex)
}