import Foundation

let n = Int(readLine()!)!
let people = readLine()!.split(separator: " ").map { Int($0)! }

var count = 0

for i in 0..<n {
    if people[i] <= 4 {
        count += 1
    }
}

print(count)