class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var numDict = [Int: Int]()

        for (index, num) in nums.enumerated() {
            numDict[num] = index
        } 

        for i in 0..<nums.count {
            let diff = target - nums[i]

            if let j = numDict[diff], i != j  {
                return [i,j]
            }
        }

        return []
    }
}
