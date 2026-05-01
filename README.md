# AsunDictionary

> [中文版](README_CN.md) | **English**

A MySQL-based Chinese-English vocabulary database compiled from multiple open-source word libraries,  
containing **122,432 words** with translations, phonetics, frequency data, and more.  
Ideal for language learning apps, flashcard tools, and vocabulary analysis.

---

## Features

- 14-column schema covering word, translation, phonetic symbol, frequency, source, and more
- Bilingual field names and documentation (EN / CN)
- MIT licensed — free to use in personal and commercial projects

---

## Table Structure

### `encn_chars_all` — Full Dictionary

| Column | Type | Description |
|---|---|---|
| `char_id` | INT | Primary key |
| `characters` | VARCHAR(60) | English word (unique) |
| `char_nums` | INT | Word frequency count |
| `char_trans` | VARCHAR(255) | Chinese translation |
| `char_length` | INT | Word length |
| `char_yb` | VARCHAR(60) | Phonetic symbol (IPA) |
| `char_transed` | VARCHAR(4) | Whether translated |
| `char_remember` | VARCHAR(4) | Whether memorized |
| `char_intime` | DATETIME | Record creation time |
| `char_source` | VARCHAR(255) | Word source |
| `word` | VARCHAR(50) | Word alias |
| `translation` | VARCHAR(50) | Short translation |
| `data_source` | VARCHAR(20) | Origin table name |
| `origin_char_id` | INT | Primary key in origin table |

---

## Getting Started

Import the SQL dump into your MySQL database:

```bash
mysql -u root -p your_database < AsunDictionary.sql
```

Then query away:

```sql
SELECT characters, char_yb, char_trans
FROM encn_chars_all
ORDER BY char_nums DESC
LIMIT 20;
```

---

## A Note on This Release

This project was released on **May 1st, 2026 — the 137th International Labour Day**.

Every word in this dictionary was collected through real reading and daily effort —  
a quiet tribute to the labour of learning, one word at a time.  
May this small open-source gift serve every learner who puts in the work.

*Happy Labour Day.* 🌹

---

## License

[MIT](LICENSE)
