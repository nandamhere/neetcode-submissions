class Solution {
    func isValidSudoku(_ board: [[Character]]) -> Bool {

        // Check Row Validity
        for row in board {
           if !isValid(charArray: row) {
            return false
           }
        }

        let columnBoard = prepColumnArrays(board)

        // Check Column Validity
        for column in columnBoard {
            if !isValid(charArray: column) {
            return false
           }
        }

        // Check subBox validity

        let subBoxBoard = prepsubBoxArray(board)

        for box in subBoxBoard {
            if !isValid(charArray: box) {
            return false
           }
        }

        return true

    }

    func isValid(charArray :[Character]) -> Bool {
        var charFreqDict = [Character: Int]()

        for char in charArray {
            charFreqDict[char, default: 0] += 1
        }

        charFreqDict["."] = nil

        let freqValues = Array(charFreqDict.values)

        return !freqValues.contains { $0 > 1 }

    }

    func prepColumnArrays(_ board: [[Character]]) -> [[Character]] {
        var columnBoard = [[Character]]()

        var columnArray = [Character]()

        for j in 0..<9 {
            for i in 0..<9 {
            columnArray.append(board[i][j])
            }
            columnBoard.append(columnArray)
            columnArray = []
        }

        return columnBoard

    }


    func prepsubBoxArray(_ board: [[Character]]) -> [[Character]] {

        var boxBoard = [[Character]]()

        var box1 = [Character]()
        var box2 = [Character]()
        var box3 = [Character]()

        for i in 0..<9 {
            var row = board[i]

            box1.append(contentsOf: row[0..<3])
            box2.append(contentsOf: row[3..<6])
            box3.append(contentsOf: row[6..<9])

            if (i+1) % 3 == 0 {
                boxBoard.append(box1)
                boxBoard.append(box2)
                boxBoard.append(box3)
                box1 = []
                box2 = []
                box3 = []
            }
        }

        return boxBoard
    }
    

}
