SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 清理现有测试数据（如果存在）
-- 注意：按外键依赖关系，先删除子表，再删除父表
-- ----------------------------
DELETE FROM `t_exam_paper_question_customer_answer` WHERE id BETWEEN 1 AND 200;
DELETE FROM `t_exam_paper_answer` WHERE id BETWEEN 1 AND 50;
DELETE FROM `t_exam_paper` WHERE id BETWEEN 1 AND 60;
DELETE FROM `t_question` WHERE id BETWEEN 1 AND 50;
DELETE FROM `t_message_user` WHERE id BETWEEN 1 AND 10;
DELETE FROM `t_message` WHERE id BETWEEN 1 AND 10;
DELETE FROM `t_text_content` WHERE id BETWEEN 1 AND 300;
DELETE FROM `t_subject` WHERE id BETWEEN 1 AND 20;

-- ----------------------------
-- 测试数据：科目表
-- ----------------------------
INSERT INTO `t_subject` VALUES (1, '数学', 1, '小学', 1, b'0');
INSERT INTO `t_subject` VALUES (2, '语文', 1, '小学', 2, b'0');
INSERT INTO `t_subject` VALUES (3, '英语', 1, '小学', 3, b'0');
INSERT INTO `t_subject` VALUES (4, '数学', 2, '初中', 1, b'0');
INSERT INTO `t_subject` VALUES (5, '语文', 2, '初中', 2, b'0');
INSERT INTO `t_subject` VALUES (6, '英语', 2, '初中', 3, b'0');
INSERT INTO `t_subject` VALUES (7, '物理', 2, '初中', 4, b'0');
INSERT INTO `t_subject` VALUES (8, '数学', 3, '高中', 1, b'0');
INSERT INTO `t_subject` VALUES (9, '语文', 3, '高中', 2, b'0');
INSERT INTO `t_subject` VALUES (10, '英语', 3, '高中', 3, b'0');
INSERT INTO `t_subject` VALUES (11, '物理', 3, '高中', 4, b'0');
INSERT INTO `t_subject` VALUES (12, '化学', 3, '高中', 5, b'0');

-- ----------------------------
-- 测试数据：文本内容表（用于存储题目和试卷的JSON内容）
-- ----------------------------
-- 题目文本内容 (1-100)
INSERT INTO `t_text_content` VALUES (1, '{"titleContent":"1+1等于多少？","analyze":"1+1=2，这是最基本的加法运算。","questionItems":[{"prefix":"A","content":"1","id":"A"},{"prefix":"B","content":"2","id":"B"},{"prefix":"C","content":"3","id":"C"},{"prefix":"D","content":"4","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (2, '{"titleContent":"2+3等于多少？","analyze":"2+3=5，这是基本的加法运算。","questionItems":[{"prefix":"A","content":"4","id":"A"},{"prefix":"B","content":"5","id":"B"},{"prefix":"C","content":"6","id":"C"},{"prefix":"D","content":"7","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (3, '{"titleContent":"5-2等于多少？","analyze":"5-2=3，这是基本的减法运算。","questionItems":[{"prefix":"A","content":"1","id":"A"},{"prefix":"B","content":"2","id":"B"},{"prefix":"C","content":"3","id":"C"},{"prefix":"D","content":"4","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (4, '{"titleContent":"3×4等于多少？","analyze":"3×4=12，这是基本的乘法运算。","questionItems":[{"prefix":"A","content":"10","id":"A"},{"prefix":"B","content":"11","id":"B"},{"prefix":"C","content":"12","id":"C"},{"prefix":"D","content":"13","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (5, '{"titleContent":"8÷2等于多少？","analyze":"8÷2=4，这是基本的除法运算。","questionItems":[{"prefix":"A","content":"3","id":"A"},{"prefix":"B","content":"4","id":"B"},{"prefix":"C","content":"5","id":"C"},{"prefix":"D","content":"6","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (6, '{"titleContent":"以下哪些是偶数？（多选）","analyze":"偶数是能被2整除的数。","questionItems":[{"prefix":"A","content":"2","id":"A"},{"prefix":"B","content":"3","id":"B"},{"prefix":"C","content":"4","id":"C"},{"prefix":"D","content":"5","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (7, '{"titleContent":"以下哪些是质数？（多选）","analyze":"质数是只能被1和自身整除的数。","questionItems":[{"prefix":"A","content":"2","id":"A"},{"prefix":"B","content":"4","id":"B"},{"prefix":"C","content":"5","id":"C"},{"prefix":"D","content":"7","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (8, '{"titleContent":"1+1=2","analyze":"1+1确实等于2。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (9, '{"titleContent":"2×3=5","analyze":"2×3=6，不等于5。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (10, '{"titleContent":"请填空：3+___=7","analyze":"3+4=7，所以答案是4。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (11, '{"titleContent":"请简述加法的交换律。","analyze":"加法的交换律是指：a+b=b+a，即两个数相加，交换加数的位置，和不变。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (12, '{"titleContent":"x+5=10，求x的值。","analyze":"x+5=10，移项得x=10-5=5。","questionItems":[{"prefix":"A","content":"3","id":"A"},{"prefix":"B","content":"4","id":"B"},{"prefix":"C","content":"5","id":"C"},{"prefix":"D","content":"6","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (13, '{"titleContent":"2x+3=9，求x的值。","analyze":"2x+3=9，移项得2x=6，所以x=3。","questionItems":[{"prefix":"A","content":"2","id":"A"},{"prefix":"B","content":"3","id":"B"},{"prefix":"C","content":"4","id":"C"},{"prefix":"D","content":"5","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (14, '{"titleContent":"以下哪些是一元一次方程？（多选）","analyze":"一元一次方程是只含有一个未知数，且未知数的最高次数为1的方程。","questionItems":[{"prefix":"A","content":"x+1=0","id":"A"},{"prefix":"B","content":"x²+1=0","id":"B"},{"prefix":"C","content":"2x-3=5","id":"C"},{"prefix":"D","content":"y+2=4","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (15, '{"titleContent":"x²=4，则x=2或x=-2","analyze":"x²=4，开平方得x=±2，所以x=2或x=-2。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (16, '{"titleContent":"请填空：x²-4=0，则x=___或x=___","analyze":"x²-4=0，因式分解得(x+2)(x-2)=0，所以x=2或x=-2。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (17, '{"titleContent":"请解释什么是二次方程。","analyze":"二次方程是未知数的最高次数为2的方程，一般形式为ax²+bx+c=0（a≠0）。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (18, '{"titleContent":"《静夜思》的作者是谁？","analyze":"《静夜思》是唐代诗人李白的作品。","questionItems":[{"prefix":"A","content":"杜甫","id":"A"},{"prefix":"B","content":"李白","id":"B"},{"prefix":"C","content":"白居易","id":"C"},{"prefix":"D","content":"王维","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (19, '{"titleContent":"床前明月光，下一句是？","analyze":"床前明月光，疑是地上霜。","questionItems":[{"prefix":"A","content":"疑是地上霜","id":"A"},{"prefix":"B","content":"举头望明月","id":"B"},{"prefix":"C","content":"低头思故乡","id":"C"},{"prefix":"D","content":"春眠不觉晓","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (20, '{"titleContent":"以下哪些是李白的作品？（多选）","analyze":"李白是唐代著名诗人，作品众多。","questionItems":[{"prefix":"A","content":"《静夜思》","id":"A"},{"prefix":"B","content":"《将进酒》","id":"B"},{"prefix":"C","content":"《春晓》","id":"C"},{"prefix":"D","content":"《望庐山瀑布》","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (21, '{"titleContent":"《静夜思》是李白的作品","analyze":"《静夜思》确实是李白的作品。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (22, '{"titleContent":"请填空：床前___，疑是地上霜。","analyze":"床前明月光，疑是地上霜。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (23, '{"titleContent":"请简述《静夜思》的主题思想。","analyze":"《静夜思》表达了诗人对故乡的思念之情，通过描写夜晚的月光，抒发了游子思乡的深切情感。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (24, '{"titleContent":"Hello的汉语意思是？","analyze":"Hello是英语中的问候语，意思是"你好"。","questionItems":[{"prefix":"A","content":"再见","id":"A"},{"prefix":"B","content":"你好","id":"B"},{"prefix":"C","content":"谢谢","id":"C"},{"prefix":"D","content":"对不起","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (25, '{"titleContent":"Apple的汉语意思是？","analyze":"Apple是英语单词，意思是"苹果"。","questionItems":[{"prefix":"A","content":"香蕉","id":"A"},{"prefix":"B","content":"苹果","id":"B"},{"prefix":"C","content":"橙子","id":"C"},{"prefix":"D","content":"梨子","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (26, '{"titleContent":"以下哪些是颜色单词？（多选）","analyze":"颜色单词包括red、blue、green等。","questionItems":[{"prefix":"A","content":"red","id":"A"},{"prefix":"B","content":"book","id":"B"},{"prefix":"C","content":"blue","id":"C"},{"prefix":"D","content":"green","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (27, '{"titleContent":"Hello是英语单词","analyze":"Hello确实是英语单词。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (28, '{"titleContent":"请填空：I ___ a student.","analyze":"I am a student. 我是学生。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (29, '{"titleContent":"请用英语介绍你自己。","analyze":"可以用My name is... I am... years old. I like...等句型介绍自己。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (30, '{"titleContent":"速度的单位是什么？","analyze":"速度的单位是米每秒(m/s)或千米每小时(km/h)。","questionItems":[{"prefix":"A","content":"米/秒","id":"A"},{"prefix":"B","content":"千克","id":"B"},{"prefix":"C","content":"牛顿","id":"C"},{"prefix":"D","content":"焦耳","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (31, '{"titleContent":"以下哪些是物理量？（多选）","analyze":"物理量包括速度、质量、力等。","questionItems":[{"prefix":"A","content":"速度","id":"A"},{"prefix":"B","content":"颜色","id":"B"},{"prefix":"C","content":"质量","id":"C"},{"prefix":"D","content":"力","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (32, '{"titleContent":"重力加速度约为9.8m/s²","analyze":"在地球表面，重力加速度约为9.8m/s²。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (33, '{"titleContent":"请填空：F=___，其中F是力，m是质量，a是加速度。","analyze":"牛顿第二定律：F=ma。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (34, '{"titleContent":"请解释什么是加速度。","analyze":"加速度是描述物体速度变化快慢的物理量，单位是m/s²。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (35, '{"titleContent":"水的化学式是什么？","analyze":"水的化学式是H₂O，由两个氢原子和一个氧原子组成。","questionItems":[{"prefix":"A","content":"H₂O","id":"A"},{"prefix":"B","content":"CO₂","id":"B"},{"prefix":"C","content":"O₂","id":"C"},{"prefix":"D","content":"H₂","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (36, '{"titleContent":"以下哪些是化合物？（多选）","analyze":"化合物是由不同元素组成的纯净物。","questionItems":[{"prefix":"A","content":"H₂O","id":"A"},{"prefix":"B","content":"O₂","id":"B"},{"prefix":"C","content":"CO₂","id":"C"},{"prefix":"D","content":"NaCl","id":"D"}]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (37, '{"titleContent":"H₂O是水的化学式","analyze":"H₂O确实是水的化学式。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (38, '{"titleContent":"请填空：2H₂+O₂→___","analyze":"2H₂+O₂→2H₂O，这是氢气和氧气反应生成水。","questionItems":[]}', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (39, '{"titleContent":"请解释什么是化学方程式。","analyze":"化学方程式是用化学式表示化学反应的式子，遵循质量守恒定律。","questionItems":[]}', '2024-01-01 10:00:00');

-- 试卷框架文本内容 (101-150)
INSERT INTO `t_text_content` VALUES (101, '[{"name":"单选题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2},{"id":3,"itemOrder":3}]},{"name":"多选题","questionItems":[{"id":6,"itemOrder":4},{"id":7,"itemOrder":5}]},{"name":"判断题","questionItems":[{"id":8,"itemOrder":6},{"id":9,"itemOrder":7}]},{"name":"填空题","questionItems":[{"id":10,"itemOrder":8}]},{"name":"简答题","questionItems":[{"id":11,"itemOrder":9}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (102, '[{"name":"单选题","questionItems":[{"id":12,"itemOrder":1},{"id":13,"itemOrder":2}]},{"name":"多选题","questionItems":[{"id":14,"itemOrder":3}]},{"name":"判断题","questionItems":[{"id":15,"itemOrder":4}]},{"name":"填空题","questionItems":[{"id":16,"itemOrder":5}]},{"name":"简答题","questionItems":[{"id":17,"itemOrder":6}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (103, '[{"name":"单选题","questionItems":[{"id":18,"itemOrder":1},{"id":19,"itemOrder":2}]},{"name":"多选题","questionItems":[{"id":20,"itemOrder":3}]},{"name":"判断题","questionItems":[{"id":21,"itemOrder":4}]},{"name":"填空题","questionItems":[{"id":22,"itemOrder":5}]},{"name":"简答题","questionItems":[{"id":23,"itemOrder":6}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (104, '[{"name":"单选题","questionItems":[{"id":24,"itemOrder":1},{"id":25,"itemOrder":2}]},{"name":"多选题","questionItems":[{"id":26,"itemOrder":3}]},{"name":"判断题","questionItems":[{"id":27,"itemOrder":4}]},{"name":"填空题","questionItems":[{"id":28,"itemOrder":5}]},{"name":"简答题","questionItems":[{"id":29,"itemOrder":6}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (105, '[{"name":"单选题","questionItems":[{"id":30,"itemOrder":1}]},{"name":"多选题","questionItems":[{"id":31,"itemOrder":2}]},{"name":"判断题","questionItems":[{"id":32,"itemOrder":3}]},{"name":"填空题","questionItems":[{"id":33,"itemOrder":4}]},{"name":"简答题","questionItems":[{"id":34,"itemOrder":5}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (106, '[{"name":"单选题","questionItems":[{"id":35,"itemOrder":1}]},{"name":"多选题","questionItems":[{"id":36,"itemOrder":2}]},{"name":"判断题","questionItems":[{"id":37,"itemOrder":3}]},{"name":"填空题","questionItems":[{"id":38,"itemOrder":4}]},{"name":"简答题","questionItems":[{"id":39,"itemOrder":5}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (107, '[{"name":"单选题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2},{"id":3,"itemOrder":3},{"id":4,"itemOrder":4},{"id":5,"itemOrder":5}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (108, '[{"name":"单选题","questionItems":[{"id":12,"itemOrder":1},{"id":13,"itemOrder":2}]},{"name":"多选题","questionItems":[{"id":14,"itemOrder":3}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (109, '[{"name":"单选题","questionItems":[{"id":18,"itemOrder":1},{"id":19,"itemOrder":2}]},{"name":"多选题","questionItems":[{"id":20,"itemOrder":3}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (110, '[{"name":"单选题","questionItems":[{"id":24,"itemOrder":1},{"id":25,"itemOrder":2}]},{"name":"多选题","questionItems":[{"id":26,"itemOrder":3}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (111, '[{"name":"单选题","questionItems":[{"id":30,"itemOrder":1}]},{"name":"多选题","questionItems":[{"id":31,"itemOrder":2}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (112, '[{"name":"单选题","questionItems":[{"id":35,"itemOrder":1}]},{"name":"多选题","questionItems":[{"id":36,"itemOrder":2}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (113, '[{"name":"判断题","questionItems":[{"id":8,"itemOrder":1},{"id":9,"itemOrder":2},{"id":15,"itemOrder":3},{"id":21,"itemOrder":4},{"id":27,"itemOrder":5},{"id":32,"itemOrder":6},{"id":37,"itemOrder":7}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (114, '[{"name":"填空题","questionItems":[{"id":10,"itemOrder":1},{"id":16,"itemOrder":2},{"id":22,"itemOrder":3},{"id":28,"itemOrder":4},{"id":33,"itemOrder":5},{"id":38,"itemOrder":6}]}]', '2024-01-01 10:00:00');
INSERT INTO `t_text_content` VALUES (115, '[{"name":"简答题","questionItems":[{"id":11,"itemOrder":1},{"id":17,"itemOrder":2},{"id":23,"itemOrder":3},{"id":29,"itemOrder":4},{"id":34,"itemOrder":5},{"id":39,"itemOrder":6}]}]', '2024-01-01 10:00:00');

-- 更多试卷框架文本内容 (116-150)
INSERT INTO `t_text_content` VALUES (116, '[{"name":"单选题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2},{"id":3,"itemOrder":3},{"id":4,"itemOrder":4},{"id":5,"itemOrder":5},{"id":12,"itemOrder":6},{"id":13,"itemOrder":7}]},{"name":"多选题","questionItems":[{"id":6,"itemOrder":8},{"id":7,"itemOrder":9},{"id":14,"itemOrder":10}]},{"name":"判断题","questionItems":[{"id":8,"itemOrder":11},{"id":9,"itemOrder":12},{"id":15,"itemOrder":13}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (117, '[{"name":"单选题","questionItems":[{"id":18,"itemOrder":1},{"id":19,"itemOrder":2},{"id":24,"itemOrder":3},{"id":25,"itemOrder":4}]},{"name":"多选题","questionItems":[{"id":20,"itemOrder":5},{"id":26,"itemOrder":6}]},{"name":"判断题","questionItems":[{"id":21,"itemOrder":7},{"id":27,"itemOrder":8}]},{"name":"填空题","questionItems":[{"id":22,"itemOrder":9},{"id":28,"itemOrder":10}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (118, '[{"name":"单选题","questionItems":[{"id":30,"itemOrder":1},{"id":35,"itemOrder":2}]},{"name":"多选题","questionItems":[{"id":31,"itemOrder":3},{"id":36,"itemOrder":4}]},{"name":"判断题","questionItems":[{"id":32,"itemOrder":5},{"id":37,"itemOrder":6}]},{"name":"填空题","questionItems":[{"id":33,"itemOrder":7},{"id":38,"itemOrder":8}]},{"name":"简答题","questionItems":[{"id":34,"itemOrder":9},{"id":39,"itemOrder":10}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (119, '[{"name":"单选题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2},{"id":3,"itemOrder":3},{"id":4,"itemOrder":4},{"id":5,"itemOrder":5}]},{"name":"多选题","questionItems":[{"id":6,"itemOrder":6},{"id":7,"itemOrder":7}]},{"name":"判断题","questionItems":[{"id":8,"itemOrder":8},{"id":9,"itemOrder":9}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (120, '[{"name":"单选题","questionItems":[{"id":12,"itemOrder":1},{"id":13,"itemOrder":2},{"id":18,"itemOrder":3},{"id":19,"itemOrder":4}]},{"name":"多选题","questionItems":[{"id":14,"itemOrder":5},{"id":20,"itemOrder":6}]},{"name":"判断题","questionItems":[{"id":15,"itemOrder":7},{"id":21,"itemOrder":8}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (121, '[{"name":"单选题","questionItems":[{"id":24,"itemOrder":1},{"id":25,"itemOrder":2},{"id":30,"itemOrder":3},{"id":35,"itemOrder":4}]},{"name":"多选题","questionItems":[{"id":26,"itemOrder":5},{"id":31,"itemOrder":6},{"id":36,"itemOrder":7}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (122, '[{"name":"判断题","questionItems":[{"id":8,"itemOrder":1},{"id":9,"itemOrder":2},{"id":15,"itemOrder":3},{"id":21,"itemOrder":4},{"id":27,"itemOrder":5},{"id":32,"itemOrder":6},{"id":37,"itemOrder":7}]},{"name":"填空题","questionItems":[{"id":10,"itemOrder":8},{"id":16,"itemOrder":9},{"id":22,"itemOrder":10},{"id":28,"itemOrder":11},{"id":33,"itemOrder":12},{"id":38,"itemOrder":13}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (123, '[{"name":"单选题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2},{"id":3,"itemOrder":3}]},{"name":"多选题","questionItems":[{"id":6,"itemOrder":4},{"id":7,"itemOrder":5}]},{"name":"判断题","questionItems":[{"id":8,"itemOrder":6},{"id":9,"itemOrder":7}]},{"name":"填空题","questionItems":[{"id":10,"itemOrder":8}]},{"name":"简答题","questionItems":[{"id":11,"itemOrder":9}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (124, '[{"name":"单选题","questionItems":[{"id":12,"itemOrder":1},{"id":13,"itemOrder":2}]},{"name":"多选题","questionItems":[{"id":14,"itemOrder":3}]},{"name":"判断题","questionItems":[{"id":15,"itemOrder":4}]},{"name":"填空题","questionItems":[{"id":16,"itemOrder":5}]},{"name":"简答题","questionItems":[{"id":17,"itemOrder":6}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (125, '[{"name":"单选题","questionItems":[{"id":18,"itemOrder":1},{"id":19,"itemOrder":2}]},{"name":"多选题","questionItems":[{"id":20,"itemOrder":3}]},{"name":"判断题","questionItems":[{"id":21,"itemOrder":4}]},{"name":"填空题","questionItems":[{"id":22,"itemOrder":5}]},{"name":"简答题","questionItems":[{"id":23,"itemOrder":6}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (126, '[{"name":"单选题","questionItems":[{"id":24,"itemOrder":1},{"id":25,"itemOrder":2}]},{"name":"多选题","questionItems":[{"id":26,"itemOrder":3}]},{"name":"判断题","questionItems":[{"id":27,"itemOrder":4}]},{"name":"填空题","questionItems":[{"id":28,"itemOrder":5}]},{"name":"简答题","questionItems":[{"id":29,"itemOrder":6}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (127, '[{"name":"单选题","questionItems":[{"id":30,"itemOrder":1}]},{"name":"多选题","questionItems":[{"id":31,"itemOrder":2}]},{"name":"判断题","questionItems":[{"id":32,"itemOrder":3}]},{"name":"填空题","questionItems":[{"id":33,"itemOrder":4}]},{"name":"简答题","questionItems":[{"id":34,"itemOrder":5}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (128, '[{"name":"单选题","questionItems":[{"id":35,"itemOrder":1}]},{"name":"多选题","questionItems":[{"id":36,"itemOrder":2}]},{"name":"判断题","questionItems":[{"id":37,"itemOrder":3}]},{"name":"填空题","questionItems":[{"id":38,"itemOrder":4}]},{"name":"简答题","questionItems":[{"id":39,"itemOrder":5}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (129, '[{"name":"单选题","questionItems":[{"id":1,"itemOrder":1},{"id":2,"itemOrder":2},{"id":3,"itemOrder":3},{"id":4,"itemOrder":4},{"id":5,"itemOrder":5},{"id":12,"itemOrder":6},{"id":13,"itemOrder":7}]}]', '2025-12-12 10:00:00');
INSERT INTO `t_text_content` VALUES (130, '[{"name":"多选题","questionItems":[{"id":6,"itemOrder":1},{"id":7,"itemOrder":2},{"id":14,"itemOrder":3},{"id":20,"itemOrder":4},{"id":26,"itemOrder":5},{"id":31,"itemOrder":6},{"id":36,"itemOrder":7}]}]', '2025-12-12 10:00:00');

-- ----------------------------
-- 测试数据：题目表
-- ----------------------------
-- 数学题目 (1-17)
INSERT INTO `t_question` VALUES (1, 1, 1, 5, 1, 1, 'B', 1, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (2, 1, 1, 5, 1, 1, 'B', 2, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (3, 1, 1, 5, 1, 1, 'C', 3, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (4, 1, 1, 5, 1, 1, 'C', 4, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (5, 1, 1, 5, 1, 1, 'B', 5, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (6, 2, 1, 10, 1, 2, 'A,C', 6, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (7, 2, 1, 10, 1, 2, 'A,C,D', 7, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (8, 3, 1, 5, 1, 1, 'true', 8, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (9, 3, 1, 5, 1, 1, 'false', 9, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (10, 4, 1, 5, 1, 1, '4', 10, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (11, 5, 1, 10, 1, 3, '加法的交换律是指：a+b=b+a，即两个数相加，交换加数的位置，和不变。', 11, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (12, 1, 4, 5, 7, 2, 'C', 12, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (13, 1, 4, 5, 7, 2, 'B', 13, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (14, 2, 4, 10, 7, 2, 'A,C', 14, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (15, 3, 4, 5, 7, 2, 'true', 15, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (16, 4, 4, 5, 7, 2, '2,-2', 16, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (17, 5, 4, 10, 7, 3, '二次方程是未知数的最高次数为2的方程，一般形式为ax²+bx+c=0（a≠0）。', 17, 2, 1, '2024-01-01 10:00:00', b'0');

-- 语文题目 (18-23)
INSERT INTO `t_question` VALUES (18, 1, 2, 5, 1, 1, 'B', 18, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (19, 1, 2, 5, 1, 1, 'A', 19, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (20, 2, 2, 10, 1, 2, 'A,B,D', 20, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (21, 3, 2, 5, 1, 1, 'true', 21, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (22, 4, 2, 5, 1, 1, '明月光', 22, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (23, 5, 2, 10, 1, 3, '《静夜思》表达了诗人对故乡的思念之情，通过描写夜晚的月光，抒发了游子思乡的深切情感。', 23, 2, 1, '2024-01-01 10:00:00', b'0');

-- 英语题目 (24-29)
INSERT INTO `t_question` VALUES (24, 1, 3, 5, 1, 1, 'B', 24, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (25, 1, 3, 5, 1, 1, 'B', 25, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (26, 2, 3, 10, 1, 2, 'A,C,D', 26, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (27, 3, 3, 5, 1, 1, 'true', 27, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (28, 4, 3, 5, 1, 1, 'am', 28, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (29, 5, 3, 10, 1, 3, 'My name is... I am... years old. I like...', 29, 2, 1, '2024-01-01 10:00:00', b'0');

-- 物理题目 (30-34)
INSERT INTO `t_question` VALUES (30, 1, 7, 5, 8, 2, 'A', 30, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (31, 2, 7, 10, 8, 2, 'A,C,D', 31, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (32, 3, 7, 5, 8, 2, 'true', 32, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (33, 4, 7, 5, 8, 2, 'ma', 33, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (34, 5, 7, 10, 8, 3, '加速度是描述物体速度变化快慢的物理量，单位是m/s²。', 34, 2, 1, '2024-01-01 10:00:00', b'0');

-- 化学题目 (35-39)
INSERT INTO `t_question` VALUES (35, 1, 12, 5, 10, 2, 'A', 35, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (36, 2, 12, 10, 10, 2, 'A,C,D', 36, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (37, 3, 12, 5, 10, 2, 'true', 37, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (38, 4, 12, 5, 10, 2, '2H₂O', 38, 2, 1, '2024-01-01 10:00:00', b'0');
INSERT INTO `t_question` VALUES (39, 5, 12, 10, 10, 3, '化学方程式是用化学式表示化学反应的式子，遵循质量守恒定律。', 39, 2, 1, '2024-01-01 10:00:00', b'0');

-- ----------------------------
-- 测试数据：试卷表
-- ----------------------------
INSERT INTO `t_exam_paper` VALUES (1, '小学数学基础测试卷', 1, 1, 1, 60, 9, 60, NULL, NULL, 101, 2, '2024-01-01 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (2, '初中数学综合测试卷', 4, 1, 7, 50, 6, 90, NULL, NULL, 102, 2, '2024-01-01 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (3, '小学语文诗词测试卷', 2, 1, 1, 50, 6, 60, NULL, NULL, 103, 2, '2024-01-01 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (4, '小学英语基础测试卷', 3, 1, 1, 50, 6, 60, NULL, NULL, 104, 2, '2024-01-01 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (5, '初中物理基础测试卷', 7, 1, 8, 40, 5, 60, NULL, NULL, 105, 2, '2024-01-01 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (6, '高中化学基础测试卷', 12, 1, 10, 40, 5, 60, NULL, NULL, 106, 2, '2024-01-01 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (7, '小学数学专项练习-计算题', 1, 1, 1, 25, 5, 30, NULL, NULL, 107, 2, '2024-01-02 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (8, '初中数学专项练习-方程', 4, 1, 7, 20, 3, 30, NULL, NULL, 108, 2, '2024-01-02 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (9, '小学语文专项练习-古诗词', 2, 1, 1, 20, 3, 30, NULL, NULL, 109, 2, '2024-01-02 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (10, '小学英语专项练习-词汇', 3, 1, 1, 20, 3, 30, NULL, NULL, 110, 2, '2024-01-02 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (11, '初中物理专项练习-基础概念', 7, 1, 8, 20, 2, 30, NULL, NULL, 111, 2, '2024-01-02 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (12, '高中化学专项练习-化学式', 12, 1, 10, 20, 2, 30, NULL, NULL, 112, 2, '2024-01-02 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (13, '判断题专项练习', 1, 1, 1, 35, 7, 40, NULL, NULL, 113, 2, '2024-01-03 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (14, '填空题专项练习', 1, 1, 1, 30, 6, 40, NULL, NULL, 114, 2, '2024-01-03 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (15, '简答题专项练习', 1, 1, 1, 60, 6, 90, NULL, NULL, 115, 2, '2024-01-03 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (16, '时段试卷-数学测试', 1, 4, 1, 60, 9, 60, '2024-01-10 08:00:00', '2024-01-10 18:00:00', 101, 2, '2024-01-05 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (17, '时段试卷-语文测试', 2, 4, 1, 50, 6, 60, '2024-01-10 08:00:00', '2024-01-10 18:00:00', 103, 2, '2024-01-05 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (18, '时段试卷-英语测试', 3, 4, 1, 50, 6, 60, '2024-01-10 08:00:00', '2024-01-10 18:00:00', 104, 2, '2024-01-05 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (19, '时段试卷-物理测试', 7, 4, 8, 40, 5, 60, '2024-01-15 08:00:00', '2024-01-15 20:00:00', 105, 2, '2024-01-05 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (20, '时段试卷-化学测试', 12, 4, 10, 40, 5, 60, '2024-01-15 08:00:00', '2024-01-15 20:00:00', 106, 2, '2024-01-05 10:00:00', b'0', NULL);

-- 2025年12月12日的试卷数据
INSERT INTO `t_exam_paper` VALUES (21, '2025年12月数学综合测试卷', 1, 1, 1, 70, 13, 90, NULL, NULL, 116, 2, '2025-12-12 08:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (22, '2025年12月语文英语综合测试卷', 2, 1, 1, 60, 10, 80, NULL, NULL, 117, 2, '2025-12-12 08:30:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (23, '2025年12月物理化学综合测试卷', 7, 1, 8, 50, 10, 70, NULL, NULL, 118, 2, '2025-12-12 09:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (24, '2025年12月小学数学月考试卷', 1, 1, 1, 45, 9, 60, NULL, NULL, 119, 2, '2025-12-12 09:30:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (25, '2025年12月初中数学月考试卷', 4, 1, 7, 50, 8, 75, NULL, NULL, 120, 2, '2025-12-12 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (26, '2025年12月英语物理化学综合卷', 3, 1, 1, 55, 9, 80, NULL, NULL, 121, 2, '2025-12-12 10:30:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (27, '2025年12月判断题填空题专项测试', 1, 1, 1, 65, 13, 90, NULL, NULL, 122, 2, '2025-12-12 11:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (28, '2025年12月小学数学期末模拟卷', 1, 1, 1, 60, 9, 90, NULL, NULL, 123, 2, '2025-12-12 11:30:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (29, '2025年12月初中数学期末模拟卷', 4, 1, 7, 50, 6, 90, NULL, NULL, 124, 2, '2025-12-12 12:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (30, '2025年12月小学语文期末模拟卷', 2, 1, 1, 50, 6, 75, NULL, NULL, 125, 2, '2025-12-12 12:30:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (31, '2025年12月小学英语期末模拟卷', 3, 1, 1, 50, 6, 75, NULL, NULL, 126, 2, '2025-12-12 13:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (32, '2025年12月初中物理期末模拟卷', 7, 1, 8, 40, 5, 60, NULL, NULL, 127, 2, '2025-12-12 13:30:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (33, '2025年12月高中化学期末模拟卷', 12, 1, 10, 40, 5, 60, NULL, NULL, 128, 2, '2025-12-12 14:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (34, '2025年12月数学单选题专项训练', 1, 1, 1, 35, 7, 45, NULL, NULL, 129, 2, '2025-12-12 14:30:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (35, '2025年12月多选题专项训练', 1, 1, 1, 70, 7, 60, NULL, NULL, 130, 2, '2025-12-12 15:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (36, '2025年12月时段试卷-数学期末考试', 1, 4, 1, 60, 9, 90, '2025-12-12 08:00:00', '2025-12-12 18:00:00', 101, 2, '2025-12-12 08:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (37, '2025年12月时段试卷-语文期末考试', 2, 4, 1, 50, 6, 75, '2025-12-12 08:00:00', '2025-12-12 18:00:00', 103, 2, '2025-12-12 08:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (38, '2025年12月时段试卷-英语期末考试', 3, 4, 1, 50, 6, 75, '2025-12-12 08:00:00', '2025-12-12 18:00:00', 104, 2, '2025-12-12 08:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (39, '2025年12月时段试卷-物理期末考试', 7, 4, 8, 40, 5, 60, '2025-12-12 08:00:00', '2025-12-12 20:00:00', 105, 2, '2025-12-12 08:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (40, '2025年12月时段试卷-化学期末考试', 12, 4, 10, 40, 5, 60, '2025-12-12 08:00:00', '2025-12-12 20:00:00', 106, 2, '2025-12-12 08:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (41, '2025年12月时段试卷-数学综合测试', 4, 4, 7, 50, 6, 90, '2025-12-12 09:00:00', '2025-12-12 21:00:00', 102, 2, '2025-12-12 09:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (42, '2025年12月时段试卷-全科综合测试', 1, 4, 1, 80, 15, 120, '2025-12-12 10:00:00', '2025-12-12 22:00:00', 116, 2, '2025-12-12 10:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (43, '2025年12月时段试卷-文理综合测试', 2, 4, 1, 70, 12, 100, '2025-12-12 11:00:00', '2025-12-12 23:00:00', 117, 2, '2025-12-12 11:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (44, '2025年12月时段试卷-理科综合测试', 7, 4, 8, 60, 10, 90, '2025-12-12 12:00:00', '2025-12-12 23:59:59', 118, 2, '2025-12-12 12:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (45, '2025年12月固定试卷-数学提高卷', 1, 1, 1, 65, 11, 100, NULL, NULL, 116, 2, '2025-12-12 15:30:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (46, '2025年12月固定试卷-语文提高卷', 2, 1, 1, 55, 9, 85, NULL, NULL, 117, 2, '2025-12-12 16:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (47, '2025年12月固定试卷-英语提高卷', 3, 1, 1, 55, 9, 85, NULL, NULL, 104, 2, '2025-12-12 16:30:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (48, '2025年12月固定试卷-物理提高卷', 7, 1, 8, 45, 7, 70, NULL, NULL, 105, 2, '2025-12-12 17:00:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (49, '2025年12月固定试卷-化学提高卷', 12, 1, 10, 45, 7, 70, NULL, NULL, 106, 2, '2025-12-12 17:30:00', b'0', NULL);
INSERT INTO `t_exam_paper` VALUES (50, '2025年12月固定试卷-综合能力测试', 1, 1, 1, 75, 13, 110, NULL, NULL, 116, 2, '2025-12-12 18:00:00', b'0', NULL);

-- ----------------------------
-- 测试数据：试卷答案表
-- ----------------------------
INSERT INTO `t_exam_paper_answer` VALUES (1, 1, '小学数学基础测试卷', 1, 1, 55, 55, 60, 8, 9, 1800, 2, 1, '2024-01-01 14:30:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (2, 1, '小学数学基础测试卷', 1, 1, 48, 48, 60, 7, 9, 2100, 2, 1, '2024-01-01 15:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (3, 2, '初中数学综合测试卷', 1, 4, 42, 42, 50, 5, 6, 3600, 2, 1, '2024-01-01 16:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (4, 3, '小学语文诗词测试卷', 1, 2, 35, NULL, 50, 0, 6, 2400, 1, 1, '2024-01-01 17:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (5, 4, '小学英语基础测试卷', 1, 3, 40, 40, 50, 5, 6, 1800, 2, 1, '2024-01-02 09:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (6, 5, '初中物理基础测试卷', 1, 7, 30, NULL, 40, 0, 5, 2100, 1, 1, '2024-01-02 10:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (7, 7, '小学数学专项练习-计算题', 1, 1, 20, 20, 25, 4, 5, 1200, 2, 1, '2024-01-02 11:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (8, 8, '初中数学专项练习-方程', 1, 4, 15, 15, 20, 2, 3, 900, 2, 1, '2024-01-02 12:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (9, 13, '判断题专项练习', 1, 1, 28, 28, 35, 6, 7, 1500, 2, 1, '2024-01-03 10:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (10, 14, '填空题专项练习', 1, 1, 25, NULL, 30, 0, 6, 1800, 1, 1, '2024-01-03 11:00:00', NULL);

-- 2025年12月12日的试卷答案数据
INSERT INTO `t_exam_paper_answer` VALUES (11, 21, '2025年12月数学综合测试卷', 1, 1, 65, 65, 70, 11, 13, 4800, 2, 1, '2025-12-12 09:30:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (12, 22, '2025年12月语文英语综合测试卷', 1, 2, 52, NULL, 60, 0, 10, 3600, 1, 1, '2025-12-12 10:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (13, 23, '2025年12月物理化学综合测试卷', 1, 7, 45, 45, 50, 8, 10, 3600, 2, 1, '2025-12-12 10:30:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (14, 24, '2025年12月小学数学月考试卷', 1, 1, 40, 40, 45, 8, 9, 3000, 2, 1, '2025-12-12 11:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (15, 25, '2025年12月初中数学月考试卷', 1, 4, 46, 46, 50, 7, 8, 3600, 2, 1, '2025-12-12 11:30:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (16, 28, '2025年12月小学数学期末模拟卷', 1, 1, 55, 55, 60, 8, 9, 4800, 2, 1, '2025-12-12 12:30:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (17, 29, '2025年12月初中数学期末模拟卷', 1, 4, 45, 45, 50, 5, 6, 4500, 2, 1, '2025-12-12 13:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (18, 30, '2025年12月小学语文期末模拟卷', 1, 2, 42, NULL, 50, 0, 6, 3600, 1, 1, '2025-12-12 13:30:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (19, 31, '2025年12月小学英语期末模拟卷', 1, 3, 45, 45, 50, 5, 6, 3600, 2, 1, '2025-12-12 14:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (20, 34, '2025年12月数学单选题专项训练', 1, 1, 30, 30, 35, 6, 7, 2400, 2, 1, '2025-12-12 15:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (21, 35, '2025年12月多选题专项训练', 1, 1, 60, 60, 70, 6, 7, 3000, 2, 1, '2025-12-12 15:30:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (22, 45, '2025年12月固定试卷-数学提高卷', 1, 1, 58, 58, 65, 10, 11, 5400, 2, 1, '2025-12-12 16:30:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (23, 46, '2025年12月固定试卷-语文提高卷', 1, 2, 48, NULL, 55, 0, 9, 4500, 1, 1, '2025-12-12 17:00:00', NULL);
INSERT INTO `t_exam_paper_answer` VALUES (24, 50, '2025年12月固定试卷-综合能力测试', 1, 1, 68, 68, 75, 12, 13, 6000, 2, 1, '2025-12-12 18:30:00', NULL);

-- ----------------------------
-- 测试数据：试卷题目客户答案表
-- ----------------------------
-- 试卷1的答案详情
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (1, 1, 1, 1, 1, 1, 5, 5, 1, 'B', NULL, b'1', 1, '2024-01-01 14:30:00', 1);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (2, 2, 1, 1, 1, 1, 5, 5, 2, 'B', NULL, b'1', 1, '2024-01-01 14:30:00', 2);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (3, 3, 1, 1, 1, 1, 5, 5, 3, 'C', NULL, b'1', 1, '2024-01-01 14:30:00', 3);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (4, 6, 1, 1, 2, 1, 10, 10, 6, 'A,C', NULL, b'1', 1, '2024-01-01 14:30:00', 4);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (5, 7, 1, 1, 2, 1, 8, 10, 7, 'A,C', NULL, b'0', 1, '2024-01-01 14:30:00', 5);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (6, 8, 1, 1, 3, 1, 5, 5, 8, 'true', NULL, b'1', 1, '2024-01-01 14:30:00', 6);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (7, 9, 1, 1, 3, 1, 5, 5, 9, 'false', NULL, b'1', 1, '2024-01-01 14:30:00', 7);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (8, 10, 1, 1, 4, 1, 5, 5, 10, '4', NULL, b'1', 1, '2024-01-01 14:30:00', 8);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (9, 11, 1, 1, 5, 1, 10, 10, 11, NULL, 201, b'1', 1, '2024-01-01 14:30:00', 9);

-- 试卷2的答案详情
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (10, 12, 2, 3, 1, 4, 5, 5, 12, 'C', NULL, b'1', 1, '2024-01-01 16:00:00', 1);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (11, 13, 2, 3, 1, 4, 5, 5, 13, 'B', NULL, b'1', 1, '2024-01-01 16:00:00', 2);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (12, 14, 2, 3, 2, 4, 10, 10, 14, 'A,C', NULL, b'1', 1, '2024-01-01 16:00:00', 3);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (13, 15, 2, 3, 3, 4, 5, 5, 15, 'true', NULL, b'1', 1, '2024-01-01 16:00:00', 4);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (14, 16, 2, 3, 4, 4, 5, 5, 16, '2,-2', NULL, b'1', 1, '2024-01-01 16:00:00', 5);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (15, 17, 2, 3, 5, 4, 12, 10, 17, NULL, 202, b'1', 1, '2024-01-01 16:00:00', 6);

-- 试卷3的答案详情（待批改）
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (16, 18, 3, 4, 1, 2, NULL, 5, 18, 'B', NULL, NULL, 1, '2024-01-01 17:00:00', 1);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (17, 19, 3, 4, 1, 2, NULL, 5, 19, 'A', NULL, NULL, 1, '2024-01-01 17:00:00', 2);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (18, 20, 3, 4, 2, 2, NULL, 10, 20, 'A,B', NULL, NULL, 1, '2024-01-01 17:00:00', 3);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (19, 21, 3, 4, 3, 2, NULL, 5, 21, 'true', NULL, NULL, 1, '2024-01-01 17:00:00', 4);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (20, 22, 3, 4, 4, 2, NULL, 5, 22, '明月光', NULL, NULL, 1, '2024-01-01 17:00:00', 5);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (21, 23, 3, 4, 5, 2, NULL, 10, 23, NULL, 203, NULL, 1, '2024-01-01 17:00:00', 6);

-- 试卷5的答案详情（待批改）
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (22, 30, 5, 6, 1, 7, NULL, 5, 30, 'A', NULL, NULL, 1, '2024-01-02 10:00:00', 1);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (23, 31, 5, 6, 2, 7, NULL, 10, 31, 'A,C', NULL, NULL, 1, '2024-01-02 10:00:00', 2);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (24, 32, 5, 6, 3, 7, NULL, 5, 32, 'true', NULL, NULL, 1, '2024-01-02 10:00:00', 3);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (25, 33, 5, 6, 4, 7, NULL, 5, 33, 'ma', NULL, NULL, 1, '2024-01-02 10:00:00', 4);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (26, 34, 5, 6, 5, 7, NULL, 10, 34, NULL, 204, NULL, 1, '2024-01-02 10:00:00', 5);

-- 试卷14的答案详情（待批改）
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (27, 10, 14, 10, 4, 1, NULL, 5, 10, '4', NULL, NULL, 1, '2024-01-03 11:00:00', 1);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (28, 16, 14, 10, 4, 4, NULL, 5, 16, '2,-2', NULL, NULL, 1, '2024-01-03 11:00:00', 2);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (29, 22, 14, 10, 4, 2, NULL, 5, 22, '明月光', NULL, NULL, 1, '2024-01-03 11:00:00', 3);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (30, 28, 14, 10, 4, 3, NULL, 5, 28, 'am', NULL, NULL, 1, '2024-01-03 11:00:00', 4);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (31, 33, 14, 10, 4, 7, NULL, 5, 33, 'ma', NULL, NULL, 1, '2024-01-03 11:00:00', 5);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (32, 38, 14, 10, 4, 12, NULL, 5, 38, '2H₂O', NULL, NULL, 1, '2024-01-03 11:00:00', 6);

-- 2025年12月12日的试卷答案详情
-- 试卷21的答案详情
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (33, 1, 21, 11, 1, 1, 5, 5, 1, 'B', NULL, b'1', 1, '2025-12-12 09:30:00', 1);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (34, 2, 21, 11, 1, 1, 5, 5, 2, 'B', NULL, b'1', 1, '2025-12-12 09:30:00', 2);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (35, 3, 21, 11, 1, 1, 5, 5, 3, 'C', NULL, b'1', 1, '2025-12-12 09:30:00', 3);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (36, 4, 21, 11, 1, 1, 5, 5, 4, 'C', NULL, b'1', 1, '2025-12-12 09:30:00', 4);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (37, 5, 21, 11, 1, 1, 5, 5, 5, 'B', NULL, b'1', 1, '2025-12-12 09:30:00', 5);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (38, 12, 21, 11, 1, 1, 5, 5, 12, 'C', NULL, b'1', 1, '2025-12-12 09:30:00', 6);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (39, 13, 21, 11, 1, 1, 5, 5, 13, 'B', NULL, b'1', 1, '2025-12-12 09:30:00', 7);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (40, 6, 21, 11, 2, 1, 10, 10, 6, 'A,C', NULL, b'1', 1, '2025-12-12 09:30:00', 8);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (41, 7, 21, 11, 2, 1, 8, 10, 7, 'A,C', NULL, b'0', 1, '2025-12-12 09:30:00', 9);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (42, 14, 21, 11, 2, 1, 10, 10, 14, 'A,C', NULL, b'1', 1, '2025-12-12 09:30:00', 10);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (43, 8, 21, 11, 3, 1, 5, 5, 8, 'true', NULL, b'1', 1, '2025-12-12 09:30:00', 11);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (44, 9, 21, 11, 3, 1, 5, 5, 9, 'false', NULL, b'1', 1, '2025-12-12 09:30:00', 12);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (45, 15, 21, 11, 3, 1, 5, 5, 15, 'true', NULL, b'1', 1, '2025-12-12 09:30:00', 13);

-- 试卷22的答案详情（待批改）
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (46, 18, 22, 12, 1, 2, NULL, 5, 18, 'B', NULL, NULL, 1, '2025-12-12 10:00:00', 1);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (47, 19, 22, 12, 1, 2, NULL, 5, 19, 'A', NULL, NULL, 1, '2025-12-12 10:00:00', 2);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (48, 24, 22, 12, 1, 3, NULL, 5, 24, 'B', NULL, NULL, 1, '2025-12-12 10:00:00', 3);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (49, 25, 22, 12, 1, 3, NULL, 5, 25, 'B', NULL, NULL, 1, '2025-12-12 10:00:00', 4);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (50, 20, 22, 12, 2, 2, NULL, 10, 20, 'A,B', NULL, NULL, 1, '2025-12-12 10:00:00', 5);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (51, 26, 22, 12, 2, 3, NULL, 10, 26, 'A,C', NULL, NULL, 1, '2025-12-12 10:00:00', 6);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (52, 21, 22, 12, 3, 2, NULL, 5, 21, 'true', NULL, NULL, 1, '2025-12-12 10:00:00', 7);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (53, 27, 22, 12, 3, 3, NULL, 5, 27, 'true', NULL, NULL, 1, '2025-12-12 10:00:00', 8);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (54, 22, 22, 12, 4, 2, NULL, 5, 22, '明月光', NULL, NULL, 1, '2025-12-12 10:00:00', 9);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (55, 28, 22, 12, 4, 3, NULL, 5, 28, 'am', NULL, NULL, 1, '2025-12-12 10:00:00', 10);

-- 试卷23的答案详情
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (56, 30, 23, 13, 1, 7, 5, 5, 30, 'A', NULL, b'1', 1, '2025-12-12 10:30:00', 1);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (57, 35, 23, 13, 1, 12, 5, 5, 35, 'A', NULL, b'1', 1, '2025-12-12 10:30:00', 2);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (58, 31, 23, 13, 2, 7, 10, 10, 31, 'A,C,D', NULL, b'1', 1, '2025-12-12 10:30:00', 3);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (59, 36, 23, 13, 2, 12, 10, 10, 36, 'A,C,D', NULL, b'1', 1, '2025-12-12 10:30:00', 4);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (60, 32, 23, 13, 3, 7, 5, 5, 32, 'true', NULL, b'1', 1, '2025-12-12 10:30:00', 5);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (61, 37, 23, 13, 3, 12, 5, 5, 37, 'true', NULL, b'1', 1, '2025-12-12 10:30:00', 6);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (62, 33, 23, 13, 4, 7, 5, 5, 33, 'ma', NULL, b'1', 1, '2025-12-12 10:30:00', 7);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (63, 38, 23, 13, 4, 12, 5, 5, 38, '2H₂O', NULL, b'1', 1, '2025-12-12 10:30:00', 8);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (64, 34, 23, 13, 5, 7, 10, 10, 34, NULL, 204, b'1', 1, '2025-12-12 10:30:00', 9);
INSERT INTO `t_exam_paper_question_customer_answer` VALUES (65, 39, 23, 13, 5, 12, 10, 10, 39, NULL, 205, b'1', 1, '2025-12-12 10:30:00', 10);

-- 简答题文本内容 (201-205)
INSERT INTO `t_text_content` VALUES (201, '加法的交换律是指：a+b=b+a，即两个数相加，交换加数的位置，和不变。', '2024-01-01 14:30:00');
INSERT INTO `t_text_content` VALUES (202, '二次方程是未知数的最高次数为2的方程，一般形式为ax²+bx+c=0（a≠0）。', '2024-01-01 16:00:00');
INSERT INTO `t_text_content` VALUES (203, '《静夜思》表达了诗人对故乡的思念之情，通过描写夜晚的月光，抒发了游子思乡的深切情感。', '2024-01-01 17:00:00');
INSERT INTO `t_text_content` VALUES (204, '加速度是描述物体速度变化快慢的物理量，单位是m/s²。', '2024-01-02 10:00:00');
INSERT INTO `t_text_content` VALUES (205, '化学方程式是用化学式表示化学反应的式子，遵循质量守恒定律。', '2025-12-12 10:30:00');

-- ----------------------------
-- 测试数据：消息表
-- ----------------------------
INSERT INTO `t_message` VALUES (1, '欢迎使用在线考试系统', '欢迎使用在线考试系统，祝您考试顺利！', '2024-01-01 09:00:00', 2, 'admin', '管理员', 1, 1);
INSERT INTO `t_message` VALUES (2, '新试卷发布通知', '小学数学基础测试卷已发布，请及时参加考试。', '2024-01-01 10:00:00', 2, 'admin', '管理员', 1, 1);
INSERT INTO `t_message` VALUES (3, '考试时间提醒', '时段试卷-数学测试将在2024-01-10开始，请做好准备。', '2024-01-05 10:00:00', 2, 'admin', '管理员', 1, 0);

-- ----------------------------
-- 测试数据：消息用户表
-- ----------------------------
INSERT INTO `t_message_user` VALUES (1, 1, 1, 'student', '学生', b'1', '2024-01-01 09:00:00', '2024-01-01 09:05:00');
INSERT INTO `t_message_user` VALUES (2, 2, 1, 'student', '学生', b'1', '2024-01-01 10:00:00', '2024-01-01 10:10:00');
INSERT INTO `t_message_user` VALUES (3, 3, 1, 'student', '学生', b'0', '2024-01-05 10:00:00', NULL);

SET FOREIGN_KEY_CHECKS = 1;

