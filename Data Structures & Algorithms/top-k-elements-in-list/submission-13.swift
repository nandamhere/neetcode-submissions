class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {

        var freqDict = [Int: Int]()

        for num in nums {
            freqDict[num, default: 0] += 1
        }

        //[1:1, 2:2, 3:3]

        var freqArray = [[Int]](repeating: [], count: nums.count + 1)

       

        for (num, count) in freqDict {
            freqArray[count].append(num)
        }

        //[[], [1], [2], [3]]

        var res = [Int]()

        for elements in freqArray.reversed() {
            if !elements.isEmpty {
                for element in elements {
                    res.append(element)
                    if res.count == k {
                        return res
                    }
                }
            }

        }

        return res

        
    }
}
