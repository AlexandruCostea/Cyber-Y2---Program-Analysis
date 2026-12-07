from z3 import *
xal, xam, xar, xbl, xbm, xbr, xcl, xcm, xcr = Bools('xal xam xar xbl xbm xbr xcl xcm xcr')
s = Solver()

# Alice does not sit next to Charlie
s.add( And( Implies( Or(xal, xar), Not(xcm) ), Implies( xam, And( Not(xcl), Not(xcr)))))

# Alice does not sit on the leftmost chair
s.add( Not(xal) )

# Bob does not sit to the right of Charlie
bob = And( Implies( xcl, Not(xbm) ), Implies( xcm, Not(xbr) ) )

# Each person gets a chair
s.add( Or(xal, xam, xar), Or(xbl, xbm, xbr), Or(xcl, xcm, xcr) )

# Every person gets at most one chair
s.add( Not(And(xal, xam)), Not(And(xal, xar)), Not(And(xam, xar)) )
s.add( Not(And(xbl, xbm)), Not(And(xbl, xbr)), Not(And(xbm, xbr)) )
s.add( Not(And(xcl, xcm)), Not(And(xcl, xcr)), Not(And(xcm, xcr)) )

# Every chair gets at most one person
s.add( Not(And(xal, xbl)), Not(And(xal, xcl)), Not(And(xbl, xcl)) )
s.add( Not(And(xam, xbm)), Not(And(xam, xcm)), Not(And(xbm, xcm)) )
s.add( Not(And(xar, xbr)), Not(And(xar, xcr)), Not(And(xbr, xcr)) )

s.push()
print( "Can the chairs be assigned?" )
s.add( bob )
print( s.check() )
s.pop()

s.push()
print( "Can the chairs be assigned without Bob's condition?" )
print( s.check() )
print( s.model() )
s.pop()