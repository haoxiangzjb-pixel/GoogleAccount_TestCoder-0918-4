import Foundation

struct Point {
    let x: Double
    let y: Double
    
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    // Calculate distance to another point
    func distance(to other: Point) -> Double {
        return sqrt(pow(self.x - other.x, 2) + pow(self.y - other.y, 2))
    }
}

// Example usage
let origin = Point(x: 0.0, y: 0.0)
let point = Point(x: 3.0, y: 4.0)
print("Origin: (\(origin.x), \(origin.y))")
print("Point: (\(point.x), \(point.y))")
print("Distance: \(point.distance(to: origin))")