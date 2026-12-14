import ReadMirror
namespace EdenReads
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
theorem mid_4 : midCheck 4 8 18 = true := by decide +kernel
#print axioms EdenReads.mid_4
end EdenReads
