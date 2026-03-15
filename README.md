# Coq 列表操作 Demo

## 简介

展示 Coq 中列表的各种操作，包括创建、映射、过滤、折叠等。

## 基本原理

Coq 的列表是归纳定义的单链表：

```coq
Inductive list (A : Type) : Type :=
  | nil : list A
  | cons : A -> list A -> list A.
```

- `nil` 表示空列表
- `cons` 将元素添加到列表头部

## 启动和使用

### 运行
```bash
coqc demo.v
```

## 教程

### 1. 列表字面量

```coq
Definition my_list := [1; 2; 3; 4; 5].
```

`[a; b; c]` 是 `cons a (cons b (cons c nil))` 的语法糖。

### 2. 常用函数

- `length l` - 列表长度
- `l1 ++ l2` - 列表连接
- `rev l` - 列表反转
- `hd d l` - 头部元素（空时返回默认值 d）
- `tl l` - 尾部（去掉头部的剩余部分）

### 3. 高阶操作

- `map f l` - 对每个元素应用函数
- `filter p l` - 保留满足谓词的元素
- `fold_left f l acc` - 左折叠
- `fold_right f acc l` - 右折叠
- `In x l` - 检查元素是否在列表中

### 4. 自定义列表操作

```coq
Fixpoint nth {A : Type} (d : A) (l : list A) (n : nat) : A :=
  match l with
  | nil => d
  | a :: l' => match n with
                | O => a
                | S n' => nth d l' n'
                end
  end.
```

## 关键代码详解

### 列表映射

```coq
Compute map (fun x => x * 2) [1; 2; 3].
(* 结果: [2; 4; 6] *)
```

对列表中每个元素乘以 2。

### 列表过滤

```coq
Compute filter (fun x => Nat.even x) [1; 2; 3; 4; 5].
(* 结果: [2; 4] *)
```

保留偶数元素。

### 列表折叠

```coq
Compute fold_left Nat.add [1; 2; 3] 0.
(* 结果: 6 *)
```

计算 0 + 1 + 2 + 3 = 6。
