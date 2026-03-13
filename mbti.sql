/*
 Navicat Premium Dump SQL

 Source Server         : MySQL
 Source Server Type    : MySQL
 Source Server Version : 80017 (8.0.17)
 Source Host           : localhost:3306
 Source Schema         : mbti

 Target Server Type    : MySQL
 Target Server Version : 80017 (8.0.17)
 File Encoding         : 65001

 Date: 08/03/2026 18:16:36
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for clazz
-- ----------------------------
DROP TABLE IF EXISTS `clazz`;
CREATE TABLE `clazz`  (
  `class_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '班级ID',
  `class_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '班级名称',
  `major_id` int(11) NOT NULL COMMENT '专业ID',
  `teacher_id` int(11) NULL DEFAULT NULL COMMENT '教师ID',
  PRIMARY KEY (`class_id`) USING BTREE,
  INDEX `major_id`(`major_id` ASC) USING BTREE,
  INDEX `teacher_id`(`teacher_id` ASC) USING BTREE,
  CONSTRAINT `clazz_ibfk_1` FOREIGN KEY (`major_id`) REFERENCES `major` (`major_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `clazz_ibfk_2` FOREIGN KEY (`teacher_id`) REFERENCES `teacher` (`teacher_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 36 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '班级表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of clazz
-- ----------------------------
INSERT INTO `clazz` VALUES (1, '计算机科学与技术1班', 1, 1);
INSERT INTO `clazz` VALUES (2, '计算机科学与技术2班', 1, 1);
INSERT INTO `clazz` VALUES (3, '计算机科学与技术3班', 1, 2);
INSERT INTO `clazz` VALUES (4, '软件工程1班', 2, 2);
INSERT INTO `clazz` VALUES (5, '软件工程2班', 2, 3);
INSERT INTO `clazz` VALUES (6, '软件工程3班', 2, 3);
INSERT INTO `clazz` VALUES (7, '人工智能1班', 1, 1);
INSERT INTO `clazz` VALUES (8, '人工智能2班', 1, 2);
INSERT INTO `clazz` VALUES (9, '大数据技术1班', 1, 3);
INSERT INTO `clazz` VALUES (10, '网络工程1班', 1, 1);
INSERT INTO `clazz` VALUES (11, '英语1班', 3, 3);
INSERT INTO `clazz` VALUES (12, '英语2班', 3, 3);
INSERT INTO `clazz` VALUES (13, '商务英语1班', 3, 2);
INSERT INTO `clazz` VALUES (14, '商务英语2班', 3, 1);
INSERT INTO `clazz` VALUES (15, '日语1班', 3, 2);
INSERT INTO `clazz` VALUES (16, '翻译1班', 3, 3);
INSERT INTO `clazz` VALUES (17, '会计学1班', 4, 1);
INSERT INTO `clazz` VALUES (18, '会计学2班', 4, 2);
INSERT INTO `clazz` VALUES (19, '财务管理1班', 4, 3);
INSERT INTO `clazz` VALUES (20, '市场营销1班', 4, 2);
INSERT INTO `clazz` VALUES (21, '电子商务1班', 4, 1);
INSERT INTO `clazz` VALUES (22, '国际经济与贸易1班', 4, 3);
INSERT INTO `clazz` VALUES (23, '环境设计1班', 5, 2);
INSERT INTO `clazz` VALUES (24, '视觉传达1班', 5, 3);
INSERT INTO `clazz` VALUES (25, '数字媒体艺术1班', 5, 1);
INSERT INTO `clazz` VALUES (26, '产品设计1班', 5, 2);
INSERT INTO `clazz` VALUES (27, '服装与服饰设计1班', 5, 3);
INSERT INTO `clazz` VALUES (28, '小学教育1班', 6, 1);
INSERT INTO `clazz` VALUES (29, '小学教育2班', 6, 2);
INSERT INTO `clazz` VALUES (30, '学前教育1班', 6, 3);
INSERT INTO `clazz` VALUES (31, '学前教育2班', 6, 1);
INSERT INTO `clazz` VALUES (32, '应用心理学1班', 6, 2);
INSERT INTO `clazz` VALUES (33, '特殊教育1班', 6, 3);
INSERT INTO `clazz` VALUES (34, '教育技术学1班', 6, 1);
INSERT INTO `clazz` VALUES (35, '心理健康教育1班', 6, 2);

-- ----------------------------
-- Table structure for college
-- ----------------------------
DROP TABLE IF EXISTS `college`;
CREATE TABLE `college`  (
  `college_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '学院ID',
  `college_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '学院名称',
  PRIMARY KEY (`college_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '学院表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of college
-- ----------------------------
INSERT INTO `college` VALUES (1, '计算机学院');
INSERT INTO `college` VALUES (2, '外国语学院');
INSERT INTO `college` VALUES (3, '商学院');
INSERT INTO `college` VALUES (4, '艺术学院');
INSERT INTO `college` VALUES (5, '教育学院');

-- ----------------------------
-- Table structure for major
-- ----------------------------
DROP TABLE IF EXISTS `major`;
CREATE TABLE `major`  (
  `major_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '专业ID',
  `major_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '专业名称',
  `college_id` int(11) NOT NULL COMMENT '所属学院ID',
  PRIMARY KEY (`major_id`) USING BTREE,
  INDEX `college_id`(`college_id` ASC) USING BTREE,
  CONSTRAINT `major_ibfk_1` FOREIGN KEY (`college_id`) REFERENCES `college` (`college_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '专业表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of major
-- ----------------------------
INSERT INTO `major` VALUES (1, '计算机科学与技术', 1);
INSERT INTO `major` VALUES (2, '软件工程', 1);
INSERT INTO `major` VALUES (3, '英语', 2);
INSERT INTO `major` VALUES (4, '会计学', 3);
INSERT INTO `major` VALUES (5, '环境设计', 4);
INSERT INTO `major` VALUES (6, '小学教育', 5);

-- ----------------------------
-- Table structure for mbti_question
-- ----------------------------
DROP TABLE IF EXISTS `mbti_question`;
CREATE TABLE `mbti_question`  (
  `question_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '题目ID',
  `question_text` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '题目内容',
  `dimension` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '维度：EI/SN/TF/JP',
  `option_a` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '选项A',
  `option_b` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '选项B',
  PRIMARY KEY (`question_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 81 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'MBTI测试题目表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mbti_question
-- ----------------------------
INSERT INTO `mbti_question` VALUES (1, '当你遇到新朋友时，你更倾向于？', 'EI', '主动交谈', '观察后再决定');
INSERT INTO `mbti_question` VALUES (2, '周末你更喜欢？', 'EI', '和朋友聚会', '在家休息');
INSERT INTO `mbti_question` VALUES (3, '遇到问题时，你习惯？', 'EI', '找人商量', '自己思考');
INSERT INTO `mbti_question` VALUES (4, '你更擅长？', 'EI', '表达自己', '倾听他人');
INSERT INTO `mbti_question` VALUES (5, '在人群中你通常？', 'EI', '活跃中心', '安静角落');
INSERT INTO `mbti_question` VALUES (6, '你更相信？', 'SN', '实际经验', '灵感直觉');
INSERT INTO `mbti_question` VALUES (7, '做事时你更关注？', 'SN', '具体细节', '整体方向');
INSERT INTO `mbti_question` VALUES (8, '学习新东西时，你喜欢？', 'SN', '按步骤来', '跳跃式理解');
INSERT INTO `mbti_question` VALUES (9, '你更擅长？', 'SN', '务实操作', '抽象想象');
INSERT INTO `mbti_question` VALUES (10, '判断事情时，你更依靠？', 'SN', '亲眼所见', '个人感觉');
INSERT INTO `mbti_question` VALUES (11, '做决定时，你更看重？', 'TF', '逻辑对错', '人情感受');
INSERT INTO `mbti_question` VALUES (12, '遇到矛盾，你倾向？', 'TF', '讲道理', '顾关系');
INSERT INTO `mbti_question` VALUES (13, '评价他人时，你更注重？', 'TF', '客观事实', '个人喜好');
INSERT INTO `mbti_question` VALUES (14, '你更像？', 'TF', '理性冷静', '感性温暖');
INSERT INTO `mbti_question` VALUES (15, '解决问题时，你优先？', 'TF', '公平合理', '和睦相处');
INSERT INTO `mbti_question` VALUES (16, '生活中你更喜欢？', 'JP', '计划安排', '随机应变');
INSERT INTO `mbti_question` VALUES (17, '做事风格更接近？', 'JP', '提前完成', '临近完成');
INSERT INTO `mbti_question` VALUES (18, '环境对你来说？', 'JP', '整洁有序', '随意自在');
INSERT INTO `mbti_question` VALUES (19, '面对变化，你？', 'JP', '不太适应', '轻松接受');
INSERT INTO `mbti_question` VALUES (20, '你更习惯？', 'JP', '确定结果', '开放可能');
INSERT INTO `mbti_question` VALUES (21, '你通常是？', 'EI', '热情外向', '内敛安静');
INSERT INTO `mbti_question` VALUES (22, '与人相处让你？', 'EI', '充满能量', '消耗能量');
INSERT INTO `mbti_question` VALUES (23, '表达想法时，你？', 'EI', '直接说出', '慢慢思考');
INSERT INTO `mbti_question` VALUES (24, '社交后你需要？', 'EI', '继续热闹', '独处恢复');
INSERT INTO `mbti_question` VALUES (25, '你更愿意？', 'EI', '成为焦点', '保持低调');
INSERT INTO `mbti_question` VALUES (26, '你更关注？', 'SN', '现实当下', '未来可能');
INSERT INTO `mbti_question` VALUES (27, '描述事情时，你？', 'SN', '准确具体', '笼统概括');
INSERT INTO `mbti_question` VALUES (28, '你更相信？', 'SN', '亲身经历', '脑洞灵感');
INSERT INTO `mbti_question` VALUES (29, '学习时你偏好？', 'SN', '实用技巧', '理论原理');
INSERT INTO `mbti_question` VALUES (30, '你是？', 'SN', '现实主义者', '理想主义者');
INSERT INTO `mbti_question` VALUES (31, '你更重视？', 'TF', '原则底线', '人情面子');
INSERT INTO `mbti_question` VALUES (32, '冲突发生时，你？', 'TF', '对事不对人', '先照顾情绪');
INSERT INTO `mbti_question` VALUES (33, '你做选择靠？', 'TF', '头脑思考', '内心感受');
INSERT INTO `mbti_question` VALUES (34, '你更像？', 'TF', '冷静客观', '温柔体贴');
INSERT INTO `mbti_question` VALUES (35, '你更欣赏？', 'TF', '逻辑性强', '善解人意');
INSERT INTO `mbti_question` VALUES (36, '计划对你来说？', 'JP', '安心可靠', '束缚压力');
INSERT INTO `mbti_question` VALUES (37, '截止日期前，你？', 'JP', '早早完成', '拖延冲刺');
INSERT INTO `mbti_question` VALUES (38, '东西摆放你？', 'JP', '固定位置', '随手放置');
INSERT INTO `mbti_question` VALUES (39, '旅行前你会？', 'JP', '详细攻略', '说走就走');
INSERT INTO `mbti_question` VALUES (40, '你喜欢事情？', 'JP', '有结论', '可调整');
INSERT INTO `mbti_question` VALUES (41, '与人交流时，你更自然的是？', 'EI', '多说多讲', '多听多想');
INSERT INTO `mbti_question` VALUES (42, '派对后你的状态是？', 'EI', '兴奋', '疲惫');
INSERT INTO `mbti_question` VALUES (43, '认识新人对你来说？', 'EI', '轻松愉快', '有点费力');
INSERT INTO `mbti_question` VALUES (44, '表达情绪时，你？', 'EI', '直接表现', '藏在心里');
INSERT INTO `mbti_question` VALUES (45, '你更喜欢？', 'EI', '群体活动', '个人活动');
INSERT INTO `mbti_question` VALUES (46, '你更擅长？', 'SN', '记住细节', '想象未来');
INSERT INTO `mbti_question` VALUES (47, '你说话更？', 'SN', '直白实在', '含蓄抽象');
INSERT INTO `mbti_question` VALUES (48, '你更相信？', 'SN', '经验总结', '直觉预感');
INSERT INTO `mbti_question` VALUES (49, '处理事情时，你？', 'SN', '脚踏实地', '天马行空');
INSERT INTO `mbti_question` VALUES (50, '你是？', 'SN', '注重实际', '充满幻想');
INSERT INTO `mbti_question` VALUES (51, '批评让你更在意？', 'TF', '是否正确', '是否伤人');
INSERT INTO `mbti_question` VALUES (52, '做判断时，你？', 'TF', '客观公正', '顾及关系');
INSERT INTO `mbti_question` VALUES (53, '你更被认为是？', 'TF', '理智果断', '心软温和');
INSERT INTO `mbti_question` VALUES (54, '遇到问题，你先？', 'TF', '分析原因', '安抚情绪');
INSERT INTO `mbti_question` VALUES (55, '你更看重？', 'TF', '正确与否', '开心与否');
INSERT INTO `mbti_question` VALUES (56, '你的桌面通常？', 'JP', '整齐干净', '随性自然');
INSERT INTO `mbti_question` VALUES (57, '做项目你喜欢？', 'JP', '定好计划', '灵活调整');
INSERT INTO `mbti_question` VALUES (58, '生活节奏你？', 'JP', '规律稳定', '自由随性');
INSERT INTO `mbti_question` VALUES (59, '决策时你？', 'JP', '尽快确定', '保留余地');
INSERT INTO `mbti_question` VALUES (60, '结束任务时你？', 'JP', '彻底完结', '留有余地');
INSERT INTO `mbti_question` VALUES (61, '社交场合你会？', 'EI', '主动认识别人', '等待别人靠近');
INSERT INTO `mbti_question` VALUES (62, '工作时你偏好？', 'EI', '团队合作', '独立完成');
INSERT INTO `mbti_question` VALUES (63, '思考问题时，你？', 'EI', '边说边想', '想好再说');
INSERT INTO `mbti_question` VALUES (64, '你能量来源是？', 'EI', '外界互动', '内心世界');
INSERT INTO `mbti_question` VALUES (65, '你更像？', 'EI', '外向开朗', '内向沉稳');
INSERT INTO `mbti_question` VALUES (66, '学习方式你更？', 'SN', '实操上手', '理解概念');
INSERT INTO `mbti_question` VALUES (67, '你更擅长？', 'SN', '细节把控', '宏观规划');
INSERT INTO `mbti_question` VALUES (68, '你更习惯？', 'SN', '按部就班', '灵活跳跃');
INSERT INTO `mbti_question` VALUES (69, '你更相信？', 'SN', '看得见的', '看不见的');
INSERT INTO `mbti_question` VALUES (70, '思考时你更？', 'SN', '现实可行', '创意无限');
INSERT INTO `mbti_question` VALUES (71, '争论时你坚持？', 'TF', '逻辑道理', '情感感受');
INSERT INTO `mbti_question` VALUES (72, '你更欣赏？', 'TF', '正直诚实', '圆滑友善');
INSERT INTO `mbti_question` VALUES (73, '做选择时你？', 'TF', '理性分析', '感性跟随');
INSERT INTO `mbti_question` VALUES (74, '你更容易？', 'TF', '忽视情绪', '忽视逻辑');
INSERT INTO `mbti_question` VALUES (75, '你更接近？', 'TF', '理智型', '情感型');
INSERT INTO `mbti_question` VALUES (76, '你更讨厌？', 'JP', '突然变化', '固定不变');
INSERT INTO `mbti_question` VALUES (77, '生活你更？', 'JP', '有条理', '无拘束');
INSERT INTO `mbti_question` VALUES (78, '任务你喜欢？', 'JP', '有计划', '无安排');
INSERT INTO `mbti_question` VALUES (79, '结束事情你？', 'JP', '干净利落', '留有余韵');
INSERT INTO `mbti_question` VALUES (80, '你更像？', 'JP', '严谨认真', '随性自由');

-- ----------------------------
-- Table structure for mbti_test_result
-- ----------------------------
DROP TABLE IF EXISTS `mbti_test_result`;
CREATE TABLE `mbti_test_result`  (
  `result_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '测试结果ID',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `mbti_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'MBTI类型（如INTJ）',
  `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '测试时间',
  PRIMARY KEY (`result_id`) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `mbti_test_result_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'MBTI测试结果表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mbti_test_result
-- ----------------------------
INSERT INTO `mbti_test_result` VALUES (1, 3, 'ESTJ', '2026-03-08 12:05:22');
INSERT INTO `mbti_test_result` VALUES (2, 7, 'INFP', '2026-03-08 12:23:45');
INSERT INTO `mbti_test_result` VALUES (3, 4, 'INTJ', '2026-03-08 12:28:52');
INSERT INTO `mbti_test_result` VALUES (4, 5, 'ENFP', '2026-03-08 12:28:52');
INSERT INTO `mbti_test_result` VALUES (5, 6, 'INFP', '2026-03-08 12:28:52');
INSERT INTO `mbti_test_result` VALUES (6, 7, 'ENTJ', '2026-03-08 12:28:52');
INSERT INTO `mbti_test_result` VALUES (7, 8, 'ISFJ', '2026-03-08 12:28:52');
INSERT INTO `mbti_test_result` VALUES (8, 4, 'ENTJ', '2026-03-08 12:38:10');
INSERT INTO `mbti_test_result` VALUES (9, 5, 'INFP', '2026-03-08 12:38:10');
INSERT INTO `mbti_test_result` VALUES (10, 6, 'INTJ', '2026-03-08 12:38:10');
INSERT INTO `mbti_test_result` VALUES (11, 7, 'ENFP', '2026-03-08 12:38:10');
INSERT INTO `mbti_test_result` VALUES (12, 8, 'ISFJ', '2026-03-08 12:38:10');
INSERT INTO `mbti_test_result` VALUES (13, 4, 'ENTJ', '2026-03-08 12:39:29');
INSERT INTO `mbti_test_result` VALUES (14, 5, 'INFP', '2026-03-08 12:39:29');

-- ----------------------------
-- Table structure for mbti_type
-- ----------------------------
DROP TABLE IF EXISTS `mbti_type`;
CREATE TABLE `mbti_type`  (
  `type_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'MBTI类型ID',
  `mbti_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'MBTI类型 如：INTJ、ENFP',
  `characteristics` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '性格特点',
  `leadership_model` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '领导模式',
  `learning_model` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '学习模式',
  `cognitive_order` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '认知功能顺序',
  `problem_solving_model` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '问题解决模式',
  `work_environment_prefs` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '工作环境偏好',
  `potential_weaknesses` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '潜在弱点',
  `development_suggestions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '发展建议',
  `suitable_fields` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '适合领域',
  `suitable_careers` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '适合职业',
  PRIMARY KEY (`type_id`) USING BTREE,
  UNIQUE INDEX `mbti_type`(`mbti_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'MBTI性格类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mbti_type
-- ----------------------------
INSERT INTO `mbti_type` VALUES (1, 'INTJ', '独立、理性、战略思维强、追求长效价值', '愿景引领型，重逻辑与长远布局', '结构化、理论驱动、重逻辑推导', 'Ni Te Fi Se', '先规划后执行，系统性解决', '安静、自主、高效、少干扰', '固执、情感表达弱', '学会倾听、提升共情能力', '科研、战略、技术、管理', '架构师、数据分析师、科学家、管理者');
INSERT INTO `mbti_type` VALUES (2, 'INTP', '灵活思考、好奇心强、逻辑严谨', '创新启发型，重思路与突破', '自主探索、逻辑推理、抽象学习', 'Ti Ne Si Fe', '多角度分析、追求最优解', '自由、无约束、允许试错', '拖延、执行力弱', '加强落地、设定时间节点', '哲学、编程、科研、设计', '程序员、研究员、分析师');
INSERT INTO `mbti_type` VALUES (3, 'ENTJ', '果断、目标导向、领导力极强', '指挥控制型，高效推进', '目标驱动、实战学习、快速吸收', 'Te Ni Se Fi', '快速决策、系统性推进', '竞争、高效、明确规则', '强势、缺乏耐心', '学会包容、放慢沟通节奏', '管理、金融、创业、法律', 'CEO、管理者、律师、投资人');
INSERT INTO `mbti_type` VALUES (4, 'ENTP', '反应快、创意多、善于辩论', '创新挑战型，推动变革', '多元吸收、举一反三', 'Ne Ti Fe Si', '多角度破局、灵活解决', '开放、自由、允许试错', '缺乏耐心、易分心', '加强专注、提升执行力', '营销、策划、创业、辩论', '产品经理、创业者、讲师');
INSERT INTO `mbti_type` VALUES (5, 'INFJ', '温柔、洞察力强、理想主义、共情', '使命驱动型，关注他人成长', '深度理解、情感共鸣、内化学习', 'Ni Fe Ti Se', '以人为本、温和推动', '安静、和谐、有意义', '敏感、自我内耗', '学会拒绝、关注自身需求', '心理学、教育、咨询、文创', '心理咨询师、教师、作家');
INSERT INTO `mbti_type` VALUES (6, 'INFP', '理想主义、真诚、内心丰富', '价值引领型，温柔而坚定', '感悟式、情感驱动、自主学习', 'Fi Ne Si Te', '遵从内心、温和解决', '安静、自由、无压力', '敏感、逃避现实', '加强行动、提升执行力', '文学、艺术、心理、公益', '作家、设计师、社工、博主');
INSERT INTO `mbti_type` VALUES (7, 'ENFJ', '热情、善于沟通、感染力强', '社群引领型，带动团队', '互动式、情感共鸣、实践学习', 'Fe Ni Se Ti', '以人为本、协调推进', '和谐、积极、有温度', '过度付出、忽略自己', '学会边界、减少负担', '教育、公关、管理、咨询', '教师、HR、培训师、管理者');
INSERT INTO `mbti_type` VALUES (8, 'ENFP', '热情、创意、乐观、善于联想', '灵感激发型，带动氛围', '联想式、兴趣驱动、互动学习', 'Ne Fi Te Si', '灵活创新、感性推动', '自由、轻松、有创意', '易冲动、缺乏坚持', '加强计划、提升专注', '创意、媒体、公关、教育', '策划、博主、演员、讲师');
INSERT INTO `mbti_type` VALUES (9, 'ISTJ', '稳重、负责、守规则、细致', '稳健执行型，可靠踏实', '按部就班、经验学习、重事实', 'Si Te Fi Ne', '按流程解决、重视经验', '秩序、规范、清晰', '固执、不愿改变', '学会灵活、接受新事物', '财务、行政、法务、技术', '会计、公务员、工程师、法务');
INSERT INTO `mbti_type` VALUES (10, 'ISFJ', '温柔、细心、责任感强、体贴', '支持服务型，默默付出', '经验式、细致学习、重感受', 'Si Fe Ti Ne', '稳妥、照顾他人、温和推进', '安静、和谐、稳定', '过度付出、不懂拒绝', '学会自爱、加强表达', '医护、教育、行政、客服', '护士、教师、行政、助理');
INSERT INTO `mbti_type` VALUES (11, 'ESTJ', '务实、果断、执行力强、讲规则', '高效执行型，推进落地', '实践学习、目标明确、重效率', 'Te Si Ne Fi', '按规则快速解决', '规范、高效、明确', '强势、缺乏耐心', '学会柔性沟通', '管理、行政、金融、运营', '主管、公务员、金融、运营');
INSERT INTO `mbti_type` VALUES (12, 'ESFJ', '热情、体贴、善于照顾人', '社群支持型，维护氛围', '互动学习、经验吸收、重人情', 'Fe Si Ne Ti', '以人为本、协调解决', '和谐、温暖、有序', '讨好型、易受伤', '建立边界、关注自我', '教育、客服、医护、公关', '教师、护士、HR、销售');
INSERT INTO `mbti_type` VALUES (13, 'ISTP', '冷静、务实、动手能力强', '务实解决型，冷静高效', '实践驱动、动手学习、灵活', 'Ti Se Ni Fe', '现场解决、快速反应', '自由、无约束、可实践', '冲动、缺乏规划', '加强计划、提升耐心', '技术、机械、工程、侦探', '工程师、技师、程序员、侦探');
INSERT INTO `mbti_type` VALUES (14, 'ISFP', '温和、艺术感强、真实、低调', '艺术支持型，温柔踏实', '感官体验、实践学习、重感受', 'Fi Se Ni Te', '温和、实际、低调解决', '安静、自由、美感', '敏感、逃避冲突', '加强表达、提升自信', '艺术、设计、手工、医护', '设计师、画家、护士、摄影师');
INSERT INTO `mbti_type` VALUES (15, 'ESTP', '外向、务实、反应快、善于行动', '实战推进型，现场解决', '体验式、快速学习、重实践', 'Se Ti Fe Ni', '快速行动、现场处理', '活跃、自由、刺激', '冲动、缺乏耐心', '学会规划、提升责任', '销售、体育、公关、创业', '销售、主持人、创业者、演员');
INSERT INTO `mbti_type` VALUES (16, 'ESFP', '热情、乐观、善于表现、爱热闹', '氛围带动型，活泼积极', '体验式、互动学习、重感受', 'Se Fi Te Ni', '现场解决、快乐推动', '轻松、热闹、自由', '缺乏规划、易分心', '加强自律、提升耐心', '演艺、销售、公关、服务', '演员、主播、销售、导游');

-- ----------------------------
-- Table structure for student
-- ----------------------------
DROP TABLE IF EXISTS `student`;
CREATE TABLE `student`  (
  `student_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '学生ID',
  `student_number` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '学号',
  `student_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '学生姓名',
  `class_id` int(11) NOT NULL COMMENT '班级ID',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '关联用户ID',
  PRIMARY KEY (`student_id`) USING BTREE,
  UNIQUE INDEX `student_number`(`student_number` ASC) USING BTREE,
  INDEX `class_id`(`class_id` ASC) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `student_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '学生表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of student
-- ----------------------------
INSERT INTO `student` VALUES (1, 'S2025001', '张三', 1, 4);
INSERT INTO `student` VALUES (2, 'S2025002', '李四', 1, 5);
INSERT INTO `student` VALUES (3, 'S2025003', '王五', 2, 6);
INSERT INTO `student` VALUES (15, 'S2025004', '赵六', 2, 7);
INSERT INTO `student` VALUES (16, 'S2025005', '钱七', 1, 8);

-- ----------------------------
-- Table structure for teacher
-- ----------------------------
DROP TABLE IF EXISTS `teacher`;
CREATE TABLE `teacher`  (
  `teacher_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '教师ID',
  `teacher_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '教师姓名',
  `teacher_number` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '教师工号',
  `college_id` int(11) NOT NULL COMMENT '所属学院ID',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '关联用户ID',
  PRIMARY KEY (`teacher_id`) USING BTREE,
  UNIQUE INDEX `teacher_number`(`teacher_number` ASC) USING BTREE,
  INDEX `college_id`(`college_id` ASC) USING BTREE,
  INDEX `user_id`(`user_id` ASC) USING BTREE,
  CONSTRAINT `teacher_ibfk_1` FOREIGN KEY (`college_id`) REFERENCES `college` (`college_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `teacher_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '教师表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of teacher
-- ----------------------------
INSERT INTO `teacher` VALUES (1, '张老师', 'T2025001', 1, 1);
INSERT INTO `teacher` VALUES (2, '李老师', 'T2025002', 2, 2);
INSERT INTO `teacher` VALUES (3, '王老师', 'T2025003', 3, 3);

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `user_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '密码',
  `user_role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色：admin/student/teacher等',
  PRIMARY KEY (`user_id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (4, 'admin', '123456', 'admin');
INSERT INTO `user` VALUES (5, 'T2025001', '123456', 'teacher');
INSERT INTO `user` VALUES (6, 'T2025002', '123456', 'teacher');
INSERT INTO `user` VALUES (7, 'S2025001', '123456', 'student');
INSERT INTO `user` VALUES (8, 'S2025002', '123456', 'student');

SET FOREIGN_KEY_CHECKS = 1;
