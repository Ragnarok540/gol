class Conway
    property height : Int32
    property width : Int32
    property grid : Array(Array(Int32))

    def initialize(height, width)
        @height = height
        @width = width
        @grid = Array.new(height) { Array.new(width, 0) }
    end

    def print_grid
        (0..@height - 1).each do |i|
            (0..@width - 1).each do |j|
                print @grid[i][j] == 1 ? "#" : "."
            end
            puts
        end
    end

    def assign(x, y, state)
        @grid[x % @height][y % @width] = state
    end

    def query(x, y)
        return @grid[x % @height][y % @width]
    end

    def count_neighbors(x, y)
        n  = query(x + 1, y    )
        ne = query(x + 1, y + 1)
        e  = query(x,     y + 1)
        se = query(x - 1, y + 1)
        s  = query(x - 1, y    )
        sw = query(x - 1, y - 1)
        w  = query(x,     y - 1)
        nw = query(x + 1, y - 1)
        neighbor_states = [n, ne, e, se, s, sw, w, nw]
        return neighbor_states.sum
    end

    def game_logic(state, neighbors)
        if state == 1
            if neighbors < 2
                return 0
            end
            if neighbors > 3
                return 0
            end
            return state
        else
            if neighbors == 3
                return 1
            end
            return state
        end
    end

    def step_cell(x, y)
        state = query(x, y)
        neighbors = count_neighbors(x, y)
        next_state = game_logic(state, neighbors)
        return next_state
    end

    def simulate
        new_grid = Array.new(@height) { Array.new(@width, 0) }

        (0..@height - 1).each do |i|
            (0..@width - 1).each do |j|
                new_grid[i][j] = step_cell(i, j)
            end
        end

        @grid = new_grid
    end

    def clear_screen
        puts `clear`
        # puts "\e[H\e[2J"
    end

end

g = Conway.new(10, 20)

g.assign(0, 3, 1)
g.assign(1, 4, 1)
g.assign(2, 2, 1)
g.assign(2, 3, 1)
g.assign(2, 4, 1)

g.print_grid

loop do
    g.clear_screen
    g.simulate
    g.print_grid
    sleep(0.1)
end

# crystal conway.cr
