import TiltSeed
open EdenMoment EdenWorld
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltLeads02
private theorem p32 : leaders 65536 (page 32) = true := by decide +kernel
private theorem p33 : leaders 65536 (page 33) = true := by decide +kernel
private theorem p34 : leaders 65536 (page 34) = true := by decide +kernel
private theorem p35 : leaders 65536 (page 35) = true := by decide +kernel
private theorem p36 : leaders 65536 (page 36) = true := by decide +kernel
private theorem p37 : leaders 65536 (page 37) = true := by decide +kernel
private theorem p38 : leaders 65536 (page 38) = true := by decide +kernel
private theorem p39 : leaders 65536 (page 39) = true := by decide +kernel
private theorem p40 : leaders 65536 (page 40) = true := by decide +kernel
private theorem p41 : leaders 65536 (page 41) = true := by decide +kernel
private theorem p42 : leaders 65536 (page 42) = true := by decide +kernel
private theorem p43 : leaders 65536 (page 43) = true := by decide +kernel
private theorem p44 : leaders 65536 (page 44) = true := by decide +kernel
private theorem p45 : leaders 65536 (page 45) = true := by decide +kernel
private theorem p46 : leaders 65536 (page 46) = true := by decide +kernel
private theorem p47 : leaders 65536 (page 47) = true := by decide +kernel
theorem ready : Led 32 48 := (Led.merge (Led.merge (Led.merge (Led.merge (Led.single p32) (Led.single p33)) (Led.merge (Led.single p34) (Led.single p35))) (Led.merge (Led.merge (Led.single p36) (Led.single p37)) (Led.merge (Led.single p38) (Led.single p39)))) (Led.merge (Led.merge (Led.merge (Led.single p40) (Led.single p41)) (Led.merge (Led.single p42) (Led.single p43))) (Led.merge (Led.merge (Led.single p44) (Led.single p45)) (Led.merge (Led.single p46) (Led.single p47)))))
end TiltLeads02
#print axioms TiltLeads02.ready
