USING: io kernel math math.parser namespaces prettyprint sequences threads ;

IN: conway

CONSTANT: width 5

CONSTANT: height 5

SYMBOL: size
    width height * size set

SYMBOL: i
    0 i set

SYMBOL: j
    0 j set

SYMBOL: x

SYMBOL: y

SYMBOL: state

SYMBOL: neighbors

SYMBOL: grid
    { 0 1 0 0 0
      0 0 1 0 0
      1 1 1 0 0
      0 0 0 0 0
      0 0 0 0 0 } grid set

SYMBOL: new-grid

: new-grid-set ( -- )
    { 0 0 0 0 0
      0 0 0 0 0
      0 0 0 0 0
      0 0 0 0 0
      0 0 0 0 0 } new-grid set ;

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

: count-neighbors ( n n -- n )
    y set x set
    x get 1 + y get     query-grid ! n
    x get 1 + y get 1 + query-grid ! ne
    x get     y get 1 + query-grid ! e
    x get 1 - y get 1 + query-grid ! se
    x get 1 - y get     query-grid ! s
    x get 1 - y get 1 - query-grid ! sw
    x get     y get 1 - query-grid ! w
    x get 1 + y get 1 - query-grid ! nw
    + + + + + + + ;

: game-logic ( n n -- n )
    neighbors set state set
    state get 1 = [
        neighbors get 2 < [
            0
        ] [
            neighbors get 3 > [
                0
            ] [
                state get
            ] if
        ] if
    ] [
        neighbors get 3 = [
            1
        ] [
            state get
        ] if
    ] if ;

: step-cell ( n n -- n )
    y set x set
    x get y get query-grid
    x get y get count-neighbors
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

MAIN: start

! ./factor conway.factor
