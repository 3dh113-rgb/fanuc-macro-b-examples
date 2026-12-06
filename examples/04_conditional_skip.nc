%
O9004 (CONDITIONAL BRANCH EXAMPLE / 条件分支示例)
(Educational template only. Not machine-ready for a specific tool or fixture.)
(仅作教学模板。非针对特定刀具或夹具的可上机程序。)

(--- parameters ---)
(#1 = measured or input value / 测量或输入值)
(#2 = limit / 限值)

#1 = 10.0
#2 = 12.0

IF [#1 GT #2] GOTO100
  (Within limit path / 在限值内路径)
  #500 = 0
  GOTO200
N100
  (Over limit path / 超限路径)
  #500 = 1
N200

M30
%
