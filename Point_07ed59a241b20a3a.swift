import Foundation

struct Point {
    var x: Double
    var y: Double
    
    init(x: Double = 0.0, y: Double = 0.0) {
        self.x = x
        self.y = y
    }
    
    func description() -> String {
        return "Point(x: \(x), y: \(y))"
    }
}

// Example usage
let point = Point(x: 10.5, y: 7.2)
print(point.description())