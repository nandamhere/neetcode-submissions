class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        if s.count != t.count {
            return false
        }

        var sDict: [Character: Int] = [:]
        var tDict: [Character: Int] = [:]

        let sArray = Array(s)
        let tArray = Array(t)

        for i in 0..<s.count {
            sDict[sArray[i], default: 0] += 1
            tDict[tArray[i], default: 0] += 1
        }

        return sDict == tDict
    }
}
