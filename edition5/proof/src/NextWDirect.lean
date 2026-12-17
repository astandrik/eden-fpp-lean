import NextWDirect0
import NextWDirect1
import NextWDirect2
import NextWDirect3
import NextWDirect4
import NextWDirect5
import NextWDirect6
import NextWDirect7

namespace Memo897.NextW
open Arithmetic897 Accelerate897
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option exponentiation.threshold 1000000
def directW : Action
  | 0 => nwDirect0
  | 1 => nwDirect1
  | 2 => nwDirect2
  | 3 => nwDirect3
  | 4 => nwDirect4
  | 5 => nwDirect5
  | 6 => nwDirect6
  | 7 => nwDirect7
  | _ => (fun _ _ => 0)

def slabDirect : Run := runSparse directW
def batchDirect := gather slabDirect

end Memo897.NextW
