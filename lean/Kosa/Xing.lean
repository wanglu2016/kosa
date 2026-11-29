-- 本文件由 Kosa 自動生成（kosa/xing_lean.py），請勿手改。
-- 型層：以「型」為元素的有限世界。關係是生成條目之並；定理是在型表上的有限計算，由 Lean 內核算過。

import Kosa.Lib

namespace Kosa.Xing

/-- 型層之門：所屬（異生相續、聖者相續） -/
inductive «所屬值» where
  | «異生相續» | «聖者相續»
  deriving DecidableEq, Repr

/-- 型層之門：學無學（學法、無學法） -/
inductive «學無學值» where
  | «學法» | «無學法»
  deriving DecidableEq, Repr

/-- 型層之門：智品（法智品、類智品） -/
inductive «智品值» where
  | «法智品» | «類智品»
  deriving DecidableEq, Repr

/-- 型層之門：隨眠所緣（遍行類、自部有漏緣類、無漏緣類） -/
inductive «隨眠所緣值» where
  | «遍行類» | «自部有漏緣類» | «無漏緣類»
  deriving DecidableEq, Repr

/-- 型層之門：勝處種（第一勝處、第二勝處、第三勝處、第四勝處、第五勝處、第六勝處、第七勝處、第八勝處） -/
inductive «勝處種值» where
  | «第一勝處» | «第二勝處» | «第三勝處» | «第四勝處» | «第五勝處» | «第六勝處» | «第七勝處» | «第八勝處»
  deriving DecidableEq, Repr

/-- 型層之門：遍行分別（遍行品、非遍行品） -/
inductive «遍行分別值» where
  | «遍行品» | «非遍行品»
  deriving DecidableEq, Repr

/-- 型層之門：斷道分別（斷道、非斷道） -/
inductive «斷道分別值» where
  | «斷道» | «非斷道»
  deriving DecidableEq, Repr

/-- 型層之門：層次（界層、地層、品層、世層） -/
inductive «層次值» where
  | «界層» | «地層» | «品層» | «世層»
  deriving DecidableEq, Repr

/-- 型層之門：男女根（男根、女根、非男女根） -/
inductive «男女根值» where
  | «男根» | «女根» | «非男女根»
  deriving DecidableEq, Repr

/-- 型層之門：道位（見道、修道、無學道） -/
inductive «道位值» where
  | «見道» | «修道» | «無學道»
  deriving DecidableEq, Repr

/-- 型層之門：善得（生得善、加行善） -/
inductive «善得值» where
  | «生得善» | «加行善»
  deriving DecidableEq, Repr

/-- 型層之門：無覆種（異熟生、威儀路、工巧處、通果） -/
inductive «無覆種值» where
  | «異熟生» | «威儀路» | «工巧處» | «通果»
  deriving DecidableEq, Repr

/-- 型層之門：忍智（無漏忍、無漏智） -/
inductive «忍智值» where
  | «無漏忍» | «無漏智»
  deriving DecidableEq, Repr

/-- 十五部，加無漏。 -/
inductive «部» where
  | «欲界見苦所斷» | «欲界見集所斷» | «欲界見滅所斷» | «欲界見道所斷» | «欲界修所斷» | «色界見苦所斷» | «色界見集所斷» | «色界見滅所斷» | «色界見道所斷» | «色界修所斷» | «無色界見苦所斷» | «無色界見集所斷» | «無色界見滅所斷» | «無色界見道所斷» | «無色界修所斷» | «無漏»
  deriving DecidableEq, Repr

/-- 十二心。 -/
inductive «十二心值» where
  | «欲界善心» | «欲界不善心» | «欲界有覆心» | «欲界無覆心» | «色界善心» | «色界有覆心» | «色界無覆心» | «無色界善心» | «無色界有覆心» | «無色界無覆心» | «學心» | «無學心»
  deriving DecidableEq, Repr

/-- 十隨眠。 -/
inductive «十隨眠值» where
  | «貪» | «瞋» | «慢» | «癡» | «疑» | «身見» | «邊見» | «邪見» | «見取» | «戒禁取»
  deriving DecidableEq, Repr

/-- 一地之內的五部。 -/
inductive «五部值» where
  | «見苦» | «見集» | «見滅» | «見道» | «修»
  deriving DecidableEq, Repr

/-- 一個型：若干門的值。 -/
structure «型» where
  «號» : Nat
  «法類» : Option Kosa.Lib.«法類值»
  «界» : Option Kosa.Lib.«界值»
  «見諦» : Option Kosa.Lib.«見諦值»
  «斷非斷» : Option Kosa.Lib.«斷非斷值»
  «性» : Option Kosa.Lib.«性值»
  «所屬» : Option «所屬值»
  «層次» : List «層次值»
  «有漏無漏» : Option Kosa.Lib.«有漏無漏值»
  «繫不繫» : Option Kosa.Lib.«繫不繫值»
  «學無學» : Option «學無學值»
  «智品» : Option «智品值»
  «心所自性» : Option Kosa.Lib.«心所自性值»
  «隨眠所緣» : Option «隨眠所緣值»
  «見種» : Option Kosa.Lib.«見種值»
  «勝處種» : Option «勝處種值»
  «遍行分別» : Option «遍行分別值»
  «斷道分別» : Option «斷道分別值»
  «依地» : Option Kosa.Lib.«依地值»
  «無為自性» : Option Kosa.Lib.«無為自性值»
  «三世» : Option Kosa.Lib.«三世值»
  deriving DecidableEq, Repr

/-- 型表：界層有漏心（31 個型） -/
def «界層有漏心群» : List «型» := [
  ⟨0, some .«心», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨1, some .«心», some .«欲界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨2, some .«心», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨3, some .«心», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨4, some .«心», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨5, some .«心», some .«欲界», none, some .«修所斷», some .«善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨6, some .«心», some .«欲界», none, some .«修所斷», some .«善», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨7, some .«心», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨8, some .«心», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨9, some .«心», some .«欲界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨10, some .«心», some .«欲界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨11, some .«心», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨12, some .«心», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨13, some .«心», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨14, some .«心», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨15, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨16, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨17, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨18, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨19, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨20, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨21, some .«心», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨22, some .«心», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨23, some .«心», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨24, some .«心», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨25, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨26, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨27, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨28, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨29, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨30, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none, none, none, none, none, none⟩
]

/-- 型表：地層有漏心（91 個型） -/
def «地層有漏心群» : List «型» := [
  ⟨31, some .«心», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨32, some .«心», some .«欲界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨33, some .«心», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨34, some .«心», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨35, some .«心», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨36, some .«心», some .«欲界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨37, some .«心», some .«欲界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨38, some .«心», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨39, some .«心», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨40, some .«心», some .«欲界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨41, some .«心», some .«欲界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨42, some .«心», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨43, some .«心», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨44, some .«心», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨45, some .«心», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨46, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨47, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨48, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨49, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨50, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨51, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨52, some .«心», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨53, some .«心», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨54, some .«心», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨55, some .«心», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨56, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨57, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨58, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨59, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨60, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨61, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨62, some .«心», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨63, some .«心», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨64, some .«心», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨65, some .«心», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨66, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨67, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨68, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨69, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨70, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨71, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨72, some .«心», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨73, some .«心», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨74, some .«心», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨75, some .«心», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨76, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨77, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨78, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨79, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨80, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨81, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨82, some .«心», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨83, some .«心», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨84, some .«心», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨85, some .«心», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨86, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨87, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨88, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨89, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨90, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨91, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨92, some .«心», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨93, some .«心», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨94, some .«心», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨95, some .«心», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨96, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨97, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨98, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨99, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨100, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨101, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨102, some .«心», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨103, some .«心», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨104, some .«心», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨105, some .«心», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨106, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨107, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨108, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨109, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨110, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨111, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨112, some .«心», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨113, some .«心», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨114, some .«心», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨115, some .«心», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨116, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨117, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨118, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨119, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨120, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none, none, none, none, none, none⟩,
  ⟨121, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none, none, none, none, none, none⟩
]

/-- 型表：無漏心（4 個型） -/
def «無漏心群» : List «型» := [
  ⟨122, some .«心», none, none, some .«非所斷», some .«善», some .«聖者相續», [.«界層», .«地層»], some .«無漏», some .«不繫», some .«學法», some .«法智品», none, none, none, none, none, none, none, none, none⟩,
  ⟨123, some .«心», none, none, some .«非所斷», some .«善», some .«聖者相續», [.«界層», .«地層»], some .«無漏», some .«不繫», some .«學法», some .«類智品», none, none, none, none, none, none, none, none, none⟩,
  ⟨124, some .«心», none, none, some .«非所斷», some .«善», some .«聖者相續», [.«界層», .«地層»], some .«無漏», some .«不繫», some .«無學法», some .«法智品», none, none, none, none, none, none, none, none, none⟩,
  ⟨125, some .«心», none, none, some .«非所斷», some .«善», some .«聖者相續», [.«界層», .«地層»], some .«無漏», some .«不繫», some .«無學法», some .«類智品», none, none, none, none, none, none, none, none, none⟩
]

/-- 型表：隨眠（349 個型） -/
def «隨眠群» : List «型» := [
  ⟨126, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨127, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨128, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨129, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨130, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨131, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨132, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨133, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨134, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨135, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨136, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨137, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨138, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨139, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨140, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨141, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨142, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨143, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨144, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨145, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨146, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨147, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨148, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨149, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨150, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨151, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨152, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨153, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨154, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨155, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨156, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨157, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨158, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨159, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨160, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨161, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨162, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨163, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨164, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨165, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨166, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨167, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨168, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨169, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨170, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨171, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨172, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨173, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨174, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨175, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨176, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨177, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨178, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨179, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«貪», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨180, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«瞋», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨181, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«瞋», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨182, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«瞋», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨183, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«瞋», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨184, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«瞋», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨185, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«瞋», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨186, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨187, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨188, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨189, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨190, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨191, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨192, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨193, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨194, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨195, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨196, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨197, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨198, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨199, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨200, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨201, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨202, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨203, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨204, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨205, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨206, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨207, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨208, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨209, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨210, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨211, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨212, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨213, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨214, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨215, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨216, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨217, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨218, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨219, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨220, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨221, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨222, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨223, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨224, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨225, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨226, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨227, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨228, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨229, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨230, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨231, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨232, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨233, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨234, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨235, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨236, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨237, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨238, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨239, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慢», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨240, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨241, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨242, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨243, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨244, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨245, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨246, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨247, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨248, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨249, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨250, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨251, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨252, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨253, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨254, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨255, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨256, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨257, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨258, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨259, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨260, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨261, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨262, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨263, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨264, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨265, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨266, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨267, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨268, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨269, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨270, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨271, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨272, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨273, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«疑», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨274, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨275, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«疑», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨276, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨277, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨278, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨279, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨280, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨281, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨282, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨283, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨284, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨285, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨286, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨287, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨288, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨289, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨290, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨291, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨292, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨293, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨294, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨295, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨296, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨297, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨298, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨299, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨300, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨301, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨302, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨303, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨304, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨305, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨306, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨307, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨308, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨309, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨310, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨311, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨312, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨313, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨314, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨315, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨316, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨317, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨318, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨319, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨320, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨321, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨322, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨323, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨324, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨325, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨326, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨327, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨328, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨329, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨330, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨331, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨332, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨333, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨334, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨335, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨336, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨337, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨338, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨339, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨340, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨341, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨342, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨343, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨344, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨345, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨346, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨347, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨348, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨349, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨350, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨351, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨352, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨353, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨354, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨355, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨356, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨357, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨358, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨359, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«遍行類», none, none, none, none, none, none, none⟩,
  ⟨360, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨361, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨362, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨363, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨364, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«無漏緣類», none, none, none, none, none, none, none⟩,
  ⟨365, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨366, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«自部有漏緣類», none, none, none, none, none, none, none⟩,
  ⟨367, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«身見», none, none, none, none, none, none⟩,
  ⟨368, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«身見», none, none, none, none, none, none⟩,
  ⟨369, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«身見», none, none, none, none, none, none⟩,
  ⟨370, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«身見», none, none, none, none, none, none⟩,
  ⟨371, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«身見», none, none, none, none, none, none⟩,
  ⟨372, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«身見», none, none, none, none, none, none⟩,
  ⟨373, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«身見», none, none, none, none, none, none⟩,
  ⟨374, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«身見», none, none, none, none, none, none⟩,
  ⟨375, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«身見», none, none, none, none, none, none⟩,
  ⟨376, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«邊見», none, none, none, none, none, none⟩,
  ⟨377, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«邊見», none, none, none, none, none, none⟩,
  ⟨378, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«邊見», none, none, none, none, none, none⟩,
  ⟨379, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«邊見», none, none, none, none, none, none⟩,
  ⟨380, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«邊見», none, none, none, none, none, none⟩,
  ⟨381, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«邊見», none, none, none, none, none, none⟩,
  ⟨382, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«邊見», none, none, none, none, none, none⟩,
  ⟨383, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«邊見», none, none, none, none, none, none⟩,
  ⟨384, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«邊見», none, none, none, none, none, none⟩,
  ⟨385, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨386, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨387, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨388, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨389, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨390, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨391, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨392, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨393, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨394, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨395, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨396, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨397, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨398, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨399, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨400, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨401, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨402, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨403, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨404, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨405, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨406, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨407, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨408, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨409, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨410, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨411, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨412, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨413, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨414, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨415, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨416, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨417, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨418, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨419, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨420, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none, none, none, none, none, none⟩,
  ⟨421, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨422, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨423, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨424, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨425, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨426, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨427, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨428, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨429, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨430, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨431, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨432, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨433, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨434, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨435, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨436, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨437, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨438, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨439, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨440, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨441, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨442, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨443, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨444, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨445, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨446, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨447, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨448, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨449, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨450, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨451, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨452, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨453, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨454, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«見取», none, none, none, none, none, none⟩,
  ⟨455, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨456, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none, none, none, none, none, none⟩,
  ⟨457, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨458, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨459, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨460, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨461, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨462, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨463, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨464, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨465, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨466, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨467, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨468, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨469, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨470, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨471, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨472, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨473, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none, none, none, none, none, none⟩,
  ⟨474, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none, none, none, none, none, none⟩
]

/-- 型表：掉舉（55 個型） -/
def «掉舉群» : List «型» := [
  ⟨475, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨476, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨477, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨478, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨479, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨480, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨481, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨482, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨483, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨484, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨485, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨486, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨487, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨488, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨489, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨490, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨491, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨492, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨493, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨494, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨495, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨496, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨497, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨498, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨499, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨500, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨501, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨502, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨503, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨504, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨505, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨506, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨507, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨508, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨509, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨510, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨511, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨512, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨513, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨514, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨515, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨516, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨517, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨518, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨519, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨520, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨521, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨522, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨523, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨524, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨525, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨526, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨527, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨528, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩,
  ⟨529, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«掉舉», none, none, none, none, none, none, none, none⟩
]

/-- 型表：第三勝處（4 個型） -/
def «第三勝處群» : List «型» := [
  ⟨530, some .«心所», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«無貪», none, none, some .«第三勝處», none, none, none, none, none⟩,
  ⟨531, some .«心所», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«無貪», none, none, some .«第三勝處», none, none, none, none, none⟩,
  ⟨532, some .«心所», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«無貪», none, none, some .«第三勝處», none, none, none, none, none⟩,
  ⟨533, some .«心所», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«無貪», none, none, some .«第三勝處», none, none, none, none, none⟩
]

/-- 型表：有漏品（90 個型） -/
def «有漏品群» : List «型» := [
  ⟨534, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», none, [.«品層»], some .«有漏», some .«欲界繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨535, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», none, [.«品層»], some .«有漏», some .«欲界繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨536, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«欲界繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨537, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», none, [.«品層»], some .«有漏», some .«欲界繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨538, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», none, [.«品層»], some .«有漏», some .«欲界繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨539, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», none, [.«品層»], some .«有漏», some .«欲界繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨540, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», none, [.«品層»], some .«有漏», some .«欲界繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨541, some .«心所», some .«欲界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«欲界繫», none, none, some .«思», none, none, none, none, some .«非斷道», none, none, none⟩,
  ⟨542, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», none, [.«品層»], some .«有漏», some .«欲界繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨543, some .«心所», some .«欲界», none, some .«修所斷», some .«無覆無記», none, [.«品層»], some .«有漏», some .«欲界繫», none, none, some .«思», none, none, none, none, none, none, none, none⟩,
  ⟨544, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«初靜慮繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨545, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«初靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨546, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«初靜慮繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨547, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«初靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨548, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«初靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨549, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«初靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨550, some .«心所», some .«色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«初靜慮繫», none, none, some .«思», none, none, none, none, some .«斷道», none, none, none⟩,
  ⟨551, some .«心所», some .«色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«初靜慮繫», none, none, some .«思», none, none, none, none, some .«非斷道», none, none, none⟩,
  ⟨552, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«初靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨553, some .«心所», some .«色界», none, some .«修所斷», some .«無覆無記», none, [.«品層»], some .«有漏», some .«初靜慮繫», none, none, some .«思», none, none, none, none, none, none, none, none⟩,
  ⟨554, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第二靜慮繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨555, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第二靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨556, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第二靜慮繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨557, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第二靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨558, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第二靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨559, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第二靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨560, some .«心所», some .«色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«第二靜慮繫», none, none, some .«思», none, none, none, none, some .«斷道», none, none, none⟩,
  ⟨561, some .«心所», some .«色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«第二靜慮繫», none, none, some .«思», none, none, none, none, some .«非斷道», none, none, none⟩,
  ⟨562, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第二靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨563, some .«心所», some .«色界», none, some .«修所斷», some .«無覆無記», none, [.«品層»], some .«有漏», some .«第二靜慮繫», none, none, some .«思», none, none, none, none, none, none, none, none⟩,
  ⟨564, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第三靜慮繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨565, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第三靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨566, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第三靜慮繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨567, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第三靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨568, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第三靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨569, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第三靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨570, some .«心所», some .«色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«第三靜慮繫», none, none, some .«思», none, none, none, none, some .«斷道», none, none, none⟩,
  ⟨571, some .«心所», some .«色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«第三靜慮繫», none, none, some .«思», none, none, none, none, some .«非斷道», none, none, none⟩,
  ⟨572, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第三靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨573, some .«心所», some .«色界», none, some .«修所斷», some .«無覆無記», none, [.«品層»], some .«有漏», some .«第三靜慮繫», none, none, some .«思», none, none, none, none, none, none, none, none⟩,
  ⟨574, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第四靜慮繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨575, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第四靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨576, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第四靜慮繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨577, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第四靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨578, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第四靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨579, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第四靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨580, some .«心所», some .«色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«第四靜慮繫», none, none, some .«思», none, none, none, none, some .«斷道», none, none, none⟩,
  ⟨581, some .«心所», some .«色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«第四靜慮繫», none, none, some .«思», none, none, none, none, some .«非斷道», none, none, none⟩,
  ⟨582, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«第四靜慮繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨583, some .«心所», some .«色界», none, some .«修所斷», some .«無覆無記», none, [.«品層»], some .«有漏», some .«第四靜慮繫», none, none, some .«思», none, none, none, none, none, none, none, none⟩,
  ⟨584, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«空無邊處繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨585, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«空無邊處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨586, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«空無邊處繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨587, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«空無邊處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨588, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«空無邊處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨589, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«空無邊處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨590, some .«心所», some .«無色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«空無邊處繫», none, none, some .«思», none, none, none, none, some .«斷道», none, none, none⟩,
  ⟨591, some .«心所», some .«無色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«空無邊處繫», none, none, some .«思», none, none, none, none, some .«非斷道», none, none, none⟩,
  ⟨592, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«空無邊處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨593, some .«心所», some .«無色界», none, some .«修所斷», some .«無覆無記», none, [.«品層»], some .«有漏», some .«空無邊處繫», none, none, some .«思», none, none, none, none, none, none, none, none⟩,
  ⟨594, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«識無邊處繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨595, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«識無邊處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨596, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«識無邊處繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨597, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«識無邊處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨598, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«識無邊處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨599, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«識無邊處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨600, some .«心所», some .«無色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«識無邊處繫», none, none, some .«思», none, none, none, none, some .«斷道», none, none, none⟩,
  ⟨601, some .«心所», some .«無色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«識無邊處繫», none, none, some .«思», none, none, none, none, some .«非斷道», none, none, none⟩,
  ⟨602, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«識無邊處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨603, some .«心所», some .«無色界», none, some .«修所斷», some .«無覆無記», none, [.«品層»], some .«有漏», some .«識無邊處繫», none, none, some .«思», none, none, none, none, none, none, none, none⟩,
  ⟨604, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«無所有處繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨605, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«無所有處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨606, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«無所有處繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨607, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«無所有處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨608, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«無所有處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨609, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«無所有處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨610, some .«心所», some .«無色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«無所有處繫», none, none, some .«思», none, none, none, none, some .«斷道», none, none, none⟩,
  ⟨611, some .«心所», some .«無色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«無所有處繫», none, none, some .«思», none, none, none, none, some .«非斷道», none, none, none⟩,
  ⟨612, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«無所有處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨613, some .«心所», some .«無色界», none, some .«修所斷», some .«無覆無記», none, [.«品層»], some .«有漏», some .«無所有處繫», none, none, some .«思», none, none, none, none, none, none, none, none⟩,
  ⟨614, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«非想非非想處繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨615, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«非想非非想處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨616, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«非想非非想處繫», none, none, some .«思», none, none, none, some .«遍行品», none, none, none, none⟩,
  ⟨617, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«非想非非想處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨618, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«非想非非想處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨619, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«非想非非想處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨620, some .«心所», some .«無色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«非想非非想處繫», none, none, some .«思», none, none, none, none, some .«斷道», none, none, none⟩,
  ⟨621, some .«心所», some .«無色界», none, some .«修所斷», some .«善», none, [.«品層»], some .«有漏», some .«非想非非想處繫», none, none, some .«思», none, none, none, none, some .«非斷道», none, none, none⟩,
  ⟨622, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», none, [.«品層»], some .«有漏», some .«非想非非想處繫», none, none, some .«思», none, none, none, some .«非遍行品», none, none, none, none⟩,
  ⟨623, some .«心所», some .«無色界», none, some .«修所斷», some .«無覆無記», none, [.«品層»], some .«有漏», some .«非想非非想處繫», none, none, some .«思», none, none, none, none, none, none, none, none⟩
]

/-- 型表：無漏品（27 個型） -/
def «無漏品群» : List «型» := [
  ⟨624, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«斷道», some .«無漏未至», none, none⟩,
  ⟨625, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏未至», none, none⟩,
  ⟨626, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«無學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏未至», none, none⟩,
  ⟨627, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«斷道», some .«無漏靜慮中間», none, none⟩,
  ⟨628, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏靜慮中間», none, none⟩,
  ⟨629, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«無學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏靜慮中間», none, none⟩,
  ⟨630, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«斷道», some .«無漏初靜慮», none, none⟩,
  ⟨631, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏初靜慮», none, none⟩,
  ⟨632, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«無學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏初靜慮», none, none⟩,
  ⟨633, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«斷道», some .«無漏第二靜慮», none, none⟩,
  ⟨634, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏第二靜慮», none, none⟩,
  ⟨635, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«無學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏第二靜慮», none, none⟩,
  ⟨636, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«斷道», some .«無漏第三靜慮», none, none⟩,
  ⟨637, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏第三靜慮», none, none⟩,
  ⟨638, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«無學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏第三靜慮», none, none⟩,
  ⟨639, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«斷道», some .«無漏第四靜慮», none, none⟩,
  ⟨640, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏第四靜慮», none, none⟩,
  ⟨641, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«無學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏第四靜慮», none, none⟩,
  ⟨642, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«斷道», some .«無漏空無邊處», none, none⟩,
  ⟨643, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏空無邊處», none, none⟩,
  ⟨644, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«無學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏空無邊處», none, none⟩,
  ⟨645, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«斷道», some .«無漏識無邊處», none, none⟩,
  ⟨646, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏識無邊處», none, none⟩,
  ⟨647, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«無學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏識無邊處», none, none⟩,
  ⟨648, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«斷道», some .«無漏無所有處», none, none⟩,
  ⟨649, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏無所有處», none, none⟩,
  ⟨650, some .«心所», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», some .«無學法», none, some .«思», none, none, none, none, some .«非斷道», some .«無漏無所有處», none, none⟩
]

/-- 型表：擇滅型（1 個型） -/
def «擇滅型群» : List «型» := [
  ⟨651, some .«無為», none, none, some .«非所斷», some .«善», none, [.«品層»], some .«無漏», some .«不繫», none, none, none, none, none, none, none, none, none, some .«擇滅», none⟩
]

/-- 型表：世（3 個型） -/
def «世群» : List «型» := [
  ⟨652, none, none, none, none, none, none, [.«世層»], none, none, none, none, none, none, none, none, none, none, none, none, some .«過去»⟩,
  ⟨653, none, none, none, none, none, none, [.«世層»], none, none, none, none, none, none, none, none, none, none, none, none, some .«現在»⟩,
  ⟨654, none, none, none, none, none, none, [.«世層»], none, none, none, none, none, none, none, none, none, none, none, none, some .«未來»⟩
]

def «全型» : List «型» := «界層有漏心群» ++ «地層有漏心群» ++ «無漏心群» ++ «隨眠群» ++ «掉舉群» ++ «第三勝處群» ++ «有漏品群» ++ «無漏品群» ++ «擇滅型群» ++ «世群»

def «繫不繫級» : Option Kosa.Lib.«繫不繫值» → Nat
  | some .«欲界繫» => 1
  | some .«初靜慮繫» => 2
  | some .«第二靜慮繫» => 3
  | some .«第三靜慮繫» => 4
  | some .«第四靜慮繫» => 5
  | some .«空無邊處繫» => 6
  | some .«識無邊處繫» => 7
  | some .«無所有處繫» => 8
  | some .«非想非非想處繫» => 9
  | _ => 0
def «地上於» (a b : «型») : Bool := («繫不繫級» b.«繫不繫» != 0) && Nat.blt («繫不繫級» b.«繫不繫») («繫不繫級» a.«繫不繫»)
def «地次下» (a b : «型») : Bool := («繫不繫級» b.«繫不繫» != 0) && («繫不繫級» a.«繫不繫» == «繫不繫級» b.«繫不繫» + 1)

def «三世級» : Option Kosa.Lib.«三世值» → Nat
  | some .«過去» => 1
  | some .«現在» => 2
  | some .«未來» => 3
  | _ => 0
def «世後於» (a b : «型») : Bool := («三世級» b.«三世» != 0) && Nat.blt («三世級» b.«三世») («三世級» a.«三世»)

/-! ## 定義（Bool） -/

def «五見» (t : «型») : Bool := ((t.«見種» == some .«身見») || (t.«見種» == some .«邊見») || (t.«見種» == some .«邪見») || (t.«見種» == some .«見取») || (t.«見種» == some .«戒禁取»))
def «惑» (t : «型») : Bool := ((t.«心所自性» == some .«貪») || (t.«心所自性» == some .«瞋») || (t.«心所自性» == some .«慢») || (t.«心所自性» == some .«疑») || (t.«心所自性» == some .«癡») || («五見» t))
def «色界善心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«色界») && (t.«性» == some .«善»))
def «學心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«學無學» == some .«學法»))
def «欲界善心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«欲界») && (t.«性» == some .«善»))
def «欲界心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«欲界»))
def «色界有覆心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«色界») && (t.«性» == some .«有覆無記»))
def «無色界有覆心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«無色界») && (t.«性» == some .«有覆無記»))
def «無學心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«學無學» == some .«無學法»))
def «染» (t : «型») : Bool := ((t.«性» == some .«不善») || (t.«性» == some .«有覆無記»))
def «欲界染心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«欲界») && («染» t))
def «欲界無覆心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«欲界») && (t.«性» == some .«無覆無記»))
def «色界心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«色界»))
def «無色界善心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«無色界») && (t.«性» == some .«善»))
def «色界無覆心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«色界») && (t.«性» == some .«無覆無記»))
def «無色界心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«無色界»))
def «無色界無覆心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«無色界») && (t.«性» == some .«無覆無記»))
def «有漏心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«有漏無漏» == some .«有漏»))
def «無漏心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«有漏無漏» == some .«無漏»))
def «有為» (t : «型») : Bool := (!(t.«法類» == some .«無為»))
def «道諦» (t : «型») : Bool := ((t.«有漏無漏» == some .«無漏») && («有為» t))
def «上二界» (t : «型») : Bool := ((t.«界» == some .«色界») || (t.«界» == some .«無色界»))
def «欲界地» (t : «型») : Bool := (t.«繫不繫» == some .«欲界繫»)
def «初靜慮地» (t : «型») : Bool := ((t.«繫不繫» == some .«初靜慮繫») || (t.«依地» == some .«無漏未至») || (t.«依地» == some .«無漏靜慮中間») || (t.«依地» == some .«無漏初靜慮»))
def «第二靜慮地» (t : «型») : Bool := ((t.«繫不繫» == some .«第二靜慮繫») || (t.«依地» == some .«無漏第二靜慮»))
def «第三靜慮地» (t : «型») : Bool := ((t.«繫不繫» == some .«第三靜慮繫») || (t.«依地» == some .«無漏第三靜慮»))
def «第四靜慮地» (t : «型») : Bool := ((t.«繫不繫» == some .«第四靜慮繫») || (t.«依地» == some .«無漏第四靜慮»))
def «空無邊處地» (t : «型») : Bool := ((t.«繫不繫» == some .«空無邊處繫») || (t.«依地» == some .«無漏空無邊處»))
def «識無邊處地» (t : «型») : Bool := ((t.«繫不繫» == some .«識無邊處繫») || (t.«依地» == some .«無漏識無邊處»))
def «無所有處地» (t : «型») : Bool := ((t.«繫不繫» == some .«無所有處繫») || (t.«依地» == some .«無漏無所有處»))
def «非想非非想處地» (t : «型») : Bool := (t.«繫不繫» == some .«非想非非想處繫»)
def «有記» (t : «型») : Bool := ((t.«性» == some .«善») || (t.«性» == some .«不善»))
def «欲界不善心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«欲界») && (t.«性» == some .«不善»))
def «欲界有覆心» (t : «型») : Bool := ((t.«法類» == some .«心») && (t.«界» == some .«欲界») && (t.«性» == some .«有覆無記»))
def «第三順上分結» (t : «型») : Bool := ((t.«心所自性» == some .«掉舉») && («上二界» t) && (t.«斷非斷» == some .«修所斷») && (t.«所屬» == some .«聖者相續»))
def «欲貪» (t : «型») : Bool := ((t.«心所自性» == some .«貪») && (t.«界» == some .«欲界»))
def «順下分結» (t : «型») : Bool := ((«欲貪» t) || (t.«心所自性» == some .«瞋») || (t.«見種» == some .«身見») || (t.«見種» == some .«戒禁取») || (t.«心所自性» == some .«疑»))
def «上分結種» (t : «型») : Bool := ((t.«心所自性» == some .«貪») || (t.«心所自性» == some .«掉舉») || (t.«心所自性» == some .«慢») || (t.«心所自性» == some .«癡»))
def «順上分結» (t : «型») : Bool := ((«上分結種» t) && («上二界» t) && (t.«斷非斷» == some .«修所斷») && (t.«所屬» == some .«聖者相續»))
def «色貪» (t : «型») : Bool := ((t.«心所自性» == some .«貪») && (t.«界» == some .«色界»))
def «無色貪» (t : «型») : Bool := ((t.«心所自性» == some .«貪») && (t.«界» == some .«無色界»))
def «無色界繫» (t : «型») : Bool := ((t.«繫不繫» == some .«空無邊處繫») || (t.«繫不繫» == some .«識無邊處繫») || (t.«繫不繫» == some .«無所有處繫») || (t.«繫不繫» == some .«非想非非想處繫»))
def «二定以上» (t : «型») : Bool := ((t.«繫不繫» == some .«第二靜慮繫») || (t.«繫不繫» == some .«第三靜慮繫») || (t.«繫不繫» == some .«第四靜慮繫») || («無色界繫» t))
def «無尋無伺隨眠» (t : «型») : Bool := ((«惑» t) && («二定以上» t))
def «表色» (t : «型») : Bool := (false || false)
def «色業» (t : «型») : Bool := ((«表色» t) || false)
def «意業» (t : «型») : Bool := (t.«心所自性» == some .«思»)
def «業» (t : «型») : Bool := ((«色業» t) || («意業» t))
def «無記» (t : «型») : Bool := ((t.«性» == some .«有覆無記») || (t.«性» == some .«無覆無記»))
def «非學非無學» (t : «型») : Bool := ((!(t.«學無學» == some .«學法»)) && (!(t.«學無學» == some .«無學法»)))

/-- 【型・相應】隨眠、掉舉與同地、同部、同性、同相續之心相應 -/
def «相應・1» (x y : «型») : Bool := (((«惑» x) || (x.«心所自性» == some .«掉舉»)) && (y.«法類» == some .«心») && (x.«層次».contains .«地層») && (y.«層次».contains .«地層») && (x.«繫不繫» == y.«繫不繫») && (x.«斷非斷» == y.«斷非斷») && (x.«見諦» == y.«見諦») && (x.«性» == y.«性») && (x.«所屬» == y.«所屬»))

/-- 關係「相應」：1 條生成條目之並（閉世界）。 -/
def «相應» (a b : «型») : Bool := «相應・1» a b

/-- 【型・續一】等無間只在一個相續之內 -/
def «可續・1» (x y : «型») : Bool := ((x.«層次».contains .«界層») && (y.«層次».contains .«界層») && (x.«法類» == some .«心») && (y.«法類» == some .«心») && (x.«所屬» == y.«所屬»))

/-- 【型・續二】異生由世第一法無間入見道，成聖者 -/
def «可續・2» (x y : «型») : Bool := ((x.«層次».contains .«界層») && (x.«所屬» == some .«異生相續») && («色界善心» x) && («學心» y))

/-- 關係「可續」：2 條生成條目之並（閉世界）。 -/
def «可續» (a b : «型») : Bool := «可續・1» a b || «可續・2» a b

/-- 【型・無間一】欲界善心生九心 -/
def «等無間生・1» (x y : «型») : Bool := ((x.«層次».contains .«界層») && (y.«層次».contains .«界層») && («可續» x y) && («欲界善心» x) && ((«欲界心» y) || («色界善心» y) || («色界有覆心» y) || («無色界有覆心» y) || («學心» y) || («無學心» y)))

/-- 【型・無間二】欲界不善、有覆心各生四心 -/
def «等無間生・2» (x y : «型») : Bool := ((x.«層次».contains .«界層») && (y.«層次».contains .«界層») && («可續» x y) && («欲界染心» x) && («欲界心» y))

/-- 【型・無間三】欲界無覆心生七心 -/
def «等無間生・3» (x y : «型») : Bool := ((x.«層次».contains .«界層») && (y.«層次».contains .«界層») && («可續» x y) && («欲界無覆心» x) && ((«欲界心» y) || («色界善心» y) || («色界有覆心» y) || («無色界有覆心» y)))

/-- 【型・無間四】色界善心生十一心 -/
def «等無間生・4» (x y : «型») : Bool := ((x.«層次».contains .«界層») && (y.«層次».contains .«界層») && («可續» x y) && («色界善心» x) && ((«欲界善心» y) || («欲界無覆心» y) || ((x.«所屬» == some .«異生相續») && («欲界染心» y)) || («色界心» y) || («無色界善心» y) || («無色界有覆心» y) || («學心» y) || («無學心» y)))

/-- 【型・無間五】色界有覆心生六心 -/
def «等無間生・5» (x y : «型») : Bool := ((x.«層次».contains .«界層») && (y.«層次».contains .«界層») && («可續» x y) && («色界有覆心» x) && ((«欲界善心» y) || ((x.«所屬» == some .«異生相續») && («欲界染心» y)) || («色界心» y)))

/-- 【型・無間六】色界無覆心生六心 -/
def «等無間生・6» (x y : «型») : Bool := ((x.«層次».contains .«界層») && (y.«層次».contains .«界層») && («可續» x y) && («色界無覆心» x) && ((«色界心» y) || («無色界有覆心» y) || ((x.«所屬» == some .«異生相續») && («欲界染心» y))))

/-- 【型・無間七】無色界善心生九心 -/
def «等無間生・7» (x y : «型») : Bool := ((x.«層次».contains .«界層») && (y.«層次».contains .«界層») && («可續» x y) && («無色界善心» x) && ((«色界善心» y) || ((x.«所屬» == some .«異生相續») && ((«欲界染心» y) || («色界有覆心» y))) || («無色界心» y) || («學心» y) || («無學心» y)))

/-- 【型・無間八】無色界有覆心生七心 -/
def «等無間生・8» (x y : «型») : Bool := ((x.«層次».contains .«界層») && (y.«層次».contains .«界層») && («可續» x y) && («無色界有覆心» x) && ((«色界善心» y) || ((x.«所屬» == some .«異生相續») && ((«欲界染心» y) || («色界有覆心» y))) || («無色界心» y)))

/-- 【型・無間九】無色界無覆心生六心 -/
def «等無間生・9» (x y : «型») : Bool := ((x.«層次».contains .«界層») && (y.«層次».contains .«界層») && («可續» x y) && («無色界無覆心» x) && ((«無色界心» y) || ((x.«所屬» == some .«異生相續») && ((«欲界染心» y) || («色界有覆心» y)))))

/-- 【型・無間十】學心生五心 -/
def «等無間生・10» (x y : «型») : Bool := ((x.«層次».contains .«界層») && (y.«層次».contains .«界層») && («可續» x y) && («學心» x) && ((«欲界善心» y) || («色界善心» y) || («無色界善心» y) || («學心» y) || («無學心» y)))

/-- 【型・無間十一】無學心生四心 -/
def «等無間生・11» (x y : «型») : Bool := ((x.«層次».contains .«界層») && (y.«層次».contains .«界層») && («可續» x y) && («無學心» x) && ((«欲界善心» y) || («色界善心» y) || («無色界善心» y) || («無學心» y)))

/-- 關係「等無間生」：11 條生成條目之並（閉世界）。 -/
def «等無間生» (a b : «型») : Bool := «等無間生・1» a b || «等無間生・2» a b || «等無間生・3» a b || «等無間生・4» a b || «等無間生・5» a b || «等無間生・6» a b || «等無間生・7» a b || «等無間生・8» a b || «等無間生・9» a b || «等無間生・10» a b || «等無間生・11» a b

/-- 【型・同型一】地層之心在界層上的對應型 -/
def «同型・1» (x y : «型») : Bool := ((x.«層次».contains .«地層») && («有漏心» x) && (y.«層次».contains .«界層») && («有漏心» y) && (x.«界» == y.«界») && (x.«斷非斷» == y.«斷非斷») && (x.«見諦» == y.«見諦») && (x.«性» == y.«性») && (x.«所屬» == y.«所屬»))

/-- 【型・同型二】無漏心兩層共用 -/
def «同型・2» (x y : «型») : Bool := ((«無漏心» x) && («無漏心» y) && (x.«學無學» == y.«學無學») && (x.«智品» == y.«智品»))

/-- 關係「同型」：2 條生成條目之並（閉世界）。 -/
def «同型» (a b : «型») : Bool := «同型・1» a b || «同型・2» a b

/-- 【型・緣一】遍行緣自地五部 -/
def «所緣・1» (x y : «型») : Bool := ((x.«層次».contains .«地層») && («有漏心» x) && («染» x) && ((x.«見諦» == some .«見苦所斷») || (x.«見諦» == some .«見集所斷»)) && (y.«層次».contains .«地層») && (y.«有漏無漏» == some .«有漏») && (x.«繫不繫» == y.«繫不繫»))

/-- 【型・緣二】九上緣 -/
def «所緣・2» (x y : «型») : Bool := ((x.«層次».contains .«地層») && («有漏心» x) && («染» x) && ((x.«見諦» == some .«見苦所斷») || (x.«見諦» == some .«見集所斷»)) && (y.«層次».contains .«地層») && (y.«有漏無漏» == some .«有漏») && («地上於» y x))

/-- 【型・緣三】非遍行之有漏緣惑緣自地自部 -/
def «所緣・3» (x y : «型») : Bool := ((x.«層次».contains .«地層») && («有漏心» x) && («染» x) && (y.«層次».contains .«地層») && (y.«有漏無漏» == some .«有漏») && (x.«繫不繫» == y.«繫不繫») && (x.«斷非斷» == y.«斷非斷») && (x.«見諦» == y.«見諦»))

/-- 【型・緣四】見道所斷之無漏緣惑緣道 -/
def «所緣・4» (x y : «型») : Bool := ((x.«層次».contains .«地層») && («有漏心» x) && (x.«見諦» == some .«見道所斷») && («道諦» y) && (y.«層次».contains .«地層») && (((x.«界» == some .«欲界») && (y.«智品» == some .«法智品»)) || ((«上二界» x) && (y.«智品» == some .«類智品»))))

/-- 【型・緣五】欲界善心容緣一切法 -/
def «所緣・5» (x y : «型») : Bool := ((x.«層次».contains .«地層») && («欲界善心» x) && (y.«層次».contains .«地層»))

/-- 【型・緣六】色界淨定遍緣 -/
def «所緣・6» (x y : «型») : Bool := ((x.«層次».contains .«地層») && («色界善心» x) && (y.«層次».contains .«地層»))

/-- 【型・緣七】無色根本善不緣下地有漏 -/
def «所緣・7» (x y : «型») : Bool := ((x.«層次».contains .«地層») && («無色界善心» x) && (y.«層次».contains .«地層») && (((y.«有漏無漏» == some .«有漏») && ((x.«繫不繫» == y.«繫不繫») || («地上於» y x))) || (y.«有漏無漏» == some .«無漏»)))

/-- 【型・緣八】無色近分緣次下地 -/
def «所緣・8» (x y : «型») : Bool := ((x.«層次».contains .«地層») && («無色界善心» x) && (y.«有漏無漏» == some .«有漏») && («地次下» x y))

/-- 【型・緣九】無覆無記心緣自地有漏 -/
def «所緣・9» (x y : «型») : Bool := ((x.«層次».contains .«地層») && («有漏心» x) && (x.«性» == some .«無覆無記») && (y.«層次».contains .«地層») && (y.«有漏無漏» == some .«有漏») && (x.«繫不繫» == y.«繫不繫»))

/-- 【型・緣十】法智品緣欲界、類智品緣上界、道智緣道 -/
def «所緣・10» (x y : «型») : Bool := ((«無漏心» x) && (y.«層次».contains .«地層») && (((x.«智品» == some .«法智品») && (y.«界» == some .«欲界»)) || ((x.«智品» == some .«類智品») && («上二界» y)) || («道諦» y)))

/-- 關係「所緣」：10 條生成條目之並（閉世界）。 -/
def «所緣» (a b : «型») : Bool := «所緣・1» a b || «所緣・2» a b || «所緣・3» a b || «所緣・4» a b || «所緣・5» a b || «所緣・6» a b || «所緣・7» a b || «所緣・8» a b || «所緣・9» a b || «所緣・10» a b

/-- 【型・緣緣】緣緣識 -/
def «緣緣・1» (x z : «型») : Bool := (((«地層有漏心群» ++ «無漏心群»).any (fun y => («所緣» x y) && (y.«法類» == some .«心») && («所緣» y z))))

/-- 關係「緣緣」：1 條生成條目之並（閉世界）。 -/
def «緣緣» (a b : «型») : Bool := «緣緣・1» a b

/-- 【型・增一】遍行隨眠於自地一切有漏法隨增 -/
def «所緣隨增・1» (x y : «型») : Bool := ((x.«隨眠所緣» == some .«遍行類») && (y.«層次».contains .«地層») && (y.«有漏無漏» == some .«有漏») && (x.«繫不繫» == y.«繫不繫»))

/-- 【型・增二】非遍行之有漏緣惑於自地自部法隨增 -/
def «所緣隨增・2» (x y : «型») : Bool := ((x.«隨眠所緣» == some .«自部有漏緣類») && (y.«層次».contains .«地層») && (y.«有漏無漏» == some .«有漏») && (x.«繫不繫» == y.«繫不繫») && (x.«斷非斷» == y.«斷非斷») && (x.«見諦» == y.«見諦»))

/-- 關係「所緣隨增」：2 條生成條目之並（閉世界）。 -/
def «所緣隨增» (a b : «型») : Bool := «所緣隨增・1» a b || «所緣隨增・2» a b

/-- 【型・增三】相應隨增 -/
def «相應隨增・1» (x y : «型») : Bool := ((«惑» x) && («相應» x y))

/-- 關係「相應隨增」：1 條生成條目之並（閉世界）。 -/
def «相應隨增» (a b : «型») : Bool := «相應隨增・1» a b

/-- 【型・增四】隨增有二：所緣隨增 -/
def «隨增・1» (x y : «型») : Bool := ((«所緣隨增» x y))

/-- 【型・增五】隨增有二：相應隨增 -/
def «隨增・2» (x y : «型») : Bool := ((«相應隨增» x y))

/-- 關係「隨增」：2 條生成條目之並（閉世界）。 -/
def «隨增» (a b : «型») : Bool := «隨增・1» a b || «隨增・2» a b

/-- 【型・世一】t 不在 s 之前 -/
def «世不前・1» (s t : «型») : Bool := ((s.«層次».contains .«世層») && (t.«層次».contains .«世層») && ((s.«號» == t.«號») || («世後於» t s)))

/-- 關係「世不前」：1 條生成條目之並（閉世界）。 -/
def «世不前» (a b : «型») : Bool := «世不前・1» a b

/-- 【型・世二】t 容在 s 之後 -/
def «世後・1» (s t : «型») : Bool := ((s.«層次».contains .«世層») && (t.«層次».contains .«世層») && ((«世後於» t s) || ((s.«號» == t.«號») && (!(s.«三世» == some .«現在»)))))

/-- 關係「世後」：1 條生成條目之並（閉世界）。 -/
def «世後» (a b : «型») : Bool := «世後・1» a b

/-- 【型・心王一】有漏之思所在心品之心，在界層上的型 -/
def «心王・1» (x u : «型») : Bool := ((x.«層次».contains .«品層») && (x.«心所自性» == some .«思») && (x.«有漏無漏» == some .«有漏») && (u.«層次».contains .«界層») && («有漏心» u) && (x.«界» == u.«界») && (x.«斷非斷» == u.«斷非斷») && (x.«見諦» == u.«見諦») && (x.«性» == u.«性»))

/-- 【型・心王二】無漏之思所在心品之心：學心或無學心 -/
def «心王・2» (x u : «型») : Bool := ((x.«層次».contains .«品層») && (x.«心所自性» == some .«思») && (x.«有漏無漏» == some .«無漏») && («無漏心» u) && (x.«學無學» == u.«學無學»))

/-- 關係「心王」：2 條生成條目之並（閉世界）。 -/
def «心王» (a b : «型») : Bool := «心王・1» a b || «心王・2» a b

/-- 【型・同地】同屬九地中的一地 -/
def «同地・1» (x y : «型») : Bool := ((x.«層次».contains .«品層») && (y.«層次».contains .«品層») && (((«欲界地» x) && («欲界地» y)) || ((«初靜慮地» x) && («初靜慮地» y)) || ((«第二靜慮地» x) && («第二靜慮地» y)) || ((«第三靜慮地» x) && («第三靜慮地» y)) || ((«第四靜慮地» x) && («第四靜慮地» y)) || ((«空無邊處地» x) && («空無邊處地» y)) || ((«識無邊處地» x) && («識無邊處地» y)) || ((«無所有處地» x) && («無所有處地» y)) || ((«非想非非想處地» x) && («非想非非想處地» y))))

/-- 關係「同地」：1 條生成條目之並（閉世界）。 -/
def «同地» (a b : «型») : Bool := «同地・1» a b

/-- 【型・因同類一】有漏法：自部、自地、相似之前生法，為同類因 -/
def «同類因・1» (x y : «型») : Bool := ((x.«層次».contains .«品層») && (y.«層次».contains .«品層») && (x.«心所自性» == some .«思») && (x.«有漏無漏» == some .«有漏») && (y.«有漏無漏» == some .«有漏») && (x.«繫不繫» == y.«繫不繫») && (x.«斷非斷» == y.«斷非斷») && (x.«見諦» == y.«見諦») && (((x.«性» == some .«善») && (y.«性» == some .«善»)) || ((«染» x) && («染» y)) || ((x.«性» == some .«無覆無記») && (y.«性» == some .«無覆無記»))))

/-- 【型・因同類二】無漏道：九地展轉，唯以等、勝為果 -/
def «同類因・2» (x y : «型») : Bool := ((x.«層次».contains .«品層») && (y.«層次».contains .«品層») && (x.«心所自性» == some .«思») && (x.«有漏無漏» == some .«無漏») && (y.«有漏無漏» == some .«無漏») && («有為» y) && ((x.«學無學» == some .«學法») || (y.«學無學» == some .«無學法»)))

/-- 關係「同類因」：2 條生成條目之並（閉世界）。 -/
def «同類因» (a b : «型») : Bool := «同類因・1» a b || «同類因・2» a b

/-- 【型・因遍行】遍行品是同地一切染污法的遍行因 -/
def «遍行因・1» (x y : «型») : Bool := ((x.«層次».contains .«品層») && (y.«層次».contains .«品層») && (x.«心所自性» == some .«思») && (x.«遍行分別» == some .«遍行品») && («染» y) && (x.«繫不繫» == y.«繫不繫»))

/-- 關係「遍行因」：1 條生成條目之並（閉世界）。 -/
def «遍行因» (a b : «型») : Bool := «遍行因・1» a b

/-- 【型・因異熟】有漏的善、不善，為自地無覆無記之異熟因 -/
def «異熟因・1» (x y : «型») : Bool := ((x.«層次».contains .«品層») && (y.«層次».contains .«品層») && (x.«心所自性» == some .«思») && (x.«有漏無漏» == some .«有漏») && («有記» x) && (y.«有漏無漏» == some .«有漏») && (y.«性» == some .«無覆無記») && (x.«繫不繫» == y.«繫不繫»))

/-- 關係「異熟因」：1 條生成條目之並（閉世界）。 -/
def «異熟因» (a b : «型») : Bool := «異熟因・1» a b

/-- 【型・果異熟】異熟因所生是異熟果 -/
def «異熟果・1» (x y : «型») : Bool := ((«異熟因» x y))

/-- 關係「異熟果」：1 條生成條目之並（閉世界）。 -/
def «異熟果» (a b : «型») : Bool := «異熟果・1» a b

/-- 【型・果等流一】同類因所生是等流果 -/
def «等流果・1» (x y : «型») : Bool := ((«同類因» x y))

/-- 【型・果等流二】遍行因所生是等流果 -/
def «等流果・2» (x y : «型») : Bool := ((«遍行因» x y))

/-- 關係「等流果」：2 條生成條目之並（閉世界）。 -/
def «等流果» (a b : «型») : Bool := «等流果・1» a b || «等流果・2» a b

/-- 【型・因俱有】俱有因：與思俱生之心、心所及其諸相，互為俱有因 -/
def «俱有因・1» (x y : «型») : Bool := ((x.«層次».contains .«品層») && (x.«心所自性» == some .«思») && (y.«層次».contains .«品層») && (x.«號» == y.«號»))

/-- 關係「俱有因」：1 條生成條目之並（閉世界）。 -/
def «俱有因» (a b : «型») : Bool := «俱有因・1» a b

/-- 【型・因相應】相應因：同依之心、心所 -/
def «相應因・1» (x y : «型») : Bool := ((x.«層次».contains .«品層») && (x.«心所自性» == some .«思») && (y.«層次».contains .«品層») && (x.«號» == y.«號»))

/-- 關係「相應因」：1 條生成條目之並（閉世界）。 -/
def «相應因» (a b : «型») : Bool := «相應因・1» a b

/-- 【型・因能作】能作因：除自，一切法是一切法之能作因 -/
def «能作因・1» (x y : «型») : Bool := ((x.«層次».contains .«品層») && (y.«層次».contains .«品層»))

/-- 關係「能作因」：1 條生成條目之並（閉世界）。 -/
def «能作因» (a b : «型») : Bool := «能作因・1» a b

/-- 【型・緣因緣一】因緣是五因（除能作因） -/
def «因緣・1» (x y : «型») : Bool := ((«俱有因» x y))

/-- 【型・緣因緣二】凡 x、y：同類因(x，y) ⇒ 因緣(x，y) -/
def «因緣・2» (x y : «型») : Bool := ((«同類因» x y))

/-- 【型・緣因緣三】凡 x、y：相應因(x，y) ⇒ 因緣(x，y) -/
def «因緣・3» (x y : «型») : Bool := ((«相應因» x y))

/-- 【型・緣因緣四】凡 x、y：遍行因(x，y) ⇒ 因緣(x，y) -/
def «因緣・4» (x y : «型») : Bool := ((«遍行因» x y))

/-- 【型・緣因緣五】凡 x、y：異熟因(x，y) ⇒ 因緣(x，y) -/
def «因緣・5» (x y : «型») : Bool := ((«異熟因» x y))

/-- 關係「因緣」：5 條生成條目之並（閉世界）。 -/
def «因緣» (a b : «型») : Bool := «因緣・1» a b || «因緣・2» a b || «因緣・3» a b || «因緣・4» a b || «因緣・5» a b

/-- 【型・緣等無間】等無間緣：取十二心無間相生 -/
def «等無間緣・1» (x y : «型») : Bool := ((x.«層次».contains .«品層») && (y.«層次».contains .«品層») && ((«界層有漏心群» ++ «無漏心群»).any (fun u => (u.«層次».contains .«界層») && («心王» x u) && ((«界層有漏心群» ++ «無漏心群»).any (fun v => (v.«層次».contains .«界層») && («心王» y v) && («等無間生» u v))))))

/-- 關係「等無間緣」：1 條生成條目之並（閉世界）。 -/
def «等無間緣» (a b : «型») : Bool := «等無間緣・1» a b

/-- 【型・緣增上】增上緣即能作因 -/
def «增上緣・1» (x y : «型») : Bool := ((«能作因» x y))

/-- 關係「增上緣」：1 條生成條目之並（閉世界）。 -/
def «增上緣» (a b : «型») : Bool := «增上緣・1» a b

/-- 【型・士用俱生一】俱生士用：俱有因所生 -/
def «俱生士用・1» (x y : «型») : Bool := ((«俱有因» x y))

/-- 【型・士用俱生二】俱生士用：相應因所生 -/
def «俱生士用・2» (x y : «型») : Bool := ((«相應因» x y))

/-- 關係「俱生士用」：2 條生成條目之並（閉世界）。 -/
def «俱生士用» (a b : «型») : Bool := «俱生士用・1» a b || «俱生士用・2» a b

/-- 【型・士用無間】無間士用：等無間緣所生 -/
def «無間士用・1» (x y : «型») : Bool := ((«等無間緣» x y))

/-- 關係「無間士用」：1 條生成條目之並（閉世界）。 -/
def «無間士用» (a b : «型») : Bool := «無間士用・1» a b

/-- 【型・士用不生】不生士用：斷道所證之擇滅 -/
def «不生士用・1» (x y : «型») : Bool := ((x.«心所自性» == some .«思») && (x.«斷道分別» == some .«斷道») && (y.«無為自性» == some .«擇滅»))

/-- 關係「不生士用」：1 條生成條目之並（閉世界）。 -/
def «不生士用» (a b : «型») : Bool := «不生士用・1» a b

/-- 【型・果士用一】士用果有四：俱生、無間、隔越、不生（隔越士用未立） -/
def «士用果・1» (x y : «型») : Bool := ((«俱生士用» x y))

/-- 【型・果士用二】凡 x、y：無間士用(x，y) ⇒ 士用果(x，y) -/
def «士用果・2» (x y : «型») : Bool := ((«無間士用» x y))

/-- 【型・果士用三】凡 x、y：不生士用(x，y) ⇒ 士用果(x，y) -/
def «士用果・3» (x y : «型») : Bool := ((«不生士用» x y))

/-- 關係「士用果」：3 條生成條目之並（閉世界）。 -/
def «士用果» (a b : «型») : Bool := «士用果・1» a b || «士用果・2» a b || «士用果・3» a b

/-- 【型・果增上】能作因所生是增上果；無為不生果，也不是果 -/
def «增上果・1» (x y : «型») : Bool := ((«能作因» x y) && («有為» x) && («有為» y))

/-- 關係「增上果」：1 條生成條目之並（閉世界）。 -/
def «增上果» (a b : «型») : Bool := «增上果・1» a b

/-- 【型・果離繫】斷道所證之擇滅是離繫果 -/
def «離繫果・1» (x y : «型») : Bool := ((x.«心所自性» == some .«思») && (x.«斷道分別» == some .«斷道») && (y.«無為自性» == some .«擇滅»))

/-- 關係「離繫果」：1 條生成條目之並（閉世界）。 -/
def «離繫果» (a b : «型») : Bool := «離繫果・1» a b

/-- 【型・世異熟】異熟果在因後，不同時 -/
def «異熟世・1» (s t : «型») : Bool := ((«世後» s t))

/-- 關係「異熟世」：1 條生成條目之並（閉世界）。 -/
def «異熟世» (a b : «型») : Bool := «異熟世・1» a b

/-- 【型・世等流】同類、遍行因唯過去、現在；等流果在因後 -/
def «等流世・1» (s t : «型») : Bool := ((«世後» s t) && (!(s.«三世» == some .«未來»)))

/-- 關係「等流世」：1 條生成條目之並（閉世界）。 -/
def «等流世» (a b : «型») : Bool := «等流世・1» a b

/-- 【型・世士用一】俱生士用同時，通三世 -/
def «士用世・1» (s t : «型») : Bool := ((s.«層次».contains .«世層») && (s.«號» == t.«號»))

/-- 【型・世士用二】無間士用：等無間緣是已生之心心所 -/
def «士用世・2» (s t : «型») : Bool := ((«世後» s t) && (!(s.«三世» == some .«未來»)))

/-- 關係「士用世」：2 條生成條目之並（閉世界）。 -/
def «士用世» (a b : «型») : Bool := «士用世・1» a b || «士用世・2» a b

/-- 【型・世增上】果不在因前 -/
def «增上世・1» (s t : «型») : Bool := ((«世不前» s t))

/-- 關係「增上世」：1 條生成條目之並（閉世界）。 -/
def «增上世» (a b : «型») : Bool := «增上世・1» a b

/-- 關係「離繫世」：沒有生成條目（閉世界：空）。 -/
def «離繫世» (_a _b : «型») : Bool := false

def «部之» (t : «型») : Option «部» :=
  if t.«有漏無漏» == some .«無漏» then some .«無漏» else
  match t.«界», t.«見諦», t.«斷非斷» with
  | some .«欲界», some .«見苦所斷», _ => some .«欲界見苦所斷»
  | some .«欲界», some .«見集所斷», _ => some .«欲界見集所斷»
  | some .«欲界», some .«見滅所斷», _ => some .«欲界見滅所斷»
  | some .«欲界», some .«見道所斷», _ => some .«欲界見道所斷»
  | some .«欲界», _, some .«修所斷» => some .«欲界修所斷»
  | some .«色界», some .«見苦所斷», _ => some .«色界見苦所斷»
  | some .«色界», some .«見集所斷», _ => some .«色界見集所斷»
  | some .«色界», some .«見滅所斷», _ => some .«色界見滅所斷»
  | some .«色界», some .«見道所斷», _ => some .«色界見道所斷»
  | some .«色界», _, some .«修所斷» => some .«色界修所斷»
  | some .«無色界», some .«見苦所斷», _ => some .«無色界見苦所斷»
  | some .«無色界», some .«見集所斷», _ => some .«無色界見集所斷»
  | some .«無色界», some .«見滅所斷», _ => some .«無色界見滅所斷»
  | some .«無色界», some .«見道所斷», _ => some .«無色界見道所斷»
  | some .«無色界», _, some .«修所斷» => some .«無色界修所斷»
  | _, _, _ => none

def «十二心之» (t : «型») : Option «十二心值» :=
  if t.«法類» != some .«心» then none else
  match t.«學無學», t.«界», t.«性» with
  | some .«學法», _, _ => some .«學心»
  | some .«無學法», _, _ => some .«無學心»
  | _, some .«欲界», some .«善» => some .«欲界善心»
  | _, some .«欲界», some .«不善» => some .«欲界不善心»
  | _, some .«欲界», some .«有覆無記» => some .«欲界有覆心»
  | _, some .«欲界», some .«無覆無記» => some .«欲界無覆心»
  | _, some .«色界», some .«善» => some .«色界善心»
  | _, some .«色界», some .«有覆無記» => some .«色界有覆心»
  | _, some .«色界», some .«無覆無記» => some .«色界無覆心»
  | _, some .«無色界», some .«善» => some .«無色界善心»
  | _, some .«無色界», some .«有覆無記» => some .«無色界有覆心»
  | _, some .«無色界», some .«無覆無記» => some .«無色界無覆心»
  | _, _, _ => none

def «五部之» (t : «型») : Option «五部值» :=
  match t.«見諦», t.«斷非斷» with
  | some .«見苦所斷», _ => some .«見苦»
  | some .«見集所斷», _ => some .«見集»
  | some .«見滅所斷», _ => some .«見滅»
  | some .«見道所斷», _ => some .«見道»
  | _, some .«修所斷» => some .«修»
  | _, _ => none

def «十隨眠之» (t : «型») : Option «十隨眠值» :=
  match t.«心所自性», t.«見種» with
  | some .«貪», _ => some .«貪»
  | some .«瞋», _ => some .«瞋»
  | some .«慢», _ => some .«慢»
  | some .«癡», _ => some .«癡»
  | some .«疑», _ => some .«疑»
  | _, some .«身見» => some .«身見»
  | _, some .«邊見» => some .«邊見»
  | _, some .«邪見» => some .«邪見»
  | _, some .«見取» => some .«見取»
  | _, some .«戒禁取» => some .«戒禁取»
  | _, _ => none

def «隨眠鍵» (t : «型») : Option («五部值» × «十隨眠值») :=
  match «五部之» t, «十隨眠之» t with
  | some a, some b => some (a, b)
  | _, _ => none

def «部集» (l : List «型») : List «部» := (l.filterMap «部之»).eraseDups
def «同集» {α : Type} [BEq α] (a b : List α) : Bool := a.all (b.contains ·) && b.all (a.contains ·)
def «取列» (l : List Nat) : List «型» := l.filterMap (fun i => «全型».find? (fun t => t.«號» == i))
def «心域» : List «型» := «界層有漏心群» ++ «地層有漏心群» ++ «無漏心群»

end Kosa.Xing
