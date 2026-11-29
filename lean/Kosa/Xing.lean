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

/-- 型層之門：層次（界層、地層） -/
inductive «層次值» where
  | «界層» | «地層»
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
  deriving DecidableEq, Repr

/-- 型表：界層有漏心（31 個型） -/
def «界層有漏心群» : List «型» := [
  ⟨0, some .«心», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨1, some .«心», some .«欲界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨2, some .«心», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨3, some .«心», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨4, some .«心», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨5, some .«心», some .«欲界», none, some .«修所斷», some .«善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨6, some .«心», some .«欲界», none, some .«修所斷», some .«善», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨7, some .«心», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨8, some .«心», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨9, some .«心», some .«欲界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨10, some .«心», some .«欲界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨11, some .«心», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨12, some .«心», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨13, some .«心», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨14, some .«心», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨15, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨16, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨17, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨18, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨19, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨20, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨21, some .«心», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨22, some .«心», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨23, some .«心», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨24, some .«心», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨25, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨26, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨27, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨28, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨29, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩,
  ⟨30, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«界層»], some .«有漏», none, none, none, none, none, none, none⟩
]

/-- 型表：地層有漏心（91 個型） -/
def «地層有漏心群» : List «型» := [
  ⟨31, some .«心», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none⟩,
  ⟨32, some .«心», some .«欲界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none⟩,
  ⟨33, some .«心», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none⟩,
  ⟨34, some .«心», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none⟩,
  ⟨35, some .«心», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none⟩,
  ⟨36, some .«心», some .«欲界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none⟩,
  ⟨37, some .«心», some .«欲界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none⟩,
  ⟨38, some .«心», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none⟩,
  ⟨39, some .«心», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none⟩,
  ⟨40, some .«心», some .«欲界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none⟩,
  ⟨41, some .«心», some .«欲界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, none, none, none, none⟩,
  ⟨42, some .«心», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none⟩,
  ⟨43, some .«心», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none⟩,
  ⟨44, some .«心», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none⟩,
  ⟨45, some .«心», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none⟩,
  ⟨46, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none⟩,
  ⟨47, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none⟩,
  ⟨48, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none⟩,
  ⟨49, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none⟩,
  ⟨50, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none⟩,
  ⟨51, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, none, none, none, none⟩,
  ⟨52, some .«心», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none⟩,
  ⟨53, some .«心», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none⟩,
  ⟨54, some .«心», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none⟩,
  ⟨55, some .«心», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none⟩,
  ⟨56, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none⟩,
  ⟨57, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none⟩,
  ⟨58, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none⟩,
  ⟨59, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none⟩,
  ⟨60, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none⟩,
  ⟨61, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, none, none, none, none⟩,
  ⟨62, some .«心», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none⟩,
  ⟨63, some .«心», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none⟩,
  ⟨64, some .«心», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none⟩,
  ⟨65, some .«心», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none⟩,
  ⟨66, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none⟩,
  ⟨67, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none⟩,
  ⟨68, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none⟩,
  ⟨69, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none⟩,
  ⟨70, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none⟩,
  ⟨71, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, none, none, none, none⟩,
  ⟨72, some .«心», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none⟩,
  ⟨73, some .«心», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none⟩,
  ⟨74, some .«心», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none⟩,
  ⟨75, some .«心», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none⟩,
  ⟨76, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none⟩,
  ⟨77, some .«心», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none⟩,
  ⟨78, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none⟩,
  ⟨79, some .«心», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none⟩,
  ⟨80, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none⟩,
  ⟨81, some .«心», some .«色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, none, none, none, none⟩,
  ⟨82, some .«心», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none⟩,
  ⟨83, some .«心», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none⟩,
  ⟨84, some .«心», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none⟩,
  ⟨85, some .«心», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none⟩,
  ⟨86, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none⟩,
  ⟨87, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none⟩,
  ⟨88, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none⟩,
  ⟨89, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none⟩,
  ⟨90, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none⟩,
  ⟨91, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, none, none, none, none⟩,
  ⟨92, some .«心», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none⟩,
  ⟨93, some .«心», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none⟩,
  ⟨94, some .«心», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none⟩,
  ⟨95, some .«心», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none⟩,
  ⟨96, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none⟩,
  ⟨97, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none⟩,
  ⟨98, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none⟩,
  ⟨99, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none⟩,
  ⟨100, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none⟩,
  ⟨101, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, none, none, none, none⟩,
  ⟨102, some .«心», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none⟩,
  ⟨103, some .«心», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none⟩,
  ⟨104, some .«心», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none⟩,
  ⟨105, some .«心», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none⟩,
  ⟨106, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none⟩,
  ⟨107, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none⟩,
  ⟨108, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none⟩,
  ⟨109, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none⟩,
  ⟨110, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none⟩,
  ⟨111, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, none, none, none, none⟩,
  ⟨112, some .«心», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none⟩,
  ⟨113, some .«心», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none⟩,
  ⟨114, some .«心», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none⟩,
  ⟨115, some .«心», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none⟩,
  ⟨116, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none⟩,
  ⟨117, some .«心», some .«無色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none⟩,
  ⟨118, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none⟩,
  ⟨119, some .«心», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none⟩,
  ⟨120, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none⟩,
  ⟨121, some .«心», some .«無色界», none, some .«修所斷», some .«無覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, none, none, none, none⟩
]

/-- 型表：無漏心（4 個型） -/
def «無漏心群» : List «型» := [
  ⟨122, some .«心», none, none, some .«非所斷», some .«善», some .«聖者相續», [.«界層», .«地層»], some .«無漏», some .«不繫», some .«學法», some .«法智品», none, none, none, none⟩,
  ⟨123, some .«心», none, none, some .«非所斷», some .«善», some .«聖者相續», [.«界層», .«地層»], some .«無漏», some .«不繫», some .«學法», some .«類智品», none, none, none, none⟩,
  ⟨124, some .«心», none, none, some .«非所斷», some .«善», some .«聖者相續», [.«界層», .«地層»], some .«無漏», some .«不繫», some .«無學法», some .«法智品», none, none, none, none⟩,
  ⟨125, some .«心», none, none, some .«非所斷», some .«善», some .«聖者相續», [.«界層», .«地層»], some .«無漏», some .«不繫», some .«無學法», some .«類智品», none, none, none, none⟩
]

/-- 型表：隨眠（349 個型） -/
def «隨眠群» : List «型» := [
  ⟨126, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨127, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨128, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨129, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨130, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨131, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨132, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨133, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨134, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨135, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨136, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨137, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨138, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨139, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨140, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨141, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨142, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨143, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨144, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨145, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨146, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨147, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨148, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨149, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨150, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨151, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨152, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨153, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨154, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨155, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨156, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨157, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨158, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨159, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨160, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨161, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨162, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨163, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨164, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨165, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨166, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨167, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨168, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨169, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨170, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨171, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨172, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨173, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨174, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨175, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨176, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨177, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨178, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨179, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«貪», some .«自部有漏緣類», none, none⟩,
  ⟨180, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«瞋», some .«自部有漏緣類», none, none⟩,
  ⟨181, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«瞋», some .«自部有漏緣類», none, none⟩,
  ⟨182, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«瞋», some .«自部有漏緣類», none, none⟩,
  ⟨183, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«瞋», some .«自部有漏緣類», none, none⟩,
  ⟨184, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«瞋», some .«自部有漏緣類», none, none⟩,
  ⟨185, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«瞋», some .«自部有漏緣類», none, none⟩,
  ⟨186, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨187, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨188, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨189, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨190, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨191, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨192, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨193, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨194, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨195, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨196, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨197, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨198, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨199, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨200, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨201, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨202, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨203, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨204, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨205, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨206, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨207, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨208, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨209, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨210, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨211, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨212, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨213, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨214, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨215, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨216, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨217, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨218, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨219, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨220, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨221, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨222, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨223, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨224, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨225, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨226, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨227, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨228, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨229, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨230, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨231, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨232, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨233, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨234, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨235, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨236, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨237, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨238, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨239, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慢», some .«自部有漏緣類», none, none⟩,
  ⟨240, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨241, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨242, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨243, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨244, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨245, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨246, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨247, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨248, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨249, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨250, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨251, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨252, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨253, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨254, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨255, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨256, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨257, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨258, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨259, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨260, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨261, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨262, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨263, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨264, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨265, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨266, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨267, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨268, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨269, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨270, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨271, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨272, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨273, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«疑», some .«遍行類», none, none⟩,
  ⟨274, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨275, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«疑», some .«無漏緣類», none, none⟩,
  ⟨276, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨277, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨278, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨279, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨280, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨281, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨282, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨283, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨284, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨285, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨286, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨287, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨288, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨289, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨290, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨291, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨292, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨293, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨294, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨295, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨296, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨297, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨298, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨299, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨300, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨301, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨302, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨303, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨304, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨305, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨306, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨307, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨308, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨309, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨310, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨311, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨312, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨313, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨314, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨315, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨316, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨317, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨318, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨319, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨320, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨321, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨322, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨323, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨324, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨325, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨326, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨327, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨328, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨329, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨330, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨331, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨332, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨333, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨334, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨335, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨336, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨337, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨338, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨339, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨340, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨341, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨342, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨343, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨344, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨345, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨346, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨347, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨348, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨349, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨350, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨351, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨352, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨353, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨354, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨355, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨356, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨357, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨358, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨359, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«遍行類», none, none⟩,
  ⟨360, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨361, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨362, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨363, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨364, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«無漏緣類», none, none⟩,
  ⟨365, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨366, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«癡», some .«自部有漏緣類», none, none⟩,
  ⟨367, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«身見», none⟩,
  ⟨368, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«身見», none⟩,
  ⟨369, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«身見», none⟩,
  ⟨370, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«身見», none⟩,
  ⟨371, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«身見», none⟩,
  ⟨372, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«身見», none⟩,
  ⟨373, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«身見», none⟩,
  ⟨374, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«身見», none⟩,
  ⟨375, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«身見», none⟩,
  ⟨376, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«邊見», none⟩,
  ⟨377, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«邊見», none⟩,
  ⟨378, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«邊見», none⟩,
  ⟨379, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«邊見», none⟩,
  ⟨380, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«邊見», none⟩,
  ⟨381, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«邊見», none⟩,
  ⟨382, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«邊見», none⟩,
  ⟨383, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«邊見», none⟩,
  ⟨384, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«邊見», none⟩,
  ⟨385, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨386, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨387, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨388, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨389, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨390, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨391, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨392, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨393, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨394, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨395, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨396, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨397, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨398, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨399, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨400, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨401, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨402, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨403, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨404, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨405, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨406, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨407, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨408, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨409, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨410, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨411, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨412, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨413, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨414, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨415, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨416, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨417, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨418, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«邪見», none⟩,
  ⟨419, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨420, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«無漏緣類», some .«邪見», none⟩,
  ⟨421, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨422, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨423, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨424, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨425, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨426, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨427, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨428, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨429, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨430, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨431, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨432, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨433, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨434, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨435, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨436, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨437, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨438, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨439, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨440, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨441, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨442, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨443, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨444, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨445, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨446, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨447, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨448, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨449, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨450, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨451, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨452, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨453, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨454, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«見取», none⟩,
  ⟨455, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨456, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«自部有漏緣類», some .«見取», none⟩,
  ⟨457, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none⟩,
  ⟨458, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none⟩,
  ⟨459, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none⟩,
  ⟨460, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none⟩,
  ⟨461, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none⟩,
  ⟨462, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none⟩,
  ⟨463, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none⟩,
  ⟨464, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none⟩,
  ⟨465, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none⟩,
  ⟨466, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none⟩,
  ⟨467, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none⟩,
  ⟨468, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none⟩,
  ⟨469, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none⟩,
  ⟨470, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none⟩,
  ⟨471, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none⟩,
  ⟨472, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none⟩,
  ⟨473, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«遍行類», some .«戒禁取», none⟩,
  ⟨474, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«慧», some .«自部有漏緣類», some .«戒禁取», none⟩
]

/-- 型表：掉舉（55 個型） -/
def «掉舉群» : List «型» := [
  ⟨475, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨476, some .«心所», some .«欲界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨477, some .«心所», some .«欲界», some .«見集所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨478, some .«心所», some .«欲界», some .«見滅所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨479, some .«心所», some .«欲界», some .«見道所斷», some .«見所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨480, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«異生相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨481, some .«心所», some .«欲界», none, some .«修所斷», some .«不善», some .«聖者相續», [.«地層»], some .«有漏», some .«欲界繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨482, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨483, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨484, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨485, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨486, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨487, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨488, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨489, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨490, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨491, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨492, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨493, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨494, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨495, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨496, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨497, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨498, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨499, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第三靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨500, some .«心所», some .«色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨501, some .«心所», some .«色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨502, some .«心所», some .«色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨503, some .«心所», some .«色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨504, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨505, some .«心所», some .«色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«第四靜慮繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨506, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨507, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨508, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨509, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨510, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨511, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«空無邊處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨512, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨513, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨514, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨515, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨516, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨517, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«識無邊處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨518, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨519, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨520, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨521, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨522, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨523, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«無所有處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨524, some .«心所», some .«無色界», some .«見苦所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨525, some .«心所», some .«無色界», some .«見集所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨526, some .«心所», some .«無色界», some .«見滅所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨527, some .«心所», some .«無色界», some .«見道所斷», some .«見所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨528, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«異生相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«掉舉», none, none, none⟩,
  ⟨529, some .«心所», some .«無色界», none, some .«修所斷», some .«有覆無記», some .«聖者相續», [.«地層»], some .«有漏», some .«非想非非想處繫», none, none, some .«掉舉», none, none, none⟩
]

/-- 型表：第三勝處（4 個型） -/
def «第三勝處群» : List «型» := [
  ⟨530, some .«心所», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«無貪», none, none, some .«第三勝處»⟩,
  ⟨531, some .«心所», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«初靜慮繫», none, none, some .«無貪», none, none, some .«第三勝處»⟩,
  ⟨532, some .«心所», some .«色界», none, some .«修所斷», some .«善», some .«異生相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«無貪», none, none, some .«第三勝處»⟩,
  ⟨533, some .«心所», some .«色界», none, some .«修所斷», some .«善», some .«聖者相續», [.«地層»], some .«有漏», some .«第二靜慮繫», none, none, some .«無貪», none, none, some .«第三勝處»⟩
]

def «全型» : List «型» := «界層有漏心群» ++ «地層有漏心群» ++ «無漏心群» ++ «隨眠群» ++ «掉舉群» ++ «第三勝處群»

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
def «緣緣・1» (x z : «型») : Bool := ((«界層有漏心群» ++ «地層有漏心群» ++ «無漏心群»).any (fun y => ((«所緣» x y) && (y.«法類» == some .«心») && («所緣» y z))))

/-- 關係「緣緣」：1 條生成條目之並（閉世界）。 -/
def «緣緣» (a b : «型») : Bool := «緣緣・1» a b

/-- 【型・增一】遍行隨眠於自地一切有漏法隨增 -/
def «隨增・1» (x y : «型») : Bool := ((x.«隨眠所緣» == some .«遍行類») && (y.«層次».contains .«地層») && (y.«有漏無漏» == some .«有漏») && (x.«繫不繫» == y.«繫不繫»))

/-- 【型・增二】非遍行之有漏緣惑於自地自部法隨增 -/
def «隨增・2» (x y : «型») : Bool := ((x.«隨眠所緣» == some .«自部有漏緣類») && (y.«層次».contains .«地層») && (y.«有漏無漏» == some .«有漏») && (x.«繫不繫» == y.«繫不繫») && (x.«斷非斷» == y.«斷非斷») && (x.«見諦» == y.«見諦»))

/-- 【型・增三】相應隨增 -/
def «隨增・3» (x y : «型») : Bool := ((«惑» x) && («相應» x y))

/-- 關係「隨增」：3 條生成條目之並（閉世界）。 -/
def «隨增» (a b : «型») : Bool := «隨增・1» a b || «隨增・2» a b || «隨增・3» a b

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

/-! ## 一、頌的數目：十二心各生幾心、從幾心生 -/

/-- 【型・計一】計〔界、性、學無學〕等無間生 自 欲界善心：9 -/
theorem «型・計一» : (((«界層有漏心群» ++ «無漏心群»).filter (fun w => («界層有漏心群» ++ «無漏心群»).any (fun u => «欲界善心» u && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 9 := by decide +kernel

/-- 【型・計二】計〔界、性、學無學〕等無間生 至 欲界善心：8 -/
theorem «型・計二» : (((«界層有漏心群» ++ «無漏心群»).filter (fun u => («界層有漏心群» ++ «無漏心群»).any (fun w => «欲界善心» w && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 8 := by decide +kernel

/-- 【型・計三】計〔界、性、學無學〕等無間生 自 欲界不善心：4 -/
theorem «型・計三» : (((«界層有漏心群» ++ «無漏心群»).filter (fun w => («界層有漏心群» ++ «無漏心群»).any (fun u => «欲界不善心» u && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 4 := by decide +kernel

/-- 【型・計四】計〔界、性、學無學〕等無間生 至 欲界不善心：10 -/
theorem «型・計四» : (((«界層有漏心群» ++ «無漏心群»).filter (fun u => («界層有漏心群» ++ «無漏心群»).any (fun w => «欲界不善心» w && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 10 := by decide +kernel

/-- 【型・計五】計〔界、性、學無學〕等無間生 自 欲界有覆心：4 -/
theorem «型・計五» : (((«界層有漏心群» ++ «無漏心群»).filter (fun w => («界層有漏心群» ++ «無漏心群»).any (fun u => «欲界有覆心» u && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 4 := by decide +kernel

/-- 【型・計六】計〔界、性、學無學〕等無間生 至 欲界有覆心：10 -/
theorem «型・計六» : (((«界層有漏心群» ++ «無漏心群»).filter (fun u => («界層有漏心群» ++ «無漏心群»).any (fun w => «欲界有覆心» w && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 10 := by decide +kernel

/-- 【型・計七】計〔界、性、學無學〕等無間生 自 欲界無覆心：7 -/
theorem «型・計七» : (((«界層有漏心群» ++ «無漏心群»).filter (fun w => («界層有漏心群» ++ «無漏心群»).any (fun u => «欲界無覆心» u && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 7 := by decide +kernel

/-- 【型・計八】計〔界、性、學無學〕等無間生 至 欲界無覆心：5 -/
theorem «型・計八» : (((«界層有漏心群» ++ «無漏心群»).filter (fun u => («界層有漏心群» ++ «無漏心群»).any (fun w => «欲界無覆心» w && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 5 := by decide +kernel

/-- 【型・計九】計〔界、性、學無學〕等無間生 自 色界善心：11 -/
theorem «型・計九» : (((«界層有漏心群» ++ «無漏心群»).filter (fun w => («界層有漏心群» ++ «無漏心群»).any (fun u => «色界善心» u && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 11 := by decide +kernel

/-- 【型・計十】計〔界、性、學無學〕等無間生 至 色界善心：9 -/
theorem «型・計十» : (((«界層有漏心群» ++ «無漏心群»).filter (fun u => («界層有漏心群» ++ «無漏心群»).any (fun w => «色界善心» w && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 9 := by decide +kernel

/-- 【型・計十一】計〔界、性、學無學〕等無間生 自 色界有覆心：6 -/
theorem «型・計十一» : (((«界層有漏心群» ++ «無漏心群»).filter (fun w => («界層有漏心群» ++ «無漏心群»).any (fun u => «色界有覆心» u && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 6 := by decide +kernel

/-- 【型・計十二】計〔界、性、學無學〕等無間生 至 色界有覆心：8 -/
theorem «型・計十二» : (((«界層有漏心群» ++ «無漏心群»).filter (fun u => («界層有漏心群» ++ «無漏心群»).any (fun w => «色界有覆心» w && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 8 := by decide +kernel

/-- 【型・計十三】計〔界、性、學無學〕等無間生 自 色界無覆心：6 -/
theorem «型・計十三» : (((«界層有漏心群» ++ «無漏心群»).filter (fun w => («界層有漏心群» ++ «無漏心群»).any (fun u => «色界無覆心» u && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 6 := by decide +kernel

/-- 【型・計十四】計〔界、性、學無學〕等無間生 至 色界無覆心：3 -/
theorem «型・計十四» : (((«界層有漏心群» ++ «無漏心群»).filter (fun u => («界層有漏心群» ++ «無漏心群»).any (fun w => «色界無覆心» w && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 3 := by decide +kernel

/-- 【型・計十五】計〔界、性、學無學〕等無間生 自 無色界善心：9 -/
theorem «型・計十五» : (((«界層有漏心群» ++ «無漏心群»).filter (fun w => («界層有漏心群» ++ «無漏心群»).any (fun u => «無色界善心» u && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 9 := by decide +kernel

/-- 【型・計十六】計〔界、性、學無學〕等無間生 至 無色界善心：6 -/
theorem «型・計十六» : (((«界層有漏心群» ++ «無漏心群»).filter (fun u => («界層有漏心群» ++ «無漏心群»).any (fun w => «無色界善心» w && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 6 := by decide +kernel

/-- 【型・計十七】計〔界、性、學無學〕等無間生 自 無色界有覆心：7 -/
theorem «型・計十七» : (((«界層有漏心群» ++ «無漏心群»).filter (fun w => («界層有漏心群» ++ «無漏心群»).any (fun u => «無色界有覆心» u && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 7 := by decide +kernel

/-- 【型・計十八】計〔界、性、學無學〕等無間生 至 無色界有覆心：7 -/
theorem «型・計十八» : (((«界層有漏心群» ++ «無漏心群»).filter (fun u => («界層有漏心群» ++ «無漏心群»).any (fun w => «無色界有覆心» w && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 7 := by decide +kernel

/-- 【型・計十九】計〔界、性、學無學〕等無間生 自 無色界無覆心：6 -/
theorem «型・計十九» : (((«界層有漏心群» ++ «無漏心群»).filter (fun w => («界層有漏心群» ++ «無漏心群»).any (fun u => «無色界無覆心» u && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 6 := by decide +kernel

/-- 【型・計二十】計〔界、性、學無學〕等無間生 至 無色界無覆心：3 -/
theorem «型・計二十» : (((«界層有漏心群» ++ «無漏心群»).filter (fun u => («界層有漏心群» ++ «無漏心群»).any (fun w => «無色界無覆心» w && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 3 := by decide +kernel

/-- 【型・計二十一】計〔界、性、學無學〕等無間生 自 學心：5 -/
theorem «型・計二十一» : (((«界層有漏心群» ++ «無漏心群»).filter (fun w => («界層有漏心群» ++ «無漏心群»).any (fun u => «學心» u && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 5 := by decide +kernel

/-- 【型・計二十二】計〔界、性、學無學〕等無間生 至 學心：4 -/
theorem «型・計二十二» : (((«界層有漏心群» ++ «無漏心群»).filter (fun u => («界層有漏心群» ++ «無漏心群»).any (fun w => «學心» w && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 4 := by decide +kernel

/-- 【型・計二十三】計〔界、性、學無學〕等無間生 自 無學心：4 -/
theorem «型・計二十三» : (((«界層有漏心群» ++ «無漏心群»).filter (fun w => («界層有漏心群» ++ «無漏心群»).any (fun u => «無學心» u && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 4 := by decide +kernel

/-- 【型・計二十四】計〔界、性、學無學〕等無間生 至 無學心：5 -/
theorem «型・計二十四» : (((«界層有漏心群» ++ «無漏心群»).filter (fun u => («界層有漏心群» ++ «無漏心群»).any (fun w => «無學心» w && «等無間生» u w))).filterMap «十二心之»).eraseDups.length = 5 := by decide +kernel

/-- 【型・計九十八一】計〔界、斷非斷、見諦、心所自性、見種〕惑・欲界・見苦所斷：10 -/
theorem «型・計九十八一» : ((«全型».filter (fun t => ((«惑» t) && (t.«界» == some .«欲界») && (t.«見諦» == some .«見苦所斷»)))).map (fun t => (t.«界», t.«斷非斷», t.«見諦», t.«心所自性», t.«見種»))).eraseDups.length = 10 := by decide +kernel

/-- 【型・計九十八二】計〔界、斷非斷、見諦、心所自性、見種〕惑・欲界・見集所斷：7 -/
theorem «型・計九十八二» : ((«全型».filter (fun t => ((«惑» t) && (t.«界» == some .«欲界») && (t.«見諦» == some .«見集所斷»)))).map (fun t => (t.«界», t.«斷非斷», t.«見諦», t.«心所自性», t.«見種»))).eraseDups.length = 7 := by decide +kernel

/-- 【型・計九十八三】計〔界、斷非斷、見諦、心所自性、見種〕惑・欲界・見滅所斷：7 -/
theorem «型・計九十八三» : ((«全型».filter (fun t => ((«惑» t) && (t.«界» == some .«欲界») && (t.«見諦» == some .«見滅所斷»)))).map (fun t => (t.«界», t.«斷非斷», t.«見諦», t.«心所自性», t.«見種»))).eraseDups.length = 7 := by decide +kernel

/-- 【型・計九十八四】計〔界、斷非斷、見諦、心所自性、見種〕惑・欲界・見道所斷：8 -/
theorem «型・計九十八四» : ((«全型».filter (fun t => ((«惑» t) && (t.«界» == some .«欲界») && (t.«見諦» == some .«見道所斷»)))).map (fun t => (t.«界», t.«斷非斷», t.«見諦», t.«心所自性», t.«見種»))).eraseDups.length = 8 := by decide +kernel

/-- 【型・計九十八五】計〔界、斷非斷、見諦、心所自性、見種〕惑・欲界・修所斷：4 -/
theorem «型・計九十八五» : ((«全型».filter (fun t => ((«惑» t) && (t.«界» == some .«欲界») && (t.«斷非斷» == some .«修所斷»)))).map (fun t => (t.«界», t.«斷非斷», t.«見諦», t.«心所自性», t.«見種»))).eraseDups.length = 4 := by decide +kernel

/-- 【型・計九十八六】計〔界、斷非斷、見諦、心所自性、見種〕惑・色界：31 -/
theorem «型・計九十八六» : ((«全型».filter (fun t => ((«惑» t) && (t.«界» == some .«色界»)))).map (fun t => (t.«界», t.«斷非斷», t.«見諦», t.«心所自性», t.«見種»))).eraseDups.length = 31 := by decide +kernel

/-- 【型・計九十八七】計〔界、斷非斷、見諦、心所自性、見種〕惑・無色界：31 -/
theorem «型・計九十八七» : ((«全型».filter (fun t => ((«惑» t) && (t.«界» == some .«無色界»)))).map (fun t => (t.«界», t.«斷非斷», t.«見諦», t.«心所自性», t.«見種»))).eraseDups.length = 31 := by decide +kernel

/-- 【型・計九十八八】計〔界、斷非斷、見諦、心所自性、見種〕惑：98 -/
theorem «型・計九十八八» : ((«全型».filter (fun t => («惑» t))).map (fun t => (t.«界», t.«斷非斷», t.«見諦», t.«心所自性», t.«見種»))).eraseDups.length = 98 := by decide +kernel

/-! ## 二、能緣識頌：由所緣的基本規則推出 -/

/-- 【型・驗能緣一】欲界見苦、集、修所斷法，自界三色一，無漏識所行 -/
theorem «型・驗能緣一» : «同集» («部集» ((«界層有漏心群» ++ «地層有漏心群» ++ «無漏心群»).filter (fun x => ((«界層有漏心群» ++ «地層有漏心群» ++ «隨眠群» ++ «掉舉群»).any (fun y => ((«所緣» x y) && (x.«法類» == some .«心») && (y.«界» == some .«欲界») && ((y.«見諦» == some .«見苦所斷») || (y.«見諦» == some .«見集所斷») || (y.«斷非斷» == some .«修所斷»)))))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界修所斷», .«色界修所斷», .«無漏»] = true := by decide +kernel

/-- 【型・驗能緣二】色界見苦、集、修所斷法，自下各三，上一淨識境 -/
theorem «型・驗能緣二» : «同集» («部集» ((«界層有漏心群» ++ «地層有漏心群» ++ «無漏心群»).filter (fun x => ((«界層有漏心群» ++ «地層有漏心群» ++ «隨眠群» ++ «掉舉群» ++ «第三勝處群»).any (fun y => ((«所緣» x y) && (x.«法類» == some .«心») && (y.«界» == some .«色界») && ((y.«見諦» == some .«見苦所斷») || (y.«見諦» == some .«見集所斷») || (y.«斷非斷» == some .«修所斷»)))))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界修所斷», .«無色界修所斷», .«無漏»] = true := by decide +kernel

/-- 【型・驗能緣三】無色界見苦、集、修所斷法，三界各三淨識緣 -/
theorem «型・驗能緣三» : «同集» («部集» ((«界層有漏心群» ++ «地層有漏心群» ++ «無漏心群»).filter (fun x => ((«界層有漏心群» ++ «地層有漏心群» ++ «隨眠群» ++ «掉舉群»).any (fun y => ((«所緣» x y) && (x.«法類» == some .«心») && (y.«界» == some .«無色界») && ((y.«見諦» == some .«見苦所斷») || (y.«見諦» == some .«見集所斷») || (y.«斷非斷» == some .«修所斷»)))))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界修所斷», .«無漏»] = true := by decide +kernel

/-- 【型・驗能緣四】見滅道所斷，皆增自識行（以欲界見滅所斷為例） -/
theorem «型・驗能緣四» : «同集» («部集» ((«界層有漏心群» ++ «地層有漏心群» ++ «無漏心群»).filter (fun x => ((«界層有漏心群» ++ «地層有漏心群» ++ «隨眠群» ++ «掉舉群»).any (fun y => ((«所緣» x y) && (x.«法類» == some .«心») && (y.«界» == some .«欲界») && (y.«見諦» == some .«見滅所斷»))))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界修所斷», .«色界修所斷», .«無漏»] = true := by decide +kernel

/-- 【型・驗能緣五】無漏法（道）為三界見道、修所斷及無漏識所緣 -/
theorem «型・驗能緣五» : «同集» («部集» ((«界層有漏心群» ++ «地層有漏心群» ++ «無漏心群»).filter (fun x => ((«無漏心群»).any (fun y => ((«所緣» x y) && (x.«法類» == some .«心») && («道諦» y))))))) [.«欲界見道所斷», .«欲界修所斷», .«色界見道所斷», .«色界修所斷», .«無色界見道所斷», .«無色界修所斷», .«無漏»] = true := by decide +kernel

/-- 【型・驗九十八】欲界遍行唯在見苦、見集二部 -/
theorem «型・驗九十八» : «同集» («部集» ((«隨眠群»).filter (fun x => ((x.«隨眠所緣» == some .«遍行類») && («惑» x) && (x.«界» == some .«欲界»))))) [.«欲界見苦所斷», .«欲界見集所斷»] = true := by decide +kernel

/-- 【型・驗發智一】欲界三十六隨眠等無間生五心 -/
theorem «型・驗發智一» : «同集» («部集» ((«界層有漏心群» ++ «無漏心群»).filter (fun w => ((«隨眠群»).any (fun x => («全型».any (fun y => («全型».any (fun u => ((«惑» x) && (x.«界» == some .«欲界») && («相應» x y) && («同型» y u) && («等無間生» u w) && (w.«層次».contains .«界層»))))))))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷»] = true := by decide +kernel

/-- 【型・驗發智二】色界三十一隨眠等無間生十心 -/
theorem «型・驗發智二» : «同集» («部集» ((«界層有漏心群» ++ «無漏心群»).filter (fun w => ((«隨眠群»).any (fun x => («全型».any (fun y => («全型».any (fun u => ((«惑» x) && (x.«界» == some .«色界») && («相應» x y) && («同型» y u) && («等無間生» u w) && (w.«層次».contains .«界層»))))))))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷»] = true := by decide +kernel

/-- 【型・驗發智三】無色界三十一隨眠等無間生十五心 -/
theorem «型・驗發智三» : «同集» («部集» ((«界層有漏心群» ++ «無漏心群»).filter (fun w => ((«隨眠群»).any (fun x => («全型».any (fun y => («全型».any (fun u => ((«惑» x) && (x.«界» == some .«無色界») && («相應» x y) && («同型» y u) && («等無間生» u w) && (w.«層次».contains .«界層»))))))))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界見滅所斷», .«無色界見道所斷», .«無色界修所斷»] = true := by decide +kernel

/-- 【型・驗婆沙一】後四順上分結，緣識三界三部 -/
theorem «型・驗婆沙一» : «同集» («部集» ((«界層有漏心群» ++ «地層有漏心群» ++ «無漏心群»).filter (fun x => ((«掉舉群»).any (fun z => ((«第三順上分結» z) && («所緣» x z) && (x.«法類» == some .«心»))))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界修所斷», .«無漏»] = true := by decide +kernel

/-- 【型・驗婆沙三】初二靜慮有漏修所斷法（喜無量、初二解脫、前四勝處）之緣識：十六識中七識 -/
theorem «型・驗婆沙三» : «同集» («部集» ((«界層有漏心群» ++ «地層有漏心群» ++ «無漏心群»).filter (fun x => ((«第三勝處群»).any (fun z => ((z.«勝處種» == some .«第三勝處») && («所緣» x z) && (x.«法類» == some .«心»))))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界修所斷», .«無漏»] = true := by decide +kernel

/-- 【型・驗婆沙七】緣識，欲色界三部隨眠隨增 -/
theorem «型・驗婆沙七» : «同集» («部集» ((«隨眠群»).filter (fun x => ((«界層有漏心群» ++ «地層有漏心群» ++ «無漏心群»).any (fun y => ((«第三勝處群»).any (fun z => ((z.«勝處種» == some .«第三勝處») && («所緣» y z) && (y.«法類» == some .«心») && («隨增» x y) && («惑» x))))))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界修所斷»] = true := by decide +kernel

/-! ## 三、第一題：十五部心中，五下分結、五上分結各容等無間生幾心？ -/

/-- 與某結相應之心，其後容生的界層之心。 -/
def «結後心» (β : «型» → Bool) : List «型» := «界層有漏心群».filter (fun w =>
  («隨眠群» ++ «掉舉群»).any (fun x => β x && «地層有漏心群».any (fun y =>
    «相應» x y && «界層有漏心群».any (fun u => «同型» y u && «等無間生» u w))))

/-- 欲貪：容等無間生 5 心。 -/
theorem «第一題・欲貪» : «同集» («部集» («結後心» (fun t => ((«順下分結» t) && («欲貪» t))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷»] = true := by decide +kernel

/-- 瞋：容等無間生 5 心。 -/
theorem «第一題・瞋» : «同集» («部集» («結後心» (fun t => ((«順下分結» t) && (t.«心所自性» == some .«瞋»))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷»] = true := by decide +kernel

/-- 有身見：容等無間生 15 心。 -/
theorem «第一題・有身見» : «同集» («部集» («結後心» (fun t => ((«順下分結» t) && (t.«見種» == some .«身見»))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界見滅所斷», .«無色界見道所斷», .«無色界修所斷»] = true := by decide +kernel

/-- 戒禁取：容等無間生 15 心。 -/
theorem «第一題・戒禁取» : «同集» («部集» («結後心» (fun t => ((«順下分結» t) && (t.«見種» == some .«戒禁取»))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界見滅所斷», .«無色界見道所斷», .«無色界修所斷»] = true := by decide +kernel

/-- 疑：容等無間生 15 心。 -/
theorem «第一題・疑» : «同集» («部集» («結後心» (fun t => ((«順下分結» t) && (t.«心所自性» == some .«疑»))))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界見滅所斷», .«無色界見道所斷», .«無色界修所斷»] = true := by decide +kernel

/-- 色貪：容等無間生 2 心。 -/
theorem «第一題・色貪» : «同集» («部集» («結後心» (fun t => ((«順上分結» t) && («色貪» t))))) [.«欲界修所斷», .«色界修所斷»] = true := by decide +kernel

/-- 無色貪：容等無間生 2 心。 -/
theorem «第一題・無色貪» : «同集» («部集» («結後心» (fun t => ((«順上分結» t) && («無色貪» t))))) [.«色界修所斷», .«無色界修所斷»] = true := by decide +kernel

/-- 掉舉：容等無間生 3 心。 -/
theorem «第一題・掉舉» : «同集» («部集» («結後心» (fun t => ((«順上分結» t) && (t.«心所自性» == some .«掉舉»))))) [.«欲界修所斷», .«色界修所斷», .«無色界修所斷»] = true := by decide +kernel

/-- 慢：容等無間生 3 心。 -/
theorem «第一題・慢» : «同集» («部集» («結後心» (fun t => ((«順上分結» t) && (t.«心所自性» == some .«慢»))))) [.«欲界修所斷», .«色界修所斷», .«無色界修所斷»] = true := by decide +kernel

/-- 無明：容等無間生 3 心。 -/
theorem «第一題・無明» : «同集» («部集» («結後心» (fun t => ((«順上分結» t) && (t.«心所自性» == some .«癡»))))) [.«欲界修所斷», .«色界修所斷», .«無色界修所斷»] = true := by decide +kernel

/-! ## 四、第二題：第三順上分結緣緣識是幾心，各容等無間生幾心？ -/

def «第三順上分結列» : List «型» := «掉舉群».filter «第三順上分結»
def «緣識列» : List «型» := «心域».filter (fun x => «第三順上分結列».any (fun z => «所緣» x z))
def «緣緣識列» : List «型» := «心域».filter (fun x => «第三順上分結列».any (fun z => «緣緣» x z))

theorem «第二題・緣識» : «同集» («部集» «緣識列») [.«欲界見苦所斷», .«欲界見集所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界修所斷», .«無漏»] = true := by decide +kernel

/-- 緣緣識列：先算一次（以型的編號列出）。 -/
theorem «第二題・緣緣識列» : «緣緣識列» = «取列» [31, 32, 33, 36, 37, 38, 39, 40, 41, 42, 43, 45, 46, 47, 48, 49, 50, 51, 52, 53, 55, 56, 57, 58, 59, 60, 61, 62, 63, 65, 66, 67, 68, 69, 70, 71, 72, 73, 75, 76, 77, 78, 79, 80, 81, 82, 83, 85, 86, 87, 88, 89, 90, 91, 92, 93, 95, 96, 97, 98, 99, 100, 101, 102, 103, 105, 106, 107, 108, 109, 110, 111, 112, 113, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125] := by decide +kernel

/-- 【型・驗婆沙二】亦即此條：後四順上分結，緣緣識欲界三部、色無色四部。 -/
theorem «第二題・緣緣識» : «同集» («部集» «緣緣識列») [.«欲界見苦所斷», .«欲界見集所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見道所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界見道所斷», .«無色界修所斷», .«無漏»] = true := by
  rw [«第二題・緣緣識列»]; decide +kernel

/-- 一組心之後容生的界層之心。 -/
def «後心» (l : List «型») : List «型» := «界層有漏心群».filter (fun w =>
  l.any (fun x => «界層有漏心群».any (fun u => «同型» x u && «等無間生» u w)))

/-- 緣緣識中的欲界見苦所斷心，容等無間生 5 心。 -/
theorem «第二題・欲界見苦所斷» : «同集» («部集» («後心» («緣緣識列».filter (fun x => «部之» x == some .«欲界見苦所斷»)))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷»] = true := by
  rw [«第二題・緣緣識列»]; decide +kernel

/-- 緣緣識中的欲界見集所斷心，容等無間生 5 心。 -/
theorem «第二題・欲界見集所斷» : «同集» («部集» («後心» («緣緣識列».filter (fun x => «部之» x == some .«欲界見集所斷»)))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷»] = true := by
  rw [«第二題・緣緣識列»]; decide +kernel

/-- 緣緣識中的欲界修所斷心，容等無間生 15 心。 -/
theorem «第二題・欲界修所斷» : «同集» («部集» («後心» («緣緣識列».filter (fun x => «部之» x == some .«欲界修所斷»)))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界見滅所斷», .«無色界見道所斷», .«無色界修所斷»] = true := by
  rw [«第二題・緣緣識列»]; decide +kernel

/-- 緣緣識中的色界見苦所斷心，容等無間生 10 心。 -/
theorem «第二題・色界見苦所斷» : «同集» («部集» («後心» («緣緣識列».filter (fun x => «部之» x == some .«色界見苦所斷»)))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷»] = true := by
  rw [«第二題・緣緣識列»]; decide +kernel

/-- 緣緣識中的色界見集所斷心，容等無間生 10 心。 -/
theorem «第二題・色界見集所斷» : «同集» («部集» («後心» («緣緣識列».filter (fun x => «部之» x == some .«色界見集所斷»)))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷»] = true := by
  rw [«第二題・緣緣識列»]; decide +kernel

/-- 緣緣識中的色界見道所斷心，容等無間生 10 心。 -/
theorem «第二題・色界見道所斷» : «同集» («部集» («後心» («緣緣識列».filter (fun x => «部之» x == some .«色界見道所斷»)))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷»] = true := by
  rw [«第二題・緣緣識列»]; decide +kernel

/-- 緣緣識中的色界修所斷心，容等無間生 15 心。 -/
theorem «第二題・色界修所斷» : «同集» («部集» («後心» («緣緣識列».filter (fun x => «部之» x == some .«色界修所斷»)))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界見滅所斷», .«無色界見道所斷», .«無色界修所斷»] = true := by
  rw [«第二題・緣緣識列»]; decide +kernel

/-- 緣緣識中的無色界見苦所斷心，容等無間生 15 心。 -/
theorem «第二題・無色界見苦所斷» : «同集» («部集» («後心» («緣緣識列».filter (fun x => «部之» x == some .«無色界見苦所斷»)))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界見滅所斷», .«無色界見道所斷», .«無色界修所斷»] = true := by
  rw [«第二題・緣緣識列»]; decide +kernel

/-- 緣緣識中的無色界見集所斷心，容等無間生 15 心。 -/
theorem «第二題・無色界見集所斷» : «同集» («部集» («後心» («緣緣識列».filter (fun x => «部之» x == some .«無色界見集所斷»)))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界見滅所斷», .«無色界見道所斷», .«無色界修所斷»] = true := by
  rw [«第二題・緣緣識列»]; decide +kernel

/-- 緣緣識中的無色界見道所斷心，容等無間生 15 心。 -/
theorem «第二題・無色界見道所斷» : «同集» («部集» («後心» («緣緣識列».filter (fun x => «部之» x == some .«無色界見道所斷»)))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界見滅所斷», .«無色界見道所斷», .«無色界修所斷»] = true := by
  rw [«第二題・緣緣識列»]; decide +kernel

/-- 緣緣識中的無色界修所斷心，容等無間生 15 心。 -/
theorem «第二題・無色界修所斷» : «同集» («部集» («後心» («緣緣識列».filter (fun x => «部之» x == some .«無色界修所斷»)))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界見滅所斷», .«欲界見道所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見滅所斷», .«色界見道所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界見滅所斷», .«無色界見道所斷», .«無色界修所斷»] = true := by
  rw [«第二題・緣緣識列»]; decide +kernel

/-! ## 五、第三題：哪些無尋無伺隨眠，於第三勝處緣緣識隨增？ -/

def «勝處緣緣識列» : List «型» := «心域».filter (fun y => «第三勝處群».any (fun z => «緣緣» y z))
theorem «第三題・緣緣識列» : «勝處緣緣識列» = «取列» [31, 32, 33, 36, 37, 38, 39, 40, 41, 42, 43, 45, 46, 47, 48, 49, 50, 51, 52, 53, 55, 56, 57, 58, 59, 60, 61, 62, 63, 65, 66, 67, 68, 69, 70, 71, 72, 73, 75, 76, 77, 78, 79, 80, 81, 85, 86, 87, 95, 96, 97, 105, 106, 107, 115, 116, 117, 122, 123, 124, 125] := by decide +kernel

/-- 【型・驗婆沙四】其緣緣識：十六識中十識。 -/
theorem «型・驗婆沙四» : «同集» («部集» «勝處緣緣識列») [.«欲界見苦所斷», .«欲界見集所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見道所斷», .«色界修所斷», .«無色界見道所斷», .«無色界修所斷», .«無漏»] = true := by
  rw [«第三題・緣緣識列»]; decide +kernel

/-- 【型・驗婆沙五】緣緣識，欲界三部、色界四部、無色界二部及遍行隨眠隨增。 -/
theorem «型・驗婆沙五» : «同集» («部集» («隨眠群».filter (fun x => «勝處緣緣識列».any (fun y => «隨增» x y)))) [.«欲界見苦所斷», .«欲界見集所斷», .«欲界修所斷», .«色界見苦所斷», .«色界見集所斷», .«色界見道所斷», .«色界修所斷», .«無色界見苦所斷», .«無色界見集所斷», .«無色界見道所斷», .«無色界修所斷»] = true := by
  rw [«第三題・緣緣識列»]; decide +kernel

/-- 【型・驗婆沙六】無色界見苦、見集所斷，唯遍行隨增。 -/
theorem «型・驗婆沙六» : («隨眠群».filter (fun x => «勝處緣緣識列».any (fun y => «隨增» x y) && x.«界» == some .«無色界» && (x.«見諦» == some .«見苦所斷» || x.«見諦» == some .«見集所斷»))).all (fun x => x.«隨眠所緣» == some .«遍行類») = true := by
  rw [«第三題・緣緣識列»]; decide +kernel

def «隨增者» (l : List «型») (d : Option Kosa.Lib.«繫不繫值») : List («五部值» × «十隨眠值») :=
  ((«隨眠群».filter (fun x => «無尋無伺隨眠» x && x.«繫不繫» == d && l.any (fun y => «隨增» x y))).filterMap «隨眠鍵»).eraseDups

/-- 第二靜慮繫：25 種隨眠於第三勝處緣緣識隨增。 -/
theorem «第三題・第二靜慮» : «同集» («隨增者» «勝處緣緣識列» (some .«第二靜慮繫»)) [(.«見苦», .«貪»), (.«見集», .«貪»), (.«見道», .«貪»), (.«修», .«貪»), (.«見苦», .«慢»), (.«見集», .«慢»), (.«見道», .«慢»), (.«修», .«慢»), (.«見苦», .«疑»), (.«見集», .«疑»), (.«見道», .«疑»), (.«見苦», .«癡»), (.«見集», .«癡»), (.«見道», .«癡»), (.«修», .«癡»), (.«見苦», .«身見»), (.«見苦», .«邊見»), (.«見苦», .«邪見»), (.«見集», .«邪見»), (.«見道», .«邪見»), (.«見苦», .«見取»), (.«見集», .«見取»), (.«見道», .«見取»), (.«見苦», .«戒禁取»), (.«見道», .«戒禁取»)] = true := by
  rw [«第三題・緣緣識列»]; decide +kernel

/-- 第三靜慮繫：25 種隨眠於第三勝處緣緣識隨增。 -/
theorem «第三題・第三靜慮» : «同集» («隨增者» «勝處緣緣識列» (some .«第三靜慮繫»)) [(.«見苦», .«貪»), (.«見集», .«貪»), (.«見道», .«貪»), (.«修», .«貪»), (.«見苦», .«慢»), (.«見集», .«慢»), (.«見道», .«慢»), (.«修», .«慢»), (.«見苦», .«疑»), (.«見集», .«疑»), (.«見道», .«疑»), (.«見苦», .«癡»), (.«見集», .«癡»), (.«見道», .«癡»), (.«修», .«癡»), (.«見苦», .«身見»), (.«見苦», .«邊見»), (.«見苦», .«邪見»), (.«見集», .«邪見»), (.«見道», .«邪見»), (.«見苦», .«見取»), (.«見集», .«見取»), (.«見道», .«見取»), (.«見苦», .«戒禁取»), (.«見道», .«戒禁取»)] = true := by
  rw [«第三題・緣緣識列»]; decide +kernel

/-- 第四靜慮繫：25 種隨眠於第三勝處緣緣識隨增。 -/
theorem «第三題・第四靜慮» : «同集» («隨增者» «勝處緣緣識列» (some .«第四靜慮繫»)) [(.«見苦», .«貪»), (.«見集», .«貪»), (.«見道», .«貪»), (.«修», .«貪»), (.«見苦», .«慢»), (.«見集», .«慢»), (.«見道», .«慢»), (.«修», .«慢»), (.«見苦», .«疑»), (.«見集», .«疑»), (.«見道», .«疑»), (.«見苦», .«癡»), (.«見集», .«癡»), (.«見道», .«癡»), (.«修», .«癡»), (.«見苦», .«身見»), (.«見苦», .«邊見»), (.«見苦», .«邪見»), (.«見集», .«邪見»), (.«見道», .«邪見»), (.«見苦», .«見取»), (.«見集», .«見取»), (.«見道», .«見取»), (.«見苦», .«戒禁取»), (.«見道», .«戒禁取»)] = true := by
  rw [«第三題・緣緣識列»]; decide +kernel

/-- 空無邊處繫：21 種隨眠於第三勝處緣緣識隨增。 -/
theorem «第三題・空無邊處» : «同集» («隨增者» «勝處緣緣識列» (some .«空無邊處繫»)) [(.«見道», .«貪»), (.«修», .«貪»), (.«見道», .«慢»), (.«修», .«慢»), (.«見苦», .«疑»), (.«見集», .«疑»), (.«見道», .«疑»), (.«見苦», .«癡»), (.«見集», .«癡»), (.«見道», .«癡»), (.«修», .«癡»), (.«見苦», .«身見»), (.«見苦», .«邊見»), (.«見苦», .«邪見»), (.«見集», .«邪見»), (.«見道», .«邪見»), (.«見苦», .«見取»), (.«見集», .«見取»), (.«見道», .«見取»), (.«見苦», .«戒禁取»), (.«見道», .«戒禁取»)] = true := by
  rw [«第三題・緣緣識列»]; decide +kernel

/-- 識無邊處繫：21 種隨眠於第三勝處緣緣識隨增。 -/
theorem «第三題・識無邊處» : «同集» («隨增者» «勝處緣緣識列» (some .«識無邊處繫»)) [(.«見道», .«貪»), (.«修», .«貪»), (.«見道», .«慢»), (.«修», .«慢»), (.«見苦», .«疑»), (.«見集», .«疑»), (.«見道», .«疑»), (.«見苦», .«癡»), (.«見集», .«癡»), (.«見道», .«癡»), (.«修», .«癡»), (.«見苦», .«身見»), (.«見苦», .«邊見»), (.«見苦», .«邪見»), (.«見集», .«邪見»), (.«見道», .«邪見»), (.«見苦», .«見取»), (.«見集», .«見取»), (.«見道», .«見取»), (.«見苦», .«戒禁取»), (.«見道», .«戒禁取»)] = true := by
  rw [«第三題・緣緣識列»]; decide +kernel

/-- 無所有處繫：21 種隨眠於第三勝處緣緣識隨增。 -/
theorem «第三題・無所有處» : «同集» («隨增者» «勝處緣緣識列» (some .«無所有處繫»)) [(.«見道», .«貪»), (.«修», .«貪»), (.«見道», .«慢»), (.«修», .«慢»), (.«見苦», .«疑»), (.«見集», .«疑»), (.«見道», .«疑»), (.«見苦», .«癡»), (.«見集», .«癡»), (.«見道», .«癡»), (.«修», .«癡»), (.«見苦», .«身見»), (.«見苦», .«邊見»), (.«見苦», .«邪見»), (.«見集», .«邪見»), (.«見道», .«邪見»), (.«見苦», .«見取»), (.«見集», .«見取»), (.«見道», .«見取»), (.«見苦», .«戒禁取»), (.«見道», .«戒禁取»)] = true := by
  rw [«第三題・緣緣識列»]; decide +kernel

/-- 非想非非想處繫：21 種隨眠於第三勝處緣緣識隨增。 -/
theorem «第三題・非想非非想處» : «同集» («隨增者» «勝處緣緣識列» (some .«非想非非想處繫»)) [(.«見道», .«貪»), (.«修», .«貪»), (.«見道», .«慢»), (.«修», .«慢»), (.«見苦», .«疑»), (.«見集», .«疑»), (.«見道», .«疑»), (.«見苦», .«癡»), (.«見集», .«癡»), (.«見道», .«癡»), (.«修», .«癡»), (.«見苦», .«身見»), (.«見苦», .«邊見»), (.«見苦», .«邪見»), (.«見集», .«邪見»), (.«見道», .«邪見»), (.«見苦», .«見取»), (.«見集», .«見取»), (.«見道», .«見取»), (.«見苦», .«戒禁取»), (.«見道», .«戒禁取»)] = true := by
  rw [«第三題・緣緣識列»]; decide +kernel

end Kosa.Xing
