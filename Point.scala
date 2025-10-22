// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  import java.io.PrintWriter
  import scala.io.Source
  import java.util.UUID

  // 创建一个坐标点实例
  val point = Point(3.5, 4.2)
  println(s"创建的坐标点: $point")

  // 生成随机文件名
  val fileName = s"point_${UUID.randomUUID().toString.substring(0, 8)}.txt"
  val filePath = s"/workspace/$fileName"

  // 将坐标点信息保存到文件中
  val writer = new PrintWriter(filePath)
  writer.write(point.toString)
  writer.close()

  println(s"坐标点已保存到文件: $filePath")

  // 验证文件内容
  val content = Source.fromFile(filePath).getLines().mkString
  println(s"从文件中读取的内容: $content")
}