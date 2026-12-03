"""
day 3

The train comes to a stop in a large, misty forest. The Elves are here for petrichor, and they need the highest quality petrichor possible. The best petrichor comes from natural forests, but the Elves are having trouble remembering whether this part of the forest is natural or artificial.

The local afforestation protocols call for trees in artificial forests to be somewhat evenly spaced, causing them to sometimes appear in predictable arrangements. Even if the forest has been left unattended for a while, these predictable arrangements can sometimes still be detected.

That's where you come in. The Elves hand you a map of all of the trees in the area (your puzzle input).

The map is a grid where each position either contains a tree (#) or just ground (.). Your job is to count the number of times that four trees occur exactly at the four corners of a grid-aligned square.

For example, each of these small maps contains one square:

#...#
.....
.....
.....
#...#

.#..#
.....
.....
.#..#
.....

.....
.....
.##..
.##..
.....

#.###
.##.#
##.##
.#.#.
.##.#

These maps each contain two squares:

#..#
.##.
.##.
#..#

#...#
.....
..#.#
.....
#.#.#

#...#..
.......
..#...#
.......
#...#..
.......
..#...#

.##..
.##.#
.....
#.##.
..##.

This map contains 5 squares (four small and one large):

#.#.#
.....
#.#.#
.....
#.#.#

This map contains 30 squares:

#####
#####
#####
#####
#####

Analyze your map of all the trees in the area. How many squares does the map contain?

first define a square: for any i with # where there is another # in the nth position ahead, the nth below, and the nth of the diagonal in [i:n, 1:n]

perhaps it is important to identify first the smallest possible # over ther rows and columns, so that any inner square is picked before the outer ones. if we don't process inner squares first, we risk ignoring them when moving further on to the next #

"""

# parser to convert from vector of strings to Matrix{Char}
function parser(vecofstrs)
    mat = Matrix{Char}(undef, length(vecofstrs[1]), length(vecofstrs[1]))
    for i in 1:length(vecofstrs)
        for j in 1:length(vecofstrs[i])
            mat[i, j] = vecofstrs[i][j]
        end
    end
    return mat
end

# test whether a given position and n steps from there is a square
function issquare(row, col, n, matrix)
    if (matrix[row, col+n] == '#') & (matrix[row+n, col] == '#') & (matrix[row+n, col+n] == '#')
        return true
    else
        return false
    end
end

# API for counting all squares
function countsquares(matrix)
    nrow, ncol = size(matrix)
    #println("Matrix of size $nrow and $ncol")
    numsquares = 0
    # iterate over rows then columns, and test steps of size k
    for i in 1:(nrow-1)
        for j in 1:(ncol-1)
            # if the symbol is not #, skip
            if matrix[i,j] != '#'
                continue
            end
            for k in 1:minimum([nrow-i, ncol-j])
                #println("$(minimum([i-nrow, j-ncol]))")
                #println("Position row=$i, col=$j, and step=$k")
                if issquare(i, j, k, matrix)
                    #println("True for row=$i, col=$j, and step=$k")
                    numsquares += 1
                else
                    #println("False")
                    continue
                end
            end
        end
    end
    return numsquares
end    

# TEST  

mp = ["#...#",
".....",
".....",
".....",
"#...#"]

mpmat = parser(mp)

issquare(1, 1, 5, mpmat)

countsquares(parser(mp))

mp2 = [".#..#",
".....",
".....",
".#..#",
"....."]

countsquares(parser(mp2))

mp3 = [".....",
".....",
".##..",
".##..",
"....."]

countsquares(parser(mp3))


mp4 = ["#.###",
".##.#",
"##.##",
".#.#.",
".##.#"]

countsquares(parser(mp4))

mp5 = ["#..#",
".##.",
".##.",
"#..#"]

countsquares(parser(mp5))

mp6 = ["#...#",
".....",
"..#.#",
".....",
"#.#.#"]

countsquares(parser(mp6))

mp7 = ["#...#..",
".......",
"..#...#",
".......",
"#...#..",
".......",
"..#...#"]

countsquares(parser(mp7))

mp8 = [".##..",
".##.#",
".....",
"#.##.",
"..##."]

countsquares(parser(mp8))

mp9=["#.#.#",
".....",
"#.#.#",
".....",
"#.#.#"]

countsquares(parser(mp9))

mp10 = ["#####",
"#####",
"#####",
"#####",
"#####"]

countsquares(parser(mp10))

# case

countsquares(parser(readlines("map_day3.txt")))

"""
Part 2

As you're finishing your analysis, one of the Elves points out that the local afforestation protocols don't actually require that the trees be planted in a grid-aligned way. The resulting squares might be rotated!

Your job is once again to count squares, but now, you'll need to include squares at any rotation. For example, these maps each contain one square:

#...#
.....
.....
.....
#...#

.#...
....#
.....
#....
...#.

..#..
.....
#...#
.....
..#..

....#..
.......
#......
.......
......#
.......
..#....

These maps each contain 6 squares (four small squares, a medium square, and a large square):

#..#..#
.......
.......
#..#..#
.......
.......
#..#..#

..#....
....#..
.#....#
...#...
#....#.
..#....
....#..

This map contains 5 squares:

#.###
.##.#
##.##
.#.#.
.##.#

This map contains 196 squares:

#######
#######
#######
#######
#######
#######
#######

Analyze your map again. Allowing for rotated squares, how many squares does the map contain?


Here we define a square as the same row+col distance from the higher node to both of the lower nodes, and then from each of these to the lowest one we need to have the exact same distance

if dist(nrow+ncol) a-b == dist(nrow+ncol) a-c == dist(nrow+ncol) b-d == dist(nrow+ncol) c-d

to be continued...
"""
