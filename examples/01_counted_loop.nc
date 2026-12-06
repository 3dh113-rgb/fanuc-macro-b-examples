%
O9001 (COUNTED LOOP EXAMPLE / 计数循环示例)
(Educational template only. Not machine-ready for a specific tool or fixture.)
(仅作教学模板。非针对特定刀具或夹具的可上机程序。)
(Generic FANUC Custom Macro B style. Verify against your control.)
(通用 FANUC 用户宏程序 B 风格。请对照本机系统验证。)

(--- local variables ---)
(#1 = loop counter / 循环计数)
(#2 = loop limit / 循环上限)

#1 = 0
#2 = 5

WHILE [#1 LT #2] DO1
  (Body: replace with your motion or M-code block)
  (循环体：替换为实际运动或 M 代码)
  #1 = #1 + 1
END1

M30
%
