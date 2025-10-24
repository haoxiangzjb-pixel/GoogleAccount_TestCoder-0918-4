// Определение сервиса обработки заказов с использованием Apache Thrift

namespace java com.example.ordersystem
namespace cpp ordersystem
namespace py order_system

// Структура информации о пользователе
struct User {
  1: i64 userId,
  2: string username,
  3: string email,
  4: string firstName,
  5: string lastName,
  6: string phoneNumber,
  7: string address,
  8: string city,
  9: string state,
  10: string zipCode,
  11: string country
}

// Структура информации о продукте
struct Product {
  1: i64 productId,
  2: string name,
  3: string description,
  4: double price,
  5: i32 availableQuantity,
  6: string category,
  7: string brand,
  8: list<string> tags,
  9: double rating
}

// Структура элемента заказа
struct OrderItem {
  1: i64 itemId,
  2: i64 productId,
  3: string productName,
  4: string productDescription,
  5: i32 quantity,
  6: double unitPrice,
  7: double totalPrice,
  8: optional string specialInstructions
}

// Структура доставки
struct ShippingDetails {
  1: string carrier,
  2: string trackingNumber,
  3: string estimatedDeliveryDate,
  4: string deliveryAddress,
  5: double shippingCost,
  6: string shippingMethod,
  7: optional string notes
}

// Структура оплаты
struct PaymentDetails {
  1: string paymentId,
  2: string paymentMethod,
  3: string status,
  4: double amount,
  5: string currency,
  6: string transactionDate,
  7: optional string referenceNumber
}

// Структура заказа
struct Order {
  1: i64 orderId,
  2: i64 userId,
  3: list<OrderItem> items,
  4: double subtotal,
  5: double tax,
  6: double shippingCost,
  7: double discount,
  8: double total,
  9: string currency,
  10: string status,
  11: string orderDate,
  12: optional string confirmedDate,
  13: optional string shippedDate,
  14: optional string deliveredDate,
  15: optional ShippingDetails shippingDetails,
  16: optional PaymentDetails paymentDetails,
  17: optional string notes
}

// Статусы заказа
enum OrderStatus {
  DRAFT = 0,
  PENDING = 1,
  CONFIRMED = 2,
  PROCESSING = 3,
  SHIPPED = 4,
  DELIVERED = 5,
  COMPLETED = 6,
  CANCELLED = 7,
  REFUNDED = 8,
  RETURNED = 9,
  FAILED = 10
}

// Типы скидок
enum DiscountType {
  PERCENTAGE = 0,
  FIXED_AMOUNT = 1,
  BUY_X_GET_Y = 2
}

// Структура скидки
struct Discount {
  1: string code,
  2: string description,
  3: DiscountType type,
  4: double value,
  5: optional i64 minimumOrderAmount,
  6: optional i64 expirationDate
}

// Исключение для ошибок сервиса
exception OrderSystemException {
  1: string errorCode,
  2: string message,
  3: optional string details
}

// Результат выполнения операции
struct OperationResult {
  1: bool success,
  2: string message,
  3: optional Order order,
  4: optional list<string> warnings
}

// Основной сервис обработки заказов
service OrderSystemService {
  // Создать новый заказ
  OperationResult createOrder(1: i64 userId, 2: list<OrderItem> items, 3: optional string discountCode, 4: optional string notes) throws (1: OrderSystemException ex),
  
  // Получить заказ по ID
  Order getOrder(1: i64 orderId) throws (1: OrderSystemException ex),
  
  // Получить все заказы пользователя
  list<Order> getUserOrders(1: i64 userId) throws (1: OrderSystemException ex),
  
  // Обновить статус заказа
  OperationResult updateOrderStatus(1: i64 orderId, 2: OrderStatus newStatus) throws (1: OrderSystemException ex),
  
  // Добавить элемент к заказу
  OperationResult addItemToOrder(1: i64 orderId, 2: OrderItem item) throws (1: OrderSystemException ex),
  
  // Удалить элемент из заказа
  OperationResult removeItemFromOrder(1: i64 orderId, 2: i64 itemId) throws (1: OrderSystemException ex),
  
  // Применить скидку к заказу
  OperationResult applyDiscount(1: i64 orderId, 2: string discountCode) throws (1: OrderSystemException ex),
  
  // Отменить заказ
  OperationResult cancelOrder(1: i64 orderId) throws (1: OrderSystemException ex),
  
  // Получить информацию о пользователе
  User getUserInfo(1: i64 userId) throws (1: OrderSystemException ex),
  
  // Получить информацию о продукте
  Product getProductInfo(1: i64 productId) throws (1: OrderSystemException ex),
  
  // Получить все доступные скидки
  list<Discount> getAvailableDiscounts() throws (1: OrderSystemException ex),
  
  // Рассчитать общую стоимость заказа
  double calculateOrderTotal(1: list<OrderItem> items, 2: optional string discountCode, 3: optional double shippingCost) throws (1: OrderSystemException ex)
}