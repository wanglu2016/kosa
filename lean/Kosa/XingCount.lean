-- 本文件由 Kosa 自動生成（kosa/xing_lean.py），請勿手改。
-- 型層定理之一：頌的數目（十二心生幾、從幾；九十八隨眠）。

import Kosa.Xing

namespace Kosa.Xing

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

end Kosa.Xing
