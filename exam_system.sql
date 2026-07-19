/*
 Navicat Premium Data Transfer

 Source Server         : mybatis
 Source Server Type    : MySQL
 Source Server Version : 80034
 Source Host           : localhost:3306
 Source Schema         : exam_system

 Target Server Type    : MySQL
 Target Server Version : 80034
 File Encoding         : 65001

 Date: 11/11/2025 11:21:15
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for t_answer_detail
-- ----------------------------
DROP TABLE IF EXISTS `t_answer_detail`;
CREATE TABLE `t_answer_detail`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `record_id` int NOT NULL,
  `question_id` int NOT NULL,
  `user_answer` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `is_correct` int NULL DEFAULT NULL,
  `save_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `record_id`(`record_id` ASC) USING BTREE,
  INDEX `question_id`(`question_id` ASC) USING BTREE,
  CONSTRAINT `t_answer_detail_ibfk_1` FOREIGN KEY (`record_id`) REFERENCES `t_exam_record` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `t_answer_detail_ibfk_2` FOREIGN KEY (`question_id`) REFERENCES `t_question` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_answer_detail
-- ----------------------------

-- ----------------------------
-- Table structure for t_exam_record
-- ----------------------------
DROP TABLE IF EXISTS `t_exam_record`;
CREATE TABLE `t_exam_record`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `paper_id` int NOT NULL,
  `start_time` datetime NOT NULL,
  `submit_time` datetime NULL DEFAULT NULL,
  `score` int NULL DEFAULT -1,
  `screen_count` int NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  INDEX `paper_id`(`paper_id` ASC) USING BTREE,
  CONSTRAINT `t_exam_record_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `t_user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `t_exam_record_ibfk_2` FOREIGN KEY (`paper_id`) REFERENCES `t_paper` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_exam_record
-- ----------------------------

-- ----------------------------
-- Table structure for t_paper
-- ----------------------------
DROP TABLE IF EXISTS `t_paper`;
CREATE TABLE `t_paper`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_score` int NOT NULL,
  `time_limit` int NOT NULL,
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `status` int NULL DEFAULT 0,
  `subject_id` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `subject_id`(`subject_id` ASC) USING BTREE,
  CONSTRAINT `t_paper_ibfk_1` FOREIGN KEY (`subject_id`) REFERENCES `t_subject` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_paper
-- ----------------------------
INSERT INTO `t_paper` VALUES (1, 'Java基础入门测试', 100, 59, '2025-10-21 13:54:49', 1, 1);
INSERT INTO `t_paper` VALUES (2, 'Java面向对象测试', 150, 90, '2025-10-21 13:54:49', 1, 1);
INSERT INTO `t_paper` VALUES (3, 'MySQL查询与事务测试', 30, 180, '2025-10-21 13:54:49', 1, 2);
INSERT INTO `t_paper` VALUES (18, 'Java 程序设计模拟卷（A 卷）', 96, 60, '2025-11-11 10:28:52', 1, 1);

-- ----------------------------
-- Table structure for t_paper_question
-- ----------------------------
DROP TABLE IF EXISTS `t_paper_question`;
CREATE TABLE `t_paper_question`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `paper_id` int NOT NULL,
  `question_id` int NOT NULL,
  `sort` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `t_paper_question_question_fk`(`question_id` ASC) USING BTREE,
  INDEX `idx_paperquestion_paperid`(`paper_id` ASC) USING BTREE,
  CONSTRAINT `t_paper_question_paper_fk` FOREIGN KEY (`paper_id`) REFERENCES `t_paper` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `t_paper_question_question_fk` FOREIGN KEY (`question_id`) REFERENCES `t_question` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_paper_question
-- ----------------------------

-- ----------------------------
-- Table structure for t_question
-- ----------------------------
DROP TABLE IF EXISTS `t_question`;
CREATE TABLE `t_question`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `subject_id` int NOT NULL,
  `type` int NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '试题答案（单选填A/B/C/D，简答/应用填长文本）',
  `score` int NOT NULL,
  `difficulty` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_question_subject_type`(`subject_id` ASC, `type` ASC) USING BTREE,
  CONSTRAINT `t_question_ibfk_1` FOREIGN KEY (`subject_id`) REFERENCES `t_subject` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 147 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_question
-- ----------------------------
INSERT INTO `t_question` VALUES (15, 1, 1, '下列关于 Java 中 ArrayList 的描述，正确的是？', 'A. A. 底层是链表结构\nB. B. 线程安全\nC. C. 查询效率高\nD. D. 插入删除效率高', 'C', 2, 'medium');
INSERT INTO `t_question` VALUES (16, 1, 1, 'Java 中接口的方法默认修饰符是？', 'A. A. private\nB. B. protected\nC. C. public abstract\nD. D. default', 'C', 2, 'medium');
INSERT INTO `t_question` VALUES (17, 1, 2, 'Java 中声明常量使用的关键字是________', 'A. 无\nB. 无\nC. 无\nD. 无', 'final', 2, 'medium');
INSERT INTO `t_question` VALUES (18, 1, 2, '实现多线程的两种方式是继承 Thread 类和实现________接口', 'A. 无\nB. 无\nC. 无\nD. 无', 'Runnable', 2, 'medium');
INSERT INTO `t_question` VALUES (19, 1, 3, '简述 Java 中重写（Override）和重载（Overload）的区别', 'A. 无\nB. 无\nC. 无\nD. 无', '1. 定义：重写是子类重写父类方法；重载是同类中方法名相同参数不同；2. 范围：重写跨类，重载同类；3. 返回值：重写需一致，重载无要求', 10, 'medium');
INSERT INTO `t_question` VALUES (20, 1, 3, '说明 Java 垃圾回收（GC）的作用及常见算法', 'A. 无\nB. 无\nC. 无\nD. 无', '作用：自动回收内存中不再使用的对象，避免内存泄漏；常见算法：标记 - 清除、标记 - 整理、复制算法', 10, 'medium');
INSERT INTO `t_question` VALUES (21, 1, 4, '编写 Java 程序：定义 Student 类，包含学号、姓名、3 门成绩，计算平均成绩并按平均分降序排序', 'A. 无\nB. 无\nC. 无\nD. 无', '1. 定义 Student 类：private int id; private String name; private int score1, score2, score3; 2. 计算平均分：(score1+score2+score3)/3; 3. 排序：使用 Comparator 按平均分降序； 4. 输出结果', 20, 'medium');
INSERT INTO `t_question` VALUES (22, 1, 4, '编写方法判断字符串是否为回文（忽略大小写和空格，如 “Madam, I\'m Adam”）', 'A. 无\nB. 无\nC. 无\nD. 无', 'public boolean isPalindrome(String s) { s = s.replaceAll(\"[^a-zA-Z0-9]\", \"\").toLowerCase(); int left = 0, right = s.length() - 1; while (left < right) { if (s.charAt(left) != s.charAt(right)) { return false; } left++; right--; } return true; }', 20, 'medium');
INSERT INTO `t_question` VALUES (23, 1, 1, '下列集合类中线程安全的是？', 'A. A. ArrayList\nB. B. HashMap\nC. C. Vector\nD. D. HashSet', 'C', 2, 'medium');
INSERT INTO `t_question` VALUES (24, 1, 1, 'Java 中异常处理的关键字不包括？', 'A. A. try\nB. B. catch\nC. C. throw\nD. D. break', 'D', 2, 'medium');
INSERT INTO `t_question` VALUES (25, 1, 2, 'Java 中用于强制类型转换的符号是________', 'A. 无\nB. 无\nC. 无\nD. 无', '()', 2, 'medium');
INSERT INTO `t_question` VALUES (26, 1, 2, '修饰符________可以使成员变量仅在本类中可见', 'A. 无\nB. 无\nC. 无\nD. 无', 'private', 2, 'medium');
INSERT INTO `t_question` VALUES (27, 1, 3, '简述 final 关键字的三种用法', 'A. 无\nB. 无\nC. 无\nD. 无', '1. 修饰变量：常量，值不可变；2. 修饰方法：方法不可重写；3. 修饰类：类不可继承', 10, 'medium');
INSERT INTO `t_question` VALUES (28, 1, 3, '说明 String、StringBuffer、StringBuilder 的区别', 'A. 无\nB. 无\nC. 无\nD. 无', '1. 可变性：String 不可变，StringBuffer 和 StringBuilder 可变；2. 线程安全：StringBuffer 线程安全，StringBuilder 非线程安全；3. 性能：StringBuilder > StringBuffer > String', 10, 'medium');
INSERT INTO `t_question` VALUES (29, 1, 1, '下列关于 Java 中 ArrayList 的描述，正确的是？', 'A. A. 底层是链表结构\nB. B. 线程安全\nC. C. 查询效率高\nD. D. 插入删除效率高', 'C', 2, 'medium');
INSERT INTO `t_question` VALUES (30, 1, 1, 'Java 中接口的方法默认修饰符是？', 'A. A. private\nB. B. protected\nC. C. public abstract\nD. D. default', 'C', 2, 'medium');
INSERT INTO `t_question` VALUES (31, 1, 2, 'Java 中声明常量使用的关键字是________', 'A. 无\nB. 无\nC. 无\nD. 无', 'final', 2, 'medium');
INSERT INTO `t_question` VALUES (32, 1, 2, '实现多线程的两种方式是继承 Thread 类和实现________接口', 'A. 无\nB. 无\nC. 无\nD. 无', 'Runnable', 2, 'medium');
INSERT INTO `t_question` VALUES (33, 1, 3, '简述 Java 中重写（Override）和重载（Overload）的区别', 'A. 无\nB. 无\nC. 无\nD. 无', '1. 定义：重写是子类重写父类方法；重载是同类中方法名相同参数不同；2. 范围：重写跨类，重载同类；3. 返回值：重写需一致，重载无要求', 10, 'medium');
INSERT INTO `t_question` VALUES (34, 1, 3, '说明 Java 垃圾回收（GC）的作用及常见算法', 'A. 无\nB. 无\nC. 无\nD. 无', '作用：自动回收内存中不再使用的对象，避免内存泄漏；常见算法：标记 - 清除、标记 - 整理、复制算法', 10, 'medium');
INSERT INTO `t_question` VALUES (35, 1, 4, '编写 Java 程序：定义 Student 类，包含学号、姓名、3 门成绩，计算平均成绩并按平均分降序排序', 'A. 无\nB. 无\nC. 无\nD. 无', '1. 定义 Student 类：private int id; private String name; private int score1, score2, score3; 2. 计算平均分：(score1+score2+score3)/3; 3. 排序：使用 Comparator 按平均分降序； 4. 输出结果', 20, 'medium');
INSERT INTO `t_question` VALUES (36, 1, 4, '编写方法判断字符串是否为回文（忽略大小写和空格，如 “Madam, I\'m Adam”）', 'A. 无\nB. 无\nC. 无\nD. 无', 'public boolean isPalindrome(String s) { s = s.replaceAll(\"[^a-zA-Z0-9]\", \"\").toLowerCase(); int left = 0, right = s.length() - 1; while (left < right) { if (s.charAt(left) != s.charAt(right)) { return false; } left++; right--; } return true; }', 20, 'medium');
INSERT INTO `t_question` VALUES (37, 1, 1, '下列集合类中线程安全的是？', 'A. A. ArrayList\nB. B. HashMap\nC. C. Vector\nD. D. HashSet', 'C', 2, 'medium');
INSERT INTO `t_question` VALUES (38, 1, 1, 'Java 中异常处理的关键字不包括？', 'A. A. try\nB. B. catch\nC. C. throw\nD. D. break', 'D', 2, 'medium');
INSERT INTO `t_question` VALUES (39, 1, 2, 'Java 中用于强制类型转换的符号是________', 'A. 无\nB. 无\nC. 无\nD. 无', '()', 2, 'medium');
INSERT INTO `t_question` VALUES (40, 1, 2, '修饰符________可以使成员变量仅在本类中可见', 'A. 无\nB. 无\nC. 无\nD. 无', 'private', 2, 'medium');
INSERT INTO `t_question` VALUES (41, 1, 3, '简述 final 关键字的三种用法', 'A. 无\nB. 无\nC. 无\nD. 无', '1. 修饰变量：常量，值不可变；2. 修饰方法：方法不可重写；3. 修饰类：类不可继承', 10, 'medium');
INSERT INTO `t_question` VALUES (42, 1, 3, '说明 String、StringBuffer、StringBuilder 的区别', 'A. 无\nB. 无\nC. 无\nD. 无', '1. 可变性：String 不可变，StringBuffer 和 StringBuilder 可变；2. 线程安全：StringBuffer 线程安全，StringBuilder 非线程安全；3. 性能：StringBuilder > StringBuffer > String', 10, 'medium');
INSERT INTO `t_question` VALUES (43, 1, 1, '下列关于 Java 中 ArrayList 的描述，正确的是？', 'A. A. 底层是链表结构\nB. B. 线程安全\nC. C. 查询效率高\nD. D. 插入删除效率高', 'C', 2, 'medium');
INSERT INTO `t_question` VALUES (44, 1, 1, 'Java 中接口的方法默认修饰符是？', 'A. A. private\nB. B. protected\nC. C. public abstract\nD. D. default', 'C', 2, 'medium');
INSERT INTO `t_question` VALUES (45, 1, 2, 'Java 中声明常量使用的关键字是________', 'A. 无\nB. 无\nC. 无\nD. 无', 'final', 2, 'medium');
INSERT INTO `t_question` VALUES (46, 1, 2, '实现多线程的两种方式是继承 Thread 类和实现________接口', 'A. 无\nB. 无\nC. 无\nD. 无', 'Runnable', 2, 'medium');
INSERT INTO `t_question` VALUES (47, 1, 3, '简述 Java 中重写（Override）和重载（Overload）的区别', 'A. 无\nB. 无\nC. 无\nD. 无', '1. 定义：重写是子类重写父类方法；重载是同类中方法名相同参数不同；2. 范围：重写跨类，重载同类；3. 返回值：重写需一致，重载无要求', 10, 'medium');
INSERT INTO `t_question` VALUES (48, 1, 3, '说明 Java 垃圾回收（GC）的作用及常见算法', 'A. 无\nB. 无\nC. 无\nD. 无', '作用：自动回收内存中不再使用的对象，避免内存泄漏；常见算法：标记 - 清除、标记 - 整理、复制算法', 10, 'medium');
INSERT INTO `t_question` VALUES (49, 1, 4, '编写 Java 程序：定义 Student 类，包含学号、姓名、3 门成绩，计算平均成绩并按平均分降序排序', 'A. 无\nB. 无\nC. 无\nD. 无', '1. 定义 Student 类：private int id; private String name; private int score1, score2, score3; 2. 计算平均分：(score1+score2+score3)/3; 3. 排序：使用 Comparator 按平均分降序； 4. 输出结果', 20, 'medium');
INSERT INTO `t_question` VALUES (50, 1, 4, '编写方法判断字符串是否为回文（忽略大小写和空格，如 “Madam, I\'m Adam”）', 'A. 无\nB. 无\nC. 无\nD. 无', 'public boolean isPalindrome(String s) { s = s.replaceAll(\"[^a-zA-Z0-9]\", \"\").toLowerCase(); int left = 0, right = s.length() - 1; while (left < right) { if (s.charAt(left) != s.charAt(right)) { return false; } left++; right--; } return true; }', 20, 'medium');
INSERT INTO `t_question` VALUES (51, 1, 1, '下列集合类中线程安全的是？', 'A. A. ArrayList\nB. B. HashMap\nC. C. Vector\nD. D. HashSet', 'C', 2, 'medium');
INSERT INTO `t_question` VALUES (52, 1, 1, 'Java 中异常处理的关键字不包括？', 'A. A. try\nB. B. catch\nC. C. throw\nD. D. break', 'D', 2, 'medium');
INSERT INTO `t_question` VALUES (53, 1, 2, 'Java 中用于强制类型转换的符号是________', 'A. 无\nB. 无\nC. 无\nD. 无', '()', 2, 'medium');
INSERT INTO `t_question` VALUES (54, 1, 2, '修饰符________可以使成员变量仅在本类中可见', 'A. 无\nB. 无\nC. 无\nD. 无', 'private', 2, 'medium');
INSERT INTO `t_question` VALUES (55, 1, 3, '简述 final 关键字的三种用法', 'A. 无\nB. 无\nC. 无\nD. 无', '1. 修饰变量：常量，值不可变；2. 修饰方法：方法不可重写；3. 修饰类：类不可继承', 10, 'medium');
INSERT INTO `t_question` VALUES (56, 1, 3, '说明 String、StringBuffer、StringBuilder 的区别', 'A. 无\nB. 无\nC. 无\nD. 无', '1. 可变性：String 不可变，StringBuffer 和 StringBuilder 可变；2. 线程安全：StringBuffer 线程安全，StringBuilder 非线程安全；3. 性能：StringBuilder > StringBuffer > String', 10, 'medium');
INSERT INTO `t_question` VALUES (57, 1, 1, 'Java 中，以下哪个类是所有类的父类？', 'A. Object', 'A', 2, 'easy');
INSERT INTO `t_question` VALUES (58, 1, 1, 'Java 中，以下哪个类是所有类的父类？', 'B. Class', 'A', 2, 'easy');
INSERT INTO `t_question` VALUES (59, 1, 1, 'Java 中，以下哪个类是所有类的父类？', 'C. System', 'A', 2, 'easy');
INSERT INTO `t_question` VALUES (60, 1, 1, 'Java 中，以下哪个类是所有类的父类？', 'D. String', 'A', 2, 'easy');
INSERT INTO `t_question` VALUES (61, 1, 1, '以下哪种不是 Java 的基本数据类型？', 'A. int', 'B', 2, 'easy');
INSERT INTO `t_question` VALUES (62, 1, 1, '以下哪种不是 Java 的基本数据类型？', 'B. String', 'B', 2, 'easy');
INSERT INTO `t_question` VALUES (63, 1, 1, '以下哪种不是 Java 的基本数据类型？', 'C. boolean', 'B', 2, 'easy');
INSERT INTO `t_question` VALUES (64, 1, 1, '以下哪种不是 Java 的基本数据类型？', 'D. double', 'B', 2, 'easy');
INSERT INTO `t_question` VALUES (65, 1, 2, 'Java 中，ArrayList的底层数据结构是__________。', '（无选项）', '动态数组', 3, 'easy');
INSERT INTO `t_question` VALUES (66, 1, 2, '关键字final修饰的变量，其值__________被修改。', '（无选项）', '不能', 3, 'easy');
INSERT INTO `t_question` VALUES (67, 1, 3, '简述 Java 中==和equals()的区别。', '（无选项）', '1. ==：基本类型比较值，引用类型比较地址；', 10, 'easy');
INSERT INTO `t_question` VALUES (68, 1, 3, '简述 Java 中==和equals()的区别。', '（无选项）', '2. equals()：默认比较地址，重写后可比较内容（如 String）。', 10, 'easy');
INSERT INTO `t_question` VALUES (69, 1, 3, '什么是 Java 的多态？实现多态的必要条件是什么？', '（无选项）', '多态是同一行为的不同表现形式；', 10, 'easy');
INSERT INTO `t_question` VALUES (70, 1, 3, '什么是 Java 的多态？实现多态的必要条件是什么？', '（无选项）', '条件：继承、重写、父类引用指向子类对象。', 10, 'easy');
INSERT INTO `t_question` VALUES (71, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'public boolean isPalindrome(String s) {', 20, 'easy');
INSERT INTO `t_question` VALUES (72, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 's = s.replaceAll(\"[^a-zA-Z0-9]\", \"\").toLowerCase();', 20, 'easy');
INSERT INTO `t_question` VALUES (73, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'int left = 0, right = s.length() - 1;', 20, 'easy');
INSERT INTO `t_question` VALUES (74, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'while (left < right) {', 20, 'easy');
INSERT INTO `t_question` VALUES (75, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'if (s.charAt(left) != s.charAt(right)) return false;', 20, 'easy');
INSERT INTO `t_question` VALUES (76, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'left++;', 20, 'easy');
INSERT INTO `t_question` VALUES (77, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'right--;', 20, 'easy');
INSERT INTO `t_question` VALUES (78, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', '}', 20, 'easy');
INSERT INTO `t_question` VALUES (79, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'return true;', 20, 'easy');
INSERT INTO `t_question` VALUES (80, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', '}', 20, 'easy');
INSERT INTO `t_question` VALUES (81, 1, 1, '以下哪个集合类是线程安全的？', 'A. ArrayList', 'C', 2, 'easy');
INSERT INTO `t_question` VALUES (82, 1, 1, '以下哪个集合类是线程安全的？', 'B. HashMap', 'C', 2, 'easy');
INSERT INTO `t_question` VALUES (83, 1, 1, '以下哪个集合类是线程安全的？', 'C. Vector', 'C', 2, 'easy');
INSERT INTO `t_question` VALUES (84, 1, 1, '以下哪个集合类是线程安全的？', 'D. HashSet', 'C', 2, 'easy');
INSERT INTO `t_question` VALUES (85, 1, 2, 'Java 中，处理异常的关键字有 try、catch 和__________。', '（无选项）', 'finally', 3, 'easy');
INSERT INTO `t_question` VALUES (86, 1, 3, '简述 Java 的垃圾回收机制（GC）的作用。', '（无选项）', '自动回收内存中不再使用的对象，避免内存泄漏，由 JVM 自动执行，无需手动释放内存。', 10, 'easy');
INSERT INTO `t_question` VALUES (87, 1, 1, 'Java 中，以下哪个类是所有类的父类？', 'A. Object', 'A', 2, 'medium');
INSERT INTO `t_question` VALUES (88, 1, 1, 'Java 中，以下哪个类是所有类的父类？', 'B. Class', 'A', 2, 'medium');
INSERT INTO `t_question` VALUES (89, 1, 1, 'Java 中，以下哪个类是所有类的父类？', 'C. System', 'A', 2, 'medium');
INSERT INTO `t_question` VALUES (90, 1, 1, 'Java 中，以下哪个类是所有类的父类？', 'D. String', 'A', 2, 'medium');
INSERT INTO `t_question` VALUES (91, 1, 1, '以下哪种不是 Java 的基本数据类型？', 'A. int', 'B', 2, 'medium');
INSERT INTO `t_question` VALUES (92, 1, 1, '以下哪种不是 Java 的基本数据类型？', 'B. String', 'B', 2, 'medium');
INSERT INTO `t_question` VALUES (93, 1, 1, '以下哪种不是 Java 的基本数据类型？', 'C. boolean', 'B', 2, 'medium');
INSERT INTO `t_question` VALUES (94, 1, 1, '以下哪种不是 Java 的基本数据类型？', 'D. double', 'B', 2, 'medium');
INSERT INTO `t_question` VALUES (95, 1, 2, 'Java 中，ArrayList的底层数据结构是__________。', '（无选项）', '动态数组', 3, 'medium');
INSERT INTO `t_question` VALUES (96, 1, 2, '关键字final修饰的变量，其值__________被修改。', '（无选项）', '不能', 3, 'medium');
INSERT INTO `t_question` VALUES (97, 1, 3, '简述 Java 中==和equals()的区别。', '（无选项）', '1. ==：基本类型比较值，引用类型比较地址；', 10, 'medium');
INSERT INTO `t_question` VALUES (98, 1, 3, '简述 Java 中==和equals()的区别。', '（无选项）', '2. equals()：默认比较地址，重写后可比较内容（如 String）。', 10, 'medium');
INSERT INTO `t_question` VALUES (99, 1, 3, '什么是 Java 的多态？实现多态的必要条件是什么？', '（无选项）', '多态是同一行为的不同表现形式；', 10, 'medium');
INSERT INTO `t_question` VALUES (100, 1, 3, '什么是 Java 的多态？实现多态的必要条件是什么？', '（无选项）', '条件：继承、重写、父类引用指向子类对象。', 10, 'medium');
INSERT INTO `t_question` VALUES (101, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'public boolean isPalindrome(String s) {', 20, 'medium');
INSERT INTO `t_question` VALUES (102, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 's = s.replaceAll(\"[^a-zA-Z0-9]\", \"\").toLowerCase();', 20, 'medium');
INSERT INTO `t_question` VALUES (103, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'int left = 0, right = s.length() - 1;', 20, 'medium');
INSERT INTO `t_question` VALUES (104, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'while (left < right) {', 20, 'medium');
INSERT INTO `t_question` VALUES (105, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'if (s.charAt(left) != s.charAt(right)) return false;', 20, 'medium');
INSERT INTO `t_question` VALUES (106, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'left++;', 20, 'medium');
INSERT INTO `t_question` VALUES (107, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'right--;', 20, 'medium');
INSERT INTO `t_question` VALUES (108, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', '}', 20, 'medium');
INSERT INTO `t_question` VALUES (109, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'return true;', 20, 'medium');
INSERT INTO `t_question` VALUES (110, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', '}', 20, 'medium');
INSERT INTO `t_question` VALUES (111, 1, 1, '以下哪个集合类是线程安全的？', 'A. ArrayList', 'C', 2, 'medium');
INSERT INTO `t_question` VALUES (112, 1, 1, '以下哪个集合类是线程安全的？', 'B. HashMap', 'C', 2, 'medium');
INSERT INTO `t_question` VALUES (113, 1, 1, '以下哪个集合类是线程安全的？', 'C. Vector', 'C', 2, 'medium');
INSERT INTO `t_question` VALUES (114, 1, 1, '以下哪个集合类是线程安全的？', 'D. HashSet', 'C', 2, 'medium');
INSERT INTO `t_question` VALUES (115, 1, 2, 'Java 中，处理异常的关键字有 try、catch 和__________。', '（无选项）', 'finally', 3, 'medium');
INSERT INTO `t_question` VALUES (116, 1, 3, '简述 Java 的垃圾回收机制（GC）的作用。', '（无选项）', '自动回收内存中不再使用的对象，避免内存泄漏，由 JVM 自动执行，无需手动释放内存。', 10, 'medium');
INSERT INTO `t_question` VALUES (117, 1, 1, 'Java 中，以下哪个类是所有类的父类？', 'A. Object', 'A', 2, 'easy');
INSERT INTO `t_question` VALUES (118, 1, 1, 'Java 中，以下哪个类是所有类的父类？', 'B. Class', 'A', 2, 'easy');
INSERT INTO `t_question` VALUES (119, 1, 1, 'Java 中，以下哪个类是所有类的父类？', 'C. System', 'A', 2, 'easy');
INSERT INTO `t_question` VALUES (120, 1, 1, 'Java 中，以下哪个类是所有类的父类？', 'D. String', 'A', 2, 'easy');
INSERT INTO `t_question` VALUES (121, 1, 1, '以下哪种不是 Java 的基本数据类型？', 'A. int', 'B', 2, 'easy');
INSERT INTO `t_question` VALUES (122, 1, 1, '以下哪种不是 Java 的基本数据类型？', 'B. String', 'B', 2, 'easy');
INSERT INTO `t_question` VALUES (123, 1, 1, '以下哪种不是 Java 的基本数据类型？', 'C. boolean', 'B', 2, 'easy');
INSERT INTO `t_question` VALUES (124, 1, 1, '以下哪种不是 Java 的基本数据类型？', 'D. double', 'B', 2, 'easy');
INSERT INTO `t_question` VALUES (125, 1, 2, 'Java 中，ArrayList的底层数据结构是__________。', '（无选项）', '动态数组', 3, 'easy');
INSERT INTO `t_question` VALUES (126, 1, 2, '关键字final修饰的变量，其值__________被修改。', '（无选项）', '不能', 3, 'easy');
INSERT INTO `t_question` VALUES (127, 1, 3, '简述 Java 中==和equals()的区别。', '（无选项）', '1. ==：基本类型比较值，引用类型比较地址；', 10, 'easy');
INSERT INTO `t_question` VALUES (128, 1, 3, '简述 Java 中==和equals()的区别。', '（无选项）', '2. equals()：默认比较地址，重写后可比较内容（如 String）。', 10, 'easy');
INSERT INTO `t_question` VALUES (129, 1, 3, '什么是 Java 的多态？实现多态的必要条件是什么？', '（无选项）', '多态是同一行为的不同表现形式；', 10, 'easy');
INSERT INTO `t_question` VALUES (130, 1, 3, '什么是 Java 的多态？实现多态的必要条件是什么？', '（无选项）', '条件：继承、重写、父类引用指向子类对象。', 10, 'easy');
INSERT INTO `t_question` VALUES (131, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'public boolean isPalindrome(String s) {', 20, 'easy');
INSERT INTO `t_question` VALUES (132, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 's = s.replaceAll(\"[^a-zA-Z0-9]\", \"\").toLowerCase();', 20, 'easy');
INSERT INTO `t_question` VALUES (133, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'int left = 0, right = s.length() - 1;', 20, 'easy');
INSERT INTO `t_question` VALUES (134, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'while (left < right) {', 20, 'easy');
INSERT INTO `t_question` VALUES (135, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'if (s.charAt(left) != s.charAt(right)) return false;', 20, 'easy');
INSERT INTO `t_question` VALUES (136, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'left++;', 20, 'easy');
INSERT INTO `t_question` VALUES (137, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'right--;', 20, 'easy');
INSERT INTO `t_question` VALUES (138, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', '}', 20, 'easy');
INSERT INTO `t_question` VALUES (139, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', 'return true;', 20, 'easy');
INSERT INTO `t_question` VALUES (140, 1, 4, '编写一个 Java 方法，判断一个字符串是否为回文（忽略大小写和非字母数字字符）。例如：\"Madam, I\'m Adam\" 是回文。', '（无选项）', '}', 20, 'easy');
INSERT INTO `t_question` VALUES (141, 1, 1, '以下哪个集合类是线程安全的？', 'A. ArrayList', 'C', 2, 'easy');
INSERT INTO `t_question` VALUES (142, 1, 1, '以下哪个集合类是线程安全的？', 'B. HashMap', 'C', 2, 'easy');
INSERT INTO `t_question` VALUES (143, 1, 1, '以下哪个集合类是线程安全的？', 'C. Vector', 'C', 2, 'easy');
INSERT INTO `t_question` VALUES (144, 1, 1, '以下哪个集合类是线程安全的？', 'D. HashSet', 'C', 2, 'easy');
INSERT INTO `t_question` VALUES (145, 1, 2, 'Java 中，处理异常的关键字有 try、catch 和__________。', '（无选项）', 'finally', 3, 'easy');
INSERT INTO `t_question` VALUES (146, 1, 3, '简述 Java 的垃圾回收机制（GC）的作用。', '（无选项）', '自动回收内存中不再使用的对象，避免内存泄漏，由 JVM 自动执行，无需手动释放内存。', 10, 'easy');

-- ----------------------------
-- Table structure for t_subject
-- ----------------------------
DROP TABLE IF EXISTS `t_subject`;
CREATE TABLE `t_subject`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_subject
-- ----------------------------
INSERT INTO `t_subject` VALUES (1, 'Java程序设计', NULL);
INSERT INTO `t_subject` VALUES (2, 'MySQL数据库', NULL);
INSERT INTO `t_subject` VALUES (3, 'Spring框架', NULL);
INSERT INTO `t_subject` VALUES (4, 'Web前端开发', NULL);
INSERT INTO `t_subject` VALUES (5, 'Python编程', NULL);
INSERT INTO `t_subject` VALUES (6, '数据结构与算法', NULL);

-- ----------------------------
-- Table structure for t_user
-- ----------------------------
DROP TABLE IF EXISTS `t_user`;
CREATE TABLE `t_user`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` int NOT NULL,
  `status` int NULL DEFAULT 1,
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_user
-- ----------------------------
INSERT INTO `t_user` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', 1, 1, '2025-10-14 09:40:21');

SET FOREIGN_KEY_CHECKS = 1;
