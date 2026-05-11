/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /** 待处理 */
  Pending = 'pending',
  /** 处理中 */
  Processing = 'processing',
  /** 已发货 */
  Shipped = 'shipped',
  /** 已送达 */
  Delivered = 'delivered',
  /** 已取消 */
  Cancelled = 'cancelled'
}
