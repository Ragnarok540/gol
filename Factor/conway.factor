USING: io kernel math math.parser namespaces prettyprint sequences threads ;

IN: conway

CONSTANT: width 10

CONSTANT: height 10

SYMBOL: size
    width height * size set

SYMBOL: i
    0 i set

SYMBOL: j
    0 j set

SYMBOL: state

SYMBOL: neighbors

SYMBOL: grid
    { } size get [ 0 prefix ] times grid set

SYMBOL: new-grid

: new-grid-set ( -- )
    { } size get [ 0 prefix ] times new-grid set ;

: fm ( n n -- n n )
    swap width rem swap height rem ;

: index ( n n -- n )
    width rot * + ;

: query-grid ( n n -- n )
    fm index grid get nth ;

: assign-grid ( n n n -- )
    fm index grid get set-nth ;

: print-grid ( -- )
    grid get [
        number>string write
        1 i get + i set
        i get width mod 0 = [ nl ] when
    ] each
    0 i set ;

: copy-grid ( -- )
    size get [
        i get new-grid get nth
        i get grid get set-nth
        1 i get + i set
    ] times
    0 i set ;

:: count-neighbors ( x y -- neighbors )
    x 1 + y     query-grid ! n
    x 1 + y 1 + query-grid ! ne
    x     y 1 + query-grid ! e
    x 1 - y 1 + query-grid ! se
    x 1 - y     query-grid ! s
    x 1 - y 1 - query-grid ! sw
    x     y 1 - query-grid ! w
    x 1 + y 1 - query-grid ! nw
    + + + + + + + ;

:: game-logic ( state neighbors -- next-state )
    state 1 = [
        neighbors 2 < [
            0
        ] [
            neighbors 3 > [
                0
            ] [
                state
            ] if
        ] if
    ] [
        neighbors 3 = [
            1
        ] [
            state
        ] if
    ] if ;

:: step-cell ( x y -- next-state )
    x y query-grid
    x y count-neighbors
    game-logic ;

: simulate ( -- )
    new-grid-set
    height [
        width [
            i get j get step-cell
            i get j get index new-grid get set-nth
            1 j get + j set    
        ] times
        0 j set
        1 i get + i set
    ] times
    0 i set
    copy-grid ;

: start ( -- )
    print-grid simulate nl 100000 sleep start ;

1 0 1 assign-grid
1 1 2 assign-grid
1 2 0 assign-grid
1 2 1 assign-grid
1 2 2 assign-grid

MAIN: start

! ./factor conway.factor
