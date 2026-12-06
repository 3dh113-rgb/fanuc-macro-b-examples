%
O9002 (TOOL WEAR OFFSET INCREMENT / 刀具磨损补偿递增)
(Educational template only. Not machine-ready for a specific tool or fixture.)
(仅作教学模板。非针对特定刀具或夹具的可上机程序。)
(Adjusts a wear offset by a small delta. Confirm offset number on your control.)
(按小增量调整磨损补偿。请确认本机补偿号。)

(--- parameters ---)
(#1 = tool offset number / 刀具补偿号, e.g. 1 for H01/D01 style depending on control)
(#2 = wear increment in mm / 磨损增量 mm — example value only)
(#3 = axis select: 1=geometry X wear path depends on control; here we use common #100xx style note)

(NOTE: Exact system variable numbers differ by control series.)
(注意：系统变量编号因系统系列而异。)
(This example uses a placeholder common pattern with #10001-style comments,)
(本示例用占位写法说明思路，)
(and stores the new value in a common variable for inspection.)
(并把新值写入公用变量以便检查。)

#1 = 1
#2 = 0.01

(Read current wear into #100 — REPLACE with your control's wear variable)
(读取当前磨损到 #100 — 请替换为本机磨损变量)
#100 = 0
(Example: some controls use forms like #[2000+#1] for wear; verify documentation.)
(示例：部分系统用 #[2000+#1] 等形式表示磨损；请查阅文档确认。)

#100 = #100 + #2

(Write back — REPLACE with your control's write path)
(写回 — 请替换为本机写回路径)
(#[2000+#1] = #100)

(Echo result to common variable for operator check)
(结果写入公用变量供操作者检查)
#500 = #100

M30
%
