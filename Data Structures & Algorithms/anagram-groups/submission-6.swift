class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {

        var groupAnagram = [String: [String]]()

        var strsDict = [String : Int]()

        for str in strs {
            groupAnagram[String(str.sorted()), default: []].append(str)
        }
        
        return Array(groupAnagram.values)
    }
}
