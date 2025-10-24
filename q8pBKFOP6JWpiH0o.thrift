// Определение сервиса обработки заказов с использованием Apache Thrift

namespace java com.example.orderhandling
namespace cpp orderhandling
namespace py order_handling

// Структура информации о клиенте
struct Customer {
  1: i64 customerId,
  2: string firstName,
  3: string lastName,
  4: string email,
  5: string phone,
  6: string address,
  7: string city,
  8: string state,
  9: string zipCode,
  10: string country
}

// Структура информации о товаре
struct Item {
  1: i64 itemId,
  2: string name,
  3: string description,
  4: double price,
  5: i32 quantityAvailable,
  6: string category,
  7: string brand,
  8: list<string> tags
}

// Структура элемента заказа
struct OrderLine {
  1: i64 lineId,
  2: i64 itemId,
  3: string itemName,
  4: i32 quantity,
  5: double unitPrice,
  6: double lineTotal,
  7: optional string specialInstructions
}

// Структура скидки
struct Discount {
  1: string code,
  2: string description,
  3: double amount,
  4: string type, // PERCENTAGE or FIXED
  5: optional i64 minimumOrderAmount
}

// Структура доставки
struct DeliveryInfo {
  1: string carrier,
  2: string trackingNumber,
  3: string deliveryDate,
  4: string deliveryAddress,
  5: double shippingCost,
  6: string deliveryStatus
}

// Структура заказа
struct Order {
  1: i64 orderId,
  2: i64 customerId,
  3: list<OrderLine> orderLines,
  4: double subtotal,
  5: double taxRate,
  6: double taxAmount,
  7: double shippingCost,
  8: optional Discount discount,
  9: double total,
  10: string currency,
  11: string status,
  12: string orderDate,
  13: optional string paymentDate,
  14: optional string deliveryDate,
  15: optional DeliveryInfo deliveryInfo,
  16: string paymentMethod,
  17: optional string notes
}

// Статусы заказа
enum OrderStatus {
  CREATED = 0,
  PENDING = 1,
  CONFIRMED = 2,
  PROCESSING = 3,
  READY_TO_SHIP = 4,
  SHIPPED = 5,
  OUT_FOR_DELIVERY = 6,
  DELIVERED = 7,
  COMPLETED = 8,
  CANCELLED = 9,
  RETURNED = 10,
  FAILED = 11
}

// Типы оплаты
enum PaymentType {
  CREDIT_CARD = 0,
  DEBIT_CARD = 1,
  PAYPAL = 2,
  BANK_TRANSFER = 3,
  CASH_ON_DELIVERY = 4,
  DIGITAL_WALLET = 5
}

// Исключение для ошибок сервиса
exception OrderHandlingException {
  1: string errorCode,
  2: string message,
  3: optional string details
}

// Результат выполнения операции
struct ActionResult {
  1: bool success,
  2: string message,
  3: optional Order order,
  4: optional list<string> warnings
}

// Основной сервис обработки заказов
service OrderHandlingService {
  // Создать новый заказ
  ActionResult createOrder(1: i64 customerId, 2: list<OrderLine> orderLines, 3: optional Discount discount, 4: string paymentMethod, 5: optional string notes) throws (1: OrderHandlingException ex),
  
  // Получить заказ по ID
  Order getOrder(1: i64 orderId) throws (1: OrderHandlingException ex),
  
  // Получить все заказы клиента
  list<Order> getOrdersByCustomer(1: i64 customerId) throws (1: OrderHandlingException ex),
  
  // Обновить статус заказа
  ActionResult updateOrderStatus(1: i64 orderId, 2: OrderStatus newStatus) throws (1: OrderHandlingException ex),
  
  // Добавить элемент к заказу
  ActionResult addOrderLine(1: i64 orderId, 2: OrderLine orderLine) throws (1: OrderHandlingException ex),
  
  // Удалить элемент из заказа
  ActionResult removeOrderLine(1: i64 orderId, 2: i64 lineId) throws (1: OrderHandlingException ex),
  
  // Применить скидку к заказу
  ActionResult applyDiscountToOrder(1: i64 orderId, 2: Discount discount) throws (1: OrderHandlingException ex),
  
  // Отменить заказ
  ActionResult cancelOrder(1: i64 orderId) throws (1: OrderHandlingException ex),
  
  // Получить информацию о клиенте
  Customer getCustomerInfo(1: i64 customerId) throws (1: OrderHandlingException ex),
  
  // Получить информацию о товаре
  Item getItemInfo(1: i64 itemId) throws (1: OrderHandlingException ex),
  
  // Получить все доступные скидки
  list<Discount> getAvailableDiscounts() throws (1: OrderHandlingException ex),
  
  // Рассчитать стоимость доставки
  double calculateShippingCost(1: i64 orderId, 2: string deliveryAddress) throws (1: OrderHandlingException ex)
}