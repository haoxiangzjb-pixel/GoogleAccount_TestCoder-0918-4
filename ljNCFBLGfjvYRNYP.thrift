// Определение сервиса обработки заказов с использованием Apache Thrift

namespace java com.example.orders
namespace cpp orders
namespace py orderservice

// Статусы заказа
enum OrderStatus {
  NEW = 0,
  CONFIRMED = 1,
  PROCESSING = 2,
  SHIPPED = 3,
  DELIVERED = 4,
  RETURNED = 5,
  CANCELLED = 6
}

// Типы оплаты
enum PaymentType {
  CREDIT_CARD = 0,
  DEBIT_CARD = 1,
  PAYPAL = 2,
  BANK_TRANSFER = 3,
  CASH_ON_DELIVERY = 4
}

// Структура заказа
struct Order {
  1: i64 id,
  2: i64 userId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: string currency,
  6: OrderStatus status,
  7: PaymentType paymentType,
  8: string createdAt,
  9: optional string updatedAt,
  10: optional string deliveredAt,
  11: Address shippingAddress,
  12: Address billingAddress
}

// Структура элемента заказа
struct OrderItem {
  1: i64 productId,
  2: string name,
  3: string description,
  4: i32 quantity,
  5: double price,
  6: double subtotal
}

// Структура адреса
struct Address {
  1: string street,
  2: string city,
  3: string state,
  4: string zipCode,
  5: string country
}

// Исключение для ошибок заказа
exception OrderException {
  1: string code,
  2: string message,
  3: optional string details
}

// Результат операции
struct OperationResult {
  1: bool success,
  2: string message,
  3: optional string operationId
}

// Сервис обработки заказов
service OrderService {
  // Создание нового заказа
  Order createOrder(1: i64 userId, 2: list<OrderItem> items, 3: PaymentType paymentType, 4: Address shippingAddress, 5: Address billingAddress) throws (1: OrderException ex),
  
  // Получение заказа по ID
  Order getOrderById(1: i64 orderId) throws (1: OrderException ex),
  
  // Получение всех заказов пользователя
  list<Order> getOrdersByUserId(1: i64 userId) throws (1: OrderException ex),
  
  // Обновление статуса заказа
  OperationResult updateOrderStatus(1: i64 orderId, 2: OrderStatus newStatus) throws (1: OrderException ex),
  
  // Отмена заказа
  OperationResult cancelOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Удаление заказа
  OperationResult deleteOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Получение статистики заказов
  map<OrderStatus, i32> getOrderStats() throws (1: OrderException ex)
}