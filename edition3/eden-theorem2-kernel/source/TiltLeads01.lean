import TiltSeed
open EdenMoment EdenWorld
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltLeads01
private theorem p16 : leaders 65536 (page 16) = true := by decide +kernel
private theorem p17 : leaders 65536 (page 17) = true := by decide +kernel
private theorem p18 : leaders 65536 (page 18) = true := by decide +kernel
private theorem p19 : leaders 65536 (page 19) = true := by decide +kernel
private theorem p20 : leaders 65536 (page 20) = true := by decide +kernel
private theorem p21 : leaders 65536 (page 21) = true := by decide +kernel
private theorem p22 : leaders 65536 (page 22) = true := by decide +kernel
private theorem p23 : leaders 65536 (page 23) = true := by decide +kernel
private theorem p24 : leaders 65536 (page 24) = true := by decide +kernel
private theorem p25 : leaders 65536 (page 25) = true := by decide +kernel
private theorem p26 : leaders 65536 (page 26) = true := by decide +kernel
private theorem p27 : leaders 65536 (page 27) = true := by decide +kernel
private theorem p28 : leaders 65536 (page 28) = true := by decide +kernel
private theorem p29 : leaders 65536 (page 29) = true := by decide +kernel
private theorem p30 : leaders 65536 (page 30) = true := by decide +kernel
private theorem p31 : leaders 65536 (page 31) = true := by decide +kernel
theorem ready : Led 16 32 := (Led.merge (Led.merge (Led.merge (Led.merge (Led.single p16) (Led.single p17)) (Led.merge (Led.single p18) (Led.single p19))) (Led.merge (Led.merge (Led.single p20) (Led.single p21)) (Led.merge (Led.single p22) (Led.single p23)))) (Led.merge (Led.merge (Led.merge (Led.single p24) (Led.single p25)) (Led.merge (Led.single p26) (Led.single p27))) (Led.merge (Led.merge (Led.single p28) (Led.single p29)) (Led.merge (Led.single p30) (Led.single p31)))))
end TiltLeads01
#print axioms TiltLeads01.ready
