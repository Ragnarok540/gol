export {}

async function sleep(ms: number): Promise<void> {
    return new Promise((resolve) => {
        setTimeout(resolve, ms)
    })
}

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
        this.grid = this.newGrid(height, width)
    }

    newGrid(height: number, width: number) {
        let arr: number[][] = []
        for(var i: number = 0; i < height; i++) {
            arr[i] = []
            for(var j: number = 0; j < width; j++) {
                arr[i][j] = 0
            }
        }
        return arr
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

    countNeighbors(x: number, y: number): number {
        let n  = this.query(x + 1, y    )
        let ne = this.query(x + 1, y + 1)
        let e  = this.query(x,     y + 1)
        let se = this.query(x - 1, y + 1)
        let s  = this.query(x - 1, y    )
        let sw = this.query(x - 1, y - 1)
        let w  = this.query(x,     y - 1)
        let nw = this.query(x + 1, y - 1)
        return [n, ne, e, se, s, sw, w, nw].reduce((a, b) => a + b, 0)
    }

    gameLogic(state: number, neighbors: number): number {
        if (state == 1) {
            if (neighbors < 2 || neighbors > 3) {
                return 0
            }
            return state
        } else {
            if (neighbors == 3) {
                return 1
            }
            return state
        }
    }

    stepCell(x: number, y: number): number {
        let state = this.query(x, y)
        let neighbors = this.countNeighbors(x, y)
        let next_state = this.gameLogic(state, neighbors)
        return next_state
    }

    simulate() {
        let newG = this.newGrid(this.height, this.width)
        for (let i = 0; i < this.height; i++) {
            for (let j = 0; j < this.width; j++) {
                newG[i][j] = this.stepCell(i, j)
            }
        }
        this.grid = newG
    }

    clearScreen() {
        process.stdout.write('\x1b[2J')
    }
}

async function run() {
    var c = new Conway(10, 20)

    c.assign(0, 3, 1)
    c.assign(1, 4, 1)
    c.assign(2, 2, 1)
    c.assign(2, 3, 1)
    c.assign(2, 4, 1)

    c.print()

    for (;;) {
        c.clearScreen()
        c.simulate()
        c.print()
        await sleep(100)
    }
}

run()

// tsc conway.ts --lib ES2015
// node conway.js 
