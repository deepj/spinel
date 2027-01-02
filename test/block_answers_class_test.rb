# A builtin iterator's block that answers a class, a Range or a Rational, each
# of them true, and one that answers a class or nil
class Found; end

def found = Found
def maybe(n) = n > 1 ? Found : nil
def up(k) = k.superclass

p [1, 2].select { found }, [1, 2].reject { Found }, [1, 2].find { Integer }
p [1].any? { found }, [1].all? { found }, [1].none? { found }, [1].one? { found }
p [1, 2].count { found }, [1, 2].partition { found }, [1, 2].find_index { found }
p [1, 2].take_while { found }, [1, 2].drop_while { found }
p({ a: 1 }.select { found }, { a: 1 }.reject { found }, { a: 1 }.any? { found })
p (1..3).select { found }, %w[a b].select { found }, [1.5].reject { found }
a = [1, 2]
a.select! { found }
p a
a.delete_if { found }
p a

p [1, 2, 3].select { |n| maybe(n) }, [1, 2, 3].find { |n| maybe(n) }
p [Found, BasicObject].select { |k| up(k) }

def range = 1..2
def rational = 1r
p [1].select { range }, [1].reject { "a".."b" }, [1].any? { rational }, [1].count { 2i }
