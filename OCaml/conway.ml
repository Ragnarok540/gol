open Printf

let grid = Array.make_matrix 10 20 0;;

let print_row (a: int array): unit =
    Array.iter print_int a;
    print_string "\n";;

let print_grid (g: int array array): unit =
    Array.iter print_row g;;

let floor_mod (x: int) (y: int): int =
    match (x, y) with
    | (a, b) when x > 0 -> a mod b
    | (a, b) when x < 0 -> (a + b) mod b
    | _ -> 0

let assign (g: int array array) (row: int) (col: int) (state: int): unit =
    let rows = Array.length g in
    let cols = Array.length g.(0) in
    let i = floor_mod row rows in
    let j = floor_mod col cols in
    g.(i).(j) <- state;;

let query (g: int array array) (row: int) (col: int): int =
    let rows = Array.length g in
    let cols = Array.length g.(0) in
    let i = floor_mod row rows in
    let j = floor_mod col cols in
    g.(i).(j);;

let count_neighbors (g: int array array) (x: int) (y: int): int =
    let n  = query g (x + 1)  y      in
    let ne = query g (x + 1) (y + 1) in
    let e  = query g  x      (y + 1) in
    let se = query g (x - 1) (y + 1) in
    let s  = query g (x - 1)  y      in
    let sw = query g (x - 1) (y - 1) in
    let w  = query g  x      (y - 1) in
    let nw = query g (x + 1) (y - 1) in
    n + ne + e + se + s + sw + w + nw;;

let game_logic(state: int) (neighbors: int): int =
    if state = 1 then
        if neighbors < 2 || neighbors > 3 then 0 else 1
    else
        if neighbors = 3 then 1 else 0;;

let step_cell (g: int array array) (x: int) (y: int): int =
    let state = query g x y in
    let neighbors = count_neighbors g x y in
    game_logic state neighbors;;

let simulate (g: int array array): int array array =
    let rows = Array.length g in
    let cols = Array.length g.(0) in
    let new_g = Array.make_matrix rows cols 0 in
    for i = 0 to rows - 1 do
        for j = 0 to cols - 1 do
            let next_state = step_cell g i j in
            assign new_g i j next_state
        done
    done;
    new_g;;

let rec run_simulation (g: int array array): unit =
    print_string "\n";
    let new_g = simulate g in
    print_grid new_g;
    (* Unix.sleepf 0.1; *)
    run_simulation new_g;;

assign grid 0 3 1;;
assign grid 1 4 1;;
assign grid 2 2 1;;
assign grid 2 3 1;;
assign grid 2 4 1;;

print_grid grid;;

run_simulation grid;;

(*
ocaml conway.ml
*)
