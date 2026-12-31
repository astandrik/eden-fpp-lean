/- Extra scalar labels, in (exterior mask, relative threshold) order. -/
namespace Signed1329
def extra : List (Nat × Int) := [(1, -3), (1, -2), (1, -1), (1, 0), (1, 1), (2, -4), (2, -3), (2, -2), (2, -1), (2, 0), (3, -3), (3, -2), (3, -1), (3, 0), (3, 1), (4, -5), (4, -4), (4, -3), (4, -2), (4, -1), (5, -5), (5, -4), (5, -3), (5, -2), (5, -1), (5, 0), (5, 1), (6, -4), (6, -3), (6, -2), (6, -1), (6, 0), (7, -3), (7, -2), (7, -1), (7, 0), (7, 1), (9, -5), (9, -4), (9, -3), (9, -2), (9, -1), (10, -4), (10, -3), (10, -2), (10, -1), (10, 0)]
def extraAt (t : Nat) : Nat × Int := extra.getD (t-828) (0,0)
def maskOf (t : Nat) : Nat := if t < 828 then (t/3)%11 else (extraAt t).1
def thresholdOf (t : Nat) : Int := if t < 828 then ((t/33:Nat):Int)-10 else (extraAt t).2
def markOf (t : Nat) : Int := if t < 828 then ((t%3:Nat):Int) else 3
end Signed1329
