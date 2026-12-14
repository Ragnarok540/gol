function mod(x: number, y: number): number {
    if (x > 0) {
        return x % y
    }
    if (x < 0) {
        return y + x % y
    }
    return 0
}

class Conway {
    height: number
    width: number
    grid: number[][]

    constructor(height: number, width: number) {
        this.height = height
        this.width = width
        this.grid = []

        for(var i: number = 0; i < height; i++) {
            this.grid[i] = []
            for(var j: number = 0; j < width; j++) {
                this.grid[i][j] = 0
            }
        }
    }

    print(): void {
        for(var i: number = 0; i < this.height; i++) {
            for(var j: number = 0; j < this.width; j++) {
                process.stdout.write(`${this.grid[i][j] ? '#' : '.'}`)
            }
            console.log()
        }
    }

    query(x: number, y: number): number {
        return this.grid[mod(x, this.height)][mod(y, this.width)]
    }

    assign(x: number, y: number, state: number): void {
        this.grid[mod(x, this.height)][mod(y, this.width)] = state
    }
}

var c = new Conway(10, 20)

c.assign(-1, -1, 1)
c.print()
console.log(c.query(-1, -1))

// tsc conway.ts
// node conway.js 
