// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 7.2)
  
  // 生成随机文件名
  import java.io.PrintWriter
  import java.util.UUID
  
  val fileName = s"point_${UUID.randomUUID().toString.substring(0, 8)}.txt"
  val filePath = s"/workspace/$fileName"
  
  // 将坐标点信息保存到文件
  val writer = new PrintWriter(filePath)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $filePath")
  println(s"坐标点信息: $point")
}