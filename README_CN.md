# AsunDictionary（Asun 英汉词典数据库）

> **中文版** | [English](README.md)

基于 MySQL 的中英文词汇数据库，由作者整理自多个开源词库，共收录 **122,432 个单词**，  
包含翻译、音标、词频、来源等信息。适用于语言学习应用、单词卡片工具、词汇分析等场景。

---

## 特性

- 14 个字段，涵盖单词、翻译、音标、词频、来源等信息
- 字段名与文档均提供中英双语说明
- MIT 开源协议，个人与商业项目均可免费使用

---

## 表结构

### `encn_chars_all` — 全量词典表

| 字段 | 类型 | 说明 |
|---|---|---|
| `char_id` | INT | 主键 |
| `characters` | VARCHAR(60) | 英文单词（唯一） |
| `char_nums` | INT | 出现频次 |
| `char_trans` | VARCHAR(255) | 汉语翻译 |
| `char_length` | INT | 单词长度 |
| `char_yb` | VARCHAR(60) | 音标（IPA） |
| `char_transed` | VARCHAR(4) | 是否已翻译 |
| `char_remember` | VARCHAR(4) | 是否已记住 |
| `char_intime` | DATETIME | 入库时间 |
| `char_source` | VARCHAR(255) | 单词来源 |
| `word` | VARCHAR(50) | 单词别名 |
| `translation` | VARCHAR(50) | 简短翻译 |
| `data_source` | VARCHAR(20) | 数据来源表名 |
| `origin_char_id` | INT | 原表主键 |

---

## 快速开始

将 SQL 文件导入你的 MySQL 数据库：

```bash
mysql -u root -p 你的数据库名 < AsunDictionary.sql
```

然后即可查询：

```sql
SELECT characters, char_yb, char_trans
FROM encn_chars_all
ORDER BY char_nums DESC
LIMIT 20;
```

---

## 发布寄语

本项目发布于 **2026年5月1日，第137个国际劳动节**。

这本词典里的每一个单词，都来自真实的阅读与日常积累——  
是劳动者用笔记下的，一个词、一个词地努力着。  
愿这份小小的开源礼物，陪伴每一位在学习路上默默耕耘的人。

*劳动节快乐。* 🌹

---

## 许可证

[MIT](LICENSE)
