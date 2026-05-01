CREATE TABLE `encn_chars_all` (
  `char_id` int NOT NULL AUTO_INCREMENT COMMENT '序号',
  `characters` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '单词',
  `char_nums` int DEFAULT NULL COMMENT '出现频次',
  `char_trans` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '汉语翻译',
  `char_length` int DEFAULT NULL COMMENT '长度',
  `char_yb` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '音标',
  `char_transed` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否翻译',
  `char_remember` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否记住',
  `char_intime` datetime DEFAULT NULL COMMENT '入库时间',
  `char_source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '来源',
  `word` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `translation` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `data_source` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '数据来源表',
  `origin_char_id` int DEFAULT NULL COMMENT '原表主键',
  PRIMARY KEY (`char_id`) USING BTREE,
  UNIQUE KEY `uk_characters` (`characters`),
  KEY `idx_characters` (`characters`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC;