%
O9003 (SAFE START TEMPLATE / 安全启动模板)
(Educational template only. Not machine-ready for a specific tool or fixture.)
(仅作教学模板。非针对特定刀具或夹具的可上机程序。)
(A commented skeleton: cancel modes, go home-ish, then stop.)
(带注释的骨架：取消模态、近似回零，然后结束。)

G17 G21 G40 G49 G80 G90
(G17 XY plane / XY 平面)
(G21 metric / 公制)
(G40 cancel cutter comp / 取消刀补)
(G49 cancel tool length / 取消长度补偿)
(G80 cancel canned cycle / 取消固定循环)
(G90 absolute / 绝对坐标)

G91 G28 Z0
(Return Z via intermediate / 经中间点回 Z 参考)
G90

G91 G28 X0 Y0
(Return XY via intermediate / 经中间点回 XY 参考)
G90

(Insert tool call, work offset, and cutting blocks below)
(在下方插入换刀、工件坐标系与切削程序段)
(Txx M06)
(G54)
(Sxxxx M03)
(...)

M05
M09
G91 G28 Z0
G90
M30
%
