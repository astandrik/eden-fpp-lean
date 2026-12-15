import TiltSeed
open EdenMoment EdenWorld
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltLeads03
private theorem p48 : leaders 65536 (page 48) = true := by decide +kernel
private theorem p49 : leaders 65536 (page 49) = true := by decide +kernel
private theorem p50 : leaders 65536 (page 50) = true := by decide +kernel
private theorem p51 : leaders 65536 (page 51) = true := by decide +kernel
private theorem p52 : leaders 65536 (page 52) = true := by decide +kernel
private theorem p53 : leaders 65536 (page 53) = true := by decide +kernel
private theorem p54 : leaders 65536 (page 54) = true := by decide +kernel
private theorem p55 : leaders 65536 (page 55) = true := by decide +kernel
private theorem p56 : leaders 65536 (page 56) = true := by decide +kernel
private theorem p57 : leaders 65536 (page 57) = true := by decide +kernel
private theorem p58 : leaders 65536 (page 58) = true := by decide +kernel
private theorem p59 : leaders 65536 (page 59) = true := by decide +kernel
private theorem p60 : leaders 65536 (page 60) = true := by decide +kernel
private theorem p61 : leaders 65536 (page 61) = true := by decide +kernel
private theorem p62 : leaders 65536 (page 62) = true := by decide +kernel
private theorem p63 : leaders 65536 (page 63) = true := by decide +kernel
theorem ready : Led 48 64 := (Led.merge (Led.merge (Led.merge (Led.merge (Led.single p48) (Led.single p49)) (Led.merge (Led.single p50) (Led.single p51))) (Led.merge (Led.merge (Led.single p52) (Led.single p53)) (Led.merge (Led.single p54) (Led.single p55)))) (Led.merge (Led.merge (Led.merge (Led.single p56) (Led.single p57)) (Led.merge (Led.single p58) (Led.single p59))) (Led.merge (Led.merge (Led.single p60) (Led.single p61)) (Led.merge (Led.single p62) (Led.single p63)))))
end TiltLeads03
#print axioms TiltLeads03.ready
