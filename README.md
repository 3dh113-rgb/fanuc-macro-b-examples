# fanuc-macro-b-examples

Small collection of **educational** FANUC Custom Macro B style example programs.

一组 **教学用** 的 FANUC 用户宏程序 B 风格示例。

## Important / 重要说明

These are templates for learning common patterns (loops, branches, safe-start skeleton, wear-offset idea). They are **not** machine-ready programs for a specific tool, fixture, or control revision. System variable numbers and offset write paths differ by machine—verify against your control documentation before use.

这些是学习常见写法的模板（循环、分支、安全启动骨架、磨损补偿思路）。**不是**针对特定刀具、夹具或系统版本的可上机程序。系统变量编号与补偿写回路径因机台而异——使用前请对照本机文档验证。

## Examples / 示例一览

| File | What it shows |
|------|----------------|
| `examples/01_counted_loop.nc` | `WHILE` counted loop / `WHILE` 计数循环 |
| `examples/02_tool_wear_offset_inc.nc` | Wear offset increment idea (placeholders) / 磨损补偿递增思路（占位） |
| `examples/03_safe_start_template.nc` | Cancel modes + reference return skeleton / 取消模态 + 回参考点骨架 |
| `examples/04_conditional_skip.nc` | `IF` / `GOTO` branch / 条件分支 |

## Requirements / 依赖

None to “run” on a PC. Tests only check file structure with Python 3.9+.

在电脑上无需 CNC。测试仅用 Python 3.9+ 检查文件结构。

## Tests / 测试

```bash
python3 -m unittest discover -s tests -v
```

## Contributing / 贡献

- Keep programs clearly labeled as educational templates.
- Comments in both English and 简体中文.
- Do not add proprietary fixture drawings or company process sheets.

请保持“教学模板”标注；注释使用中英双语；勿添加专有夹具图或公司工艺文件。

## License

MIT © 2026 Steven Yu
