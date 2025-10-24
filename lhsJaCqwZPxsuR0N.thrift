// Определение структуры заказа
struct Order {
  1: i64 id,
  2: string customerName,
  3: list<string> items,
  4: double totalAmount,
  5: string status,
  6: string createdAt
}

// Определение исключения для ошибок
exception OrderException {
  1: string message
}

// Определение сервиса для обработки заказов
service OrderService {
  // Создание нового заказа
  Order createOrder(1: string customerName, 2: list<string> items, 3: double totalAmount) throws (1: OrderException ex),
  
  // Получение заказа по ID
  Order getOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Обновление статуса заказа
  void updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderException ex),
  
  // Получение списка всех заказов
  list<Order> getAllOrders() throws (1: OrderException ex),
  
  // Удаление заказа
  void deleteOrder(1: i64 orderId) throws (1: OrderException ex)
}