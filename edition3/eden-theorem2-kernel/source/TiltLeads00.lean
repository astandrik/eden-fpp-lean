import TiltSeed
open EdenMoment EdenWorld
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltLeads00
private theorem p0 : leaders 65536 (page 0) = true := by decide +kernel
private theorem p1 : leaders 65536 (page 1) = true := by decide +kernel
private theorem p2 : leaders 65536 (page 2) = true := by decide +kernel
private theorem p3 : leaders 65536 (page 3) = true := by decide +kernel
private theorem p4 : leaders 65536 (page 4) = true := by decide +kernel
private theorem p5 : leaders 65536 (page 5) = true := by decide +kernel
private theorem p6 : leaders 65536 (page 6) = true := by decide +kernel
private theorem p7 : leaders 65536 (page 7) = true := by decide +kernel
private theorem p8 : leaders 65536 (page 8) = true := by decide +kernel
private theorem p9 : leaders 65536 (page 9) = true := by decide +kernel
private theorem p10 : leaders 65536 (page 10) = true := by decide +kernel
private theorem p11 : leaders 65536 (page 11) = true := by decide +kernel
private theorem p12 : leaders 65536 (page 12) = true := by decide +kernel
private theorem p13 : leaders 65536 (page 13) = true := by decide +kernel
private theorem p14 : leaders 65536 (page 14) = true := by decide +kernel
private theorem p15 : leaders 65536 (page 15) = true := by decide +kernel
theorem ready : Led 0 16 := (Led.merge (Led.merge (Led.merge (Led.merge (Led.single p0) (Led.single p1)) (Led.merge (Led.single p2) (Led.single p3))) (Led.merge (Led.merge (Led.single p4) (Led.single p5)) (Led.merge (Led.single p6) (Led.single p7)))) (Led.merge (Led.merge (Led.merge (Led.single p8) (Led.single p9)) (Led.merge (Led.single p10) (Led.single p11))) (Led.merge (Led.merge (Led.single p12) (Led.single p13)) (Led.merge (Led.single p14) (Led.single p15)))))
end TiltLeads00
#print axioms TiltLeads00.ready
