import Foundation
let n = Int(readLine()!)!
let prices = readLine()!.split(separator: " ").map { Int($0)! }

var sum = 0

for i in 0..<n {
    sum += prices[i]
}

print(sum)