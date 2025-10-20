/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /**
   * 待支付
   */
  PENDING_PAYMENT = 'PENDING_PAYMENT',
  
  /**
   * 已支付
   */
  PAID = 'PAID',
  
  /**
   * 已发货
   */
  SHIPPED = 'SHIPPED',
  
  /**
   * 已完成
   */
  COMPLETED = 'COMPLETED',
  
  /**
   * 已取消
   */
  CANCELLED = 'CANCELLED',
  
  /**
   * 退款中
   */
  REFUND_IN_PROGRESS = 'REFUND_IN_PROGRESS',
  
  /**
   * 已退款
   */
  REFUNDED = 'REFUNDED'
}

// 示例用法
console.log('订单状态枚举示例:');
console.log('待支付:', OrderStatus.PENDING_PAYMENT);
console.log('已支付:', OrderStatus.PAID);
console.log('已发货:', OrderStatus.SHIPPED);
console.log('已完成:', OrderStatus.COMPLETED);
console.log('已取消:', OrderStatus.CANCELLED);
console.log('退款中:', OrderStatus.REFUND_IN_PROGRESS);
console.log('已退款:', OrderStatus.REFUNDED);