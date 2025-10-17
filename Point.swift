struct Point {
    var x: Double
    var y: Double
    
    // Initialize with default values
    init(x: Double = 0.0, y: Double = 0.0) {
        self.x = x
        self.y = y
    }
    
    // Calculate distance from origin
    func distanceFromOrigin() -> Double {
        return sqrt(x * x + y * y)
    }
    
    // Move the point by dx and dy
    mutating func moveBy(dx: Double, dy: Double) {
        x += dx
        y += dy
    }
}