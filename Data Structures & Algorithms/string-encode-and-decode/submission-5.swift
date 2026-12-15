class Solution {

    func encode(_ strs: [String]) -> String {
        var encodedString: String = ""
        for str in strs {
            let encodedStr = String(str.count) + "#" + str
            encodedString += encodedStr
        }

        return encodedString
    }

    func decode(_ str: String) -> [String] {
        let charArray = Array(str)
        var decodedString: [String] = []
        var i = 0
        
        while i < charArray.count {
            var j = i
            while charArray[j] != "#" {
                j += 1
            }
            let length = Int(String(charArray[i..<j]))!
            let subStr = String(charArray[(j + 1)..<(j + 1 + length)])
            decodedString.append(subStr)
            i = j + 1 + length

        }

        return decodedString
    }
}
