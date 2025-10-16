struct Point {
    var x: Double
    var y: Double
    
    // Optional: initializer
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    // Optional: default initializer
    init() {
        self.x = 0.0
        self.y = 0.0
    }
}

// Example usage:
// let point1 = Point(x: 3.0, y: 4.0)
// let origin = Point()