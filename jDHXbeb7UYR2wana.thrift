// Thrift IDL файл для сервиса обработки заказов

namespace java com.example.orderservice
namespace py order_service

// Структура для представления заказа
struct Order {
  1: i64 id,
  2: i64 userId,
  3: list<OrderItem> items,
  4: double totalPrice,
  5: string status,
  6: string createdAt,
  7: string updatedAt
}

// Структура для элемента заказа
struct OrderItem {
  1: i64 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Перечисление статусов заказа
enum OrderStatus {
  PENDING = 0,
  CONFIRMED = 1,
  PROCESSING = 2,
  SHIPPED = 3,
  DELIVERED = 4,
  CANCELLED = 5
}

// Исключение для ошибок сервиса
exception OrderServiceException {
  1: string errorCode,
  2: string message
}

// Основной сервис для обработки заказов
service OrderService {
  // Создать новый заказ
  Order createOrder(1: i64 userId, 2: list<OrderItem> items) throws (1: OrderServiceException ex),
  
  // Получить заказ по ID
  Order getOrderById(1: i64 orderId) throws (1: OrderServiceException ex),
  
  // Получить все заказы пользователя
  list<Order> getOrdersByUserId(1: i64 userId) throws (1: OrderServiceException ex),
  
  // Обновить статус заказа
  void updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderServiceException ex),
  
  // Отменить заказ
  void cancelOrder(1: i64 orderId) throws (1: OrderServiceException ex),
  
  // Удалить заказ
  void deleteOrder(1: i64 orderId) throws (1: OrderServiceException ex)
}