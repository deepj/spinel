# `_1` and `it` in a block a class runs as self are that class, as |k| is
class Num
  def self.go(n) = n + 1
end

module Mod
  def self.go = 3
end

p Num.class_eval { _1.go(1) }
p Num.class_eval { it.go(2) }
p Num.module_eval { [1, 2].map { |n| n + 1 } + [_1.go(3)] }
p Num.instance_eval { _1.go(4) }
p Num.instance_eval { it.go(5) }
p Mod.module_eval { it.go }
p Num.class_eval { [1, 2].map { it + 1 } }
p String.class_eval { _1 }
Num.class_eval { p _1 }

# ... and the arguments of class_exec and instance_exec
p Num.class_exec(6) { go(_1) }
p Num.class_exec(7) { go(it) }
p Num.instance_exec(8) { go(_1) }
p Num.class_exec { _1 }
