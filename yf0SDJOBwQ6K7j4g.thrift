// Определение сервиса обработки заказов с использованием Apache Thrift

namespace java com.example.ecommerce.orderservice
namespace cpp ecommerce.orders
namespace py ecommerce.order_service

// Структура информации о товаре
struct Product {
  1: i64 productId,
  2: string name,
  3: string description,
  4: double price,
  5: i32 stockQuantity,
  6: string category,
  7: string brand
}

// Структура элемента заказа
struct OrderItem {
  1: i64 itemId,
  2: i64 productId,
  3: string productName,
  4: i32 quantity,
  5: double unitPrice,
  6: double totalPrice,
  7: optional string notes
}

// Структура адреса доставки
struct ShippingAddress {
  1: string fullName,
  2: string street,
  3: string city,
  4: string state,
  5: string zipCode,
  6: string country,
  7: string phone,
  8: optional string instructions
}

// Структура информации о доставке
struct ShippingInfo {
  1: string carrier,
  2: string trackingNumber,
  3: string estimatedDelivery,
  4: double shippingCost
}

// Структура заказа
struct Order {
  1: i64 orderId,
  2: i64 userId,
  3: string userEmail,
  4: list<OrderItem> items,
  5: double subtotal,
  6: double tax,
  7: double shippingCost,
  8: double discount,
  9: double total,
  10: string currency = "USD",
  11: string status,
  12: string orderDate,
  13: optional string shippedDate,
  14: optional string deliveredDate,
  15: ShippingAddress shippingAddress,
  16: optional ShippingInfo shippingInfo,
  17: string paymentMethod,
  18: optional string paymentReference
}

// Статусы заказа
enum OrderStatus {
  DRAFT = 0,
  PENDING_PAYMENT = 1,
  CONFIRMED = 2,
  PROCESSING = 3,
  SHIPPED = 4,
  DELIVERED = 5,
  COMPLETED = 6,
  CANCELLED = 7,
  REFUNDED = 8,
  RETURNED = 9
}

// Исключение для ошибок сервиса
exception OrderServiceException {
  1: string errorCode,
  2: string message,
  3: optional string details
}

// Результат операции
struct ServiceResult {
  1: bool success,
  2: string message,
  3: optional Order order
}

// Основной сервис обработки заказов
service OrderManagementService {
  // Создать новый заказ
  Order createOrder(1: i64 userId, 2: string userEmail, 3: list<OrderItem> items, 4: ShippingAddress shippingAddress, 5: string paymentMethod) throws (1: OrderServiceException ex),
  
  // Получить заказ по ID
  Order getOrderById(1: i64 orderId) throws (1: OrderServiceException ex),
  
  // Получить список заказов пользователя
  list<Order> getOrdersByUser(1: i64 userId) throws (1: OrderServiceException ex),
  
  // Обновить статус заказа
  ServiceResult updateOrderStatus(1: i64 orderId, 2: OrderStatus newStatus) throws (1: OrderServiceException ex),
  
  // Добавить скидку к заказу
  ServiceResult applyDiscount(1: i64 orderId, 2: double discountAmount) throws (1: OrderServiceException ex),
  
  // Отменить заказ
  ServiceResult cancelOrder(1: i64 orderId) throws (1: OrderServiceException ex),
  
  // Получить информацию о товаре
  Product getProductInfo(1: i64 productId) throws (1: OrderServiceException ex),
  
  // Проверить доступность товара
  bool isProductAvailable(1: i64 productId, 2: i32 quantity) throws (1: OrderServiceException ex),
  
  // Получить статистику заказов
  map<string, i64> getOrderStatistics() throws (1: OrderServiceException ex)
}