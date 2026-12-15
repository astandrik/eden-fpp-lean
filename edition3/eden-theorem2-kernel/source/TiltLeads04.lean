import TiltSeed
open EdenMoment EdenWorld
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltLeads04
private theorem p64 : leaders 65536 (page 64) = true := by decide +kernel
private theorem p65 : leaders 65536 (page 65) = true := by decide +kernel
private theorem p66 : leaders 65536 (page 66) = true := by decide +kernel
private theorem p67 : leaders 65536 (page 67) = true := by decide +kernel
private theorem p68 : leaders 65536 (page 68) = true := by decide +kernel
private theorem p69 : leaders 65536 (page 69) = true := by decide +kernel
private theorem p70 : leaders 65536 (page 70) = true := by decide +kernel
private theorem p71 : leaders 65536 (page 71) = true := by decide +kernel
private theorem p72 : leaders 65536 (page 72) = true := by decide +kernel
private theorem p73 : leaders 65536 (page 73) = true := by decide +kernel
private theorem p74 : leaders 65536 (page 74) = true := by decide +kernel
private theorem p75 : leaders 65536 (page 75) = true := by decide +kernel
private theorem p76 : leaders 65536 (page 76) = true := by decide +kernel
private theorem p77 : leaders 65536 (page 77) = true := by decide +kernel
private theorem p78 : leaders 65536 (page 78) = true := by decide +kernel
private theorem p79 : leaders 65536 (page 79) = true := by decide +kernel
theorem ready : Led 64 80 := (Led.merge (Led.merge (Led.merge (Led.merge (Led.single p64) (Led.single p65)) (Led.merge (Led.single p66) (Led.single p67))) (Led.merge (Led.merge (Led.single p68) (Led.single p69)) (Led.merge (Led.single p70) (Led.single p71)))) (Led.merge (Led.merge (Led.merge (Led.single p72) (Led.single p73)) (Led.merge (Led.single p74) (Led.single p75))) (Led.merge (Led.merge (Led.single p76) (Led.single p77)) (Led.merge (Led.single p78) (Led.single p79)))))
end TiltLeads04
#print axioms TiltLeads04.ready
