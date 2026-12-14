import BandConcrete
namespace EdenBands
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192
theorem band4_0 : pass 4 0 = true := by decide +kernel
end EdenBands
