open Printf

let grid = [[0;0;0];[0;0;0];[0;0;0];[0;0;0]];;

let rec print_list (ls: int list): unit =
    match ls with
    | [] -> print_string "\n"
    | h::t -> print_int h ; print_list t;;

let rec print_grid (ls: int list list): unit =
    match ls with    
    | [] -> ()
    | h::t -> print_list h ; print_grid t;;

print_grid grid;;

(*
ocaml conway.ml
*)
