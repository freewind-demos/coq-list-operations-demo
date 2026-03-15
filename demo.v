(* Coq 列表操作 Demo *)

From Stdlib Require Import List.
Import ListNotations.

(* 1. 基本列表操作：长度 *)
Definition my_list := [1; 2; 3; 4; 5].

Compute length my_list.  (* 5 *)

(* 2. 列表连接 *)
Compute [1; 2] ++ [3; 4].  (* [1; 2; 3; 4] *)

(* 3. 列表反转 *)
Compute rev [1; 2; 3].  (* [3; 2; 1] *)

(* 4. 头部和尾部 *)
Compute hd 0 [1; 2; 3].    (* 1 *)
Compute tl [1; 2; 3].      (* [2; 3] *)

(* 5. 列表映射 *)
Compute map (fun x => x * 2) [1; 2; 3].  (* [2; 4; 6] *)

(* 6. 列表过滤 *)
Compute filter (fun x => Nat.even x) [1; 2; 3; 4; 5].  (* [2; 4] *)

(* 7. 列表折叠 *)
Compute fold_left Nat.add [1; 2; 3] 0.  (* 6 *)
Compute fold_right Nat.add 0 [1; 2; 3].  (* 6 *)

(* 8. 列表成员检查 *)
Compute In 3 [1; 2; 3].   (* true *)
Compute In 5 [1; 2; 3].   (* false *)

(* 9. 列表分块 - 使用 Coq 标准库 *)
From Stdlib Require Import List.
Import ListNotations.

Compute firstn 2 [1; 2; 3; 4; 5].  (* [1; 2] *)
Compute skipn 2 [1; 2; 3; 4; 5].  (* [3; 4; 5] *)

(* 10. 列表的索引 - Coq 标准库已有 nth *)
Compute nth 0 [1; 2; 3] 1.  (* 2 *)


(* 11. 列表推导式 - 使用组合 *)
Compute seq 1 5.  (* [1; 2; 3; 4; 5] *)
Compute combine [1; 2] [3; 4].  (* [(1, 3); (2, 4)] *)
