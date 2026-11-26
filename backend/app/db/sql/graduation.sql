-- MySQL dump 10.13  Distrib 5.7.40, for Linux (x86_64)
--
-- Host: localhost    Database: graduation
-- ------------------------------------------------------
-- Server version	5.7.40-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `activity`
--

DROP TABLE IF EXISTS `activity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `activity` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '活动ID',
  `image_urls` text COLLATE utf8mb4_unicode_ci COMMENT '活动图片URL（多个URL用逗号分隔）',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '活动名称',
  `club_id` bigint(20) NOT NULL COMMENT '社团ID',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '活动介绍',
  `location` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动地点',
  `notice` text COLLATE utf8mb4_unicode_ci COMMENT '参与须知',
  `registration_start_time` datetime DEFAULT NULL COMMENT '活动报名开始时间',
  `registration_end_time` datetime DEFAULT NULL COMMENT '活动报名结束时间',
  `start_time` datetime DEFAULT NULL COMMENT '活动开始时间',
  `checkin_start_time` datetime DEFAULT NULL COMMENT '签到开始时间',
  `checkin_end_time` datetime DEFAULT NULL COMMENT '签到结束时间',
  `end_time` datetime DEFAULT NULL COMMENT '活动结束时间',
  `max_participants` int(11) DEFAULT NULL COMMENT '最大报名人数',
  `need_audit` tinyint(1) DEFAULT '0' COMMENT '人员是否要审核(0-否,1-是)',
  `activity_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动类型（例如：文体艺术、体育活动）',
  `activity_level` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '活动等级（例如：校级、院级、班级）',
  `audit_status` tinyint(1) DEFAULT '0' COMMENT '审核状态(0-待审核,1-已通过,2-已拒绝)',
  `audit_time` datetime DEFAULT NULL COMMENT '审核时间',
  `audit_user_id` bigint(20) DEFAULT NULL COMMENT '审核人ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `score` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '0' COMMENT '活动总分',
  `is_published` tinyint(1) DEFAULT '1' COMMENT '是否上架(0-下架,1-上架)',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_activity_type` (`activity_type`) USING BTREE,
  KEY `idx_activity_level` (`activity_level`) USING BTREE,
  KEY `idx_activity_audit_time` (`audit_status`,`create_time`,`is_published`) USING BTREE,
  KEY `idx_activity_club_time` (`club_id`,`is_published`,`create_time`) USING BTREE,
  KEY `idx_activity_audit_user` (`audit_user_id`) USING BTREE,
  CONSTRAINT `fk_activity_audit_user` FOREIGN KEY (`audit_user_id`) REFERENCES `user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_activity_club` FOREIGN KEY (`club_id`) REFERENCES `club` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='活动表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity`
--

LOCK TABLES `activity` WRITE;
/*!40000 ALTER TABLE `activity` DISABLE KEYS */;
INSERT INTO `activity` VALUES (1,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/active/IMG_20251128_183140.jpg,https://env-00jxuc2o76k9.normal.cloudstatic.cn/active/IMG_20251128_183136.jpg,https://env-00jxuc2o76k9.normal.cloudstatic.cn/active/IMG_20251128_183131.jpg','疯狂动物城',10,'在《疯狂动物城2》中，故事紧接前作，兔子警官朱迪和狐狸尼克再次联手，面对动物城中出现的新危机。影片中，一条名为盖瑞的神秘蛇闯入动物城，造成了不小的混乱。为了调查此事，朱迪和尼克不得不深入动物城的偏远区域卧底。在追查过程中，他们发现事情并不像表面那么简单，最终帮助盖瑞逃跑后，他们也成为了“逃犯”。','A栋报告厅','观看电影时请保持安静','2025-12-17 15:59:18','2025-12-18 15:59:18','2025-12-21 15:59:21',NULL,NULL,'2025-12-22 15:59:21',100,0,'电影鉴赏','班级',1,'2025-12-26 22:36:54',8,'2025-12-18 16:19:04','2025-12-21 18:12:55','0',0),(2,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/active/IMG_20251128_183140.jpg,https://env-00jxuc2o76k9.normal.cloudstatic.cn/active/IMG_20251128_183136.jpg,https://env-00jxuc2o76k9.normal.cloudstatic.cn/active/IMG_20251128_183131.jpg','疯狂动物城2',10,'在《疯狂动物城2》中，故事紧接前作，兔子警官朱迪和狐狸尼克再次联手，面对动物城中出现的新危机。影片中，一条名为盖瑞的神秘蛇闯入动物城，造成了不小的混乱。为了调查此事，朱迪和尼克不得不深入动物城的偏远区域卧底。在追查过程中，他们发现事情并不像表面那么简单，最终帮助盖瑞逃跑后，他们也成为了“逃犯”。','B栋报告厅','观看电影时请保持安静','2025-12-18 15:59:18','2025-12-18 17:00:00','2025-12-18 17:01:00',NULL,NULL,'2025-12-31 17:05:00',100,1,'电影鉴赏','校级',1,'2025-12-26 22:37:19',8,'2025-12-18 16:51:55','2025-12-19 14:47:17','0',0),(3,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766147502102_0.jpg?expire_at=1766148135&er_sign=47ea38848fe444826204322435b9cc4c,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766147502102_1.jpg?expire_at=1766148135&er_sign=39616f39d0866f17795d1dfdeca149c4,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766147502102_2.jpg?expire_at=1766148135&er_sign=fe1f63687a3f47d49de530afd7e24341','政治思想活动',1,'学习新思想，争做新青年','主楼报告厅','共青团或中国共产党才能拿参与','2025-12-19 20:30:42','2025-12-20 20:31:26','2025-12-20 20:31:26',NULL,NULL,'2025-12-21 20:31:30',20,0,'思想成长','院级',1,'2025-12-20 17:22:20',8,'2025-12-19 20:32:15','2025-12-21 18:12:51','0',0),(4,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766753634010_0.jpg?expire_at=1766754242&er_sign=345a9c1b20886838bcb781df1c5067f1,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766754372109_0.jpg?expire_at=1766754974&er_sign=2facd7613b603fbaa9a15eb9ac2c7be2,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766754372109_1.jpg?expire_at=1766754975&er_sign=a49ffa613eec38ab1ca2709befef4381,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766754372109_2.jpg?expire_at=1766754975&er_sign=a13f79d1178eb68b4b90a3caad46773e','We',10,'记录一下','户外场地','测试测试','2025-12-20 20:41:35','2025-12-21 20:42:42','2025-12-21 20:42:42',NULL,NULL,'2025-12-26 20:42:46',10,1,'思想成长','校级',1,'2025-12-27 15:56:47',8,'2025-12-20 20:43:01','2025-12-20 20:43:01','5.0',0),(5,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766234754547_0.jpg?expire_at=1766235358&er_sign=0c1c7381ab0e8f9518694e5fc940c992,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766234754547_1.jpg?expire_at=1766235358&er_sign=2d50c79e1e247bd2430bfa2ab8e6db46,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766234754547_2.jpg?expire_at=1766235358&er_sign=1408003484891faef44095d6bacc829e','测试',2,'1212','体育馆','12121','2025-12-20 20:45:28','2025-12-21 20:45:41','2025-12-21 20:45:41',NULL,NULL,'2025-12-22 20:45:44',10,0,'公益志愿','院级',1,'2025-12-20 20:46:11',8,'2025-12-20 20:45:58','2025-12-21 18:12:45','2.5',0),(6,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766235336782_0.jpg?expire_at=1766235940&er_sign=fbf2b8ef95b313da235215a32baa1fda,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766235336782_1.jpg?expire_at=1766235940&er_sign=136b174741c4a94e2c60118813b5e8c5','测试111',2,'1111','体育馆','钱钱钱','2025-12-20 20:55:05','2025-12-21 20:55:21','2025-12-21 20:55:21',NULL,NULL,'2025-12-22 20:55:24',5,1,'公益志愿','院级',1,'2025-12-20 20:55:53',8,'2025-12-20 20:55:39','2025-12-21 18:12:48','2.5',0),(7,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766497895683_0.png?expire_at=1766498499&er_sign=430c64570a350eb244e3ff3b3a18bd40','测试1121',2,'准备开始咯','体育馆','121212','2025-12-23 21:51:02','2025-12-24 21:51:23','2025-12-24 21:51:23',NULL,NULL,'2025-12-25 21:51:27',1,1,'公益志愿','学院',1,'2025-12-23 21:52:48',8,'2025-12-23 21:51:39','2025-12-23 21:51:39','0.0',0),(8,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766499341846_0.jpg?expire_at=1766499944&er_sign=56456aa8d5fcd81dcc78868583e06bfa','测试拒绝活动',2,'11212','图书馆','1213123','2025-12-23 22:15:10','2025-12-24 22:15:30','2025-12-24 22:15:30',NULL,NULL,'2025-12-25 22:15:33',2,1,'实践实习','学院',2,'2025-12-23 22:15:56',8,'2025-12-23 22:15:44','2025-12-23 22:15:44','0',0),(9,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766501035208_0.jpg?expire_at=1766501710&er_sign=a900823cc33f157fd7cfa127650230a0,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766501035208_1.jpg?expire_at=1766501710&er_sign=0440a89a5a6fa7779a2d1855bbfe43f3,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766501035208_2.jpg?expire_at=1766501710&er_sign=db855eacf208f58ab51cde44b086c32d,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766501035208_3.jpg?expire_at=1766501711&er_sign=ee1238e894ab9f061bbab52f43e74aaa','熊出没',10,'熊大 熊二 光头强','户外场地','注意熊出没！！！！','2025-12-23 22:43:41','2025-12-24 22:44:58','2025-12-24 22:44:58',NULL,NULL,'2025-12-25 22:45:02',5,1,'文化艺体','校级',1,'2025-12-24 20:26:42',8,'2025-12-23 22:45:10','2025-12-23 22:45:10','0',0),(10,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766753906457_0.png?expire_at=1766754509&er_sign=1804f225cdd3f1c3b58249a01d29aa56','测试121',5,'12121','教学楼','2323','2025-12-24 19:34:44','2025-12-25 19:34:58','2025-12-25 19:34:58',NULL,NULL,'2025-12-26 19:35:01',2,1,'实践实习','校级',1,'2025-12-26 20:58:48',8,'2025-12-24 19:35:12','2025-12-24 19:35:12','0',0),(11,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766579337125_0.jpg?expire_at=1766579939&er_sign=e999728b962e8cdf62b4b4a83a6aec88,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766579337125_1.jpg?expire_at=1766579939&er_sign=ab7e01bbab5fd20a0ac94a307a7efc03','测试失败活动（重新审核版）',1,'啊擦删除','教学楼','12121','2025-12-24 20:26:55','2025-12-25 20:28:44','2025-12-25 20:28:44',NULL,NULL,'2025-12-26 20:28:47',4,1,'公益志愿','学院',1,'2025-12-26 21:20:29',8,'2025-12-24 20:28:59','2025-12-24 20:28:59','0',0),(12,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766754311722_0.jpg?expire_at=1766754924&er_sign=4fccea6e2926f50616a42245001c73f9,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766754311722_1.jpg?expire_at=1766754925&er_sign=11548ab90c770b010531278c64120386','测试989',2,'1111111钱钱钱','主楼报告厅','1213123123','2025-12-25 17:51:56','2025-12-26 17:52:18','2025-12-26 17:52:18',NULL,NULL,'2025-12-31 17:52:21',5,1,'公益志愿','学院',1,'2025-12-27 15:24:17',8,'2025-12-25 17:52:40','2025-12-25 17:52:40','0',0),(13,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766749298917_0.jpg?expire_at=1766749901&er_sign=660259556cbfbc6c1762bb7453e8566a,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766749298917_1.jpg?expire_at=1766749901&er_sign=270653e0293ccab92f242c042998f841','12.26',2,'asaas','体育馆','1213123','2025-12-26 19:41:09','2025-12-27 19:41:26','2025-12-27 19:41:26',NULL,NULL,'2025-12-28 19:41:29',1,1,'公益志愿','学院',1,'2025-12-26 19:41:49',8,'2025-12-26 19:41:41','2025-12-26 19:41:41','0',0),(14,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766750871291_0.jpg?expire_at=1766751473&er_sign=13a15895225ab4a92a3208989de1aa6c','12.26-02',2,'擦速度','体育馆','去212121','2025-12-26 20:07:23','2025-12-27 20:07:42','2025-12-27 20:07:42',NULL,NULL,'2025-12-28 20:07:44',5,0,'公益志愿','学院',1,'2025-12-26 20:08:05',8,'2025-12-26 20:07:53','2025-12-26 20:07:53','0',0),(15,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766996366492_0.png?expire_at=1766996970&er_sign=f48dc5eba178bd01b683c99da8971c7a,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766996366492_1.png?expire_at=1766996970&er_sign=dfe6730627b993feee2bca693526ccc5,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766996366492_2.png?expire_at=1766996970&er_sign=c5ffe2dc73d3a679aa01404f9ade3d11','12.29-01',2,'我去问驱蚊器为','体育馆','啊我的期待我期待','2025-12-29 16:18:47','2025-12-30 16:19:11','2025-12-30 16:19:11',NULL,NULL,'2025-12-31 16:19:14',5,1,'公益志愿','学院',1,'2025-12-29 16:25:10',8,'2025-12-29 16:19:30','2025-12-29 16:19:30','0',0),(16,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766997627151_0.jpg?expire_at=1766998230&er_sign=1ca048cd3a10458fab466c72942aa806,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766997627151_1.jpg?expire_at=1766998230&er_sign=db946ceb937c754631cea2932691ce77,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766997627151_2.jpg?expire_at=1766998231&er_sign=a947375958f5cb6648483ce47614cdbd,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1766997627151_3.jpg?expire_at=1766998231&er_sign=b3ac2e629f001cc019100a93de9709fc','12.29-02',2,'啊擦擦删除','图书馆','飞洒擦撒擦擦','2025-12-29 16:39:07','2025-12-29 16:41:30','2025-12-29 16:41:30',NULL,NULL,'2025-12-29 16:41:30',5,1,'公益志愿','学院',1,'2025-12-29 16:42:34',8,'2025-12-29 16:40:31','2025-12-29 16:40:31','4.0',0),(17,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1768035143877_0.jpg?expire_at=1768035745&er_sign=3b8e3b0a5ac5b2f880d4d5ec339e44b9,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1768035143877_1.jpg?expire_at=1768035745&er_sign=690586903aa66510ce77e940bfc9ee8f','1.10-1',2,'qweqweqwe','体育馆','qwwqeqweqwe','2026-01-10 17:02:01','2026-01-10 17:02:01','2026-01-10 17:02:01',NULL,NULL,'2026-01-31 16:52:06',5,1,'公益志愿','学院',1,'2026-01-10 17:02:58',8,'2026-01-10 16:52:26','2026-01-10 16:52:26','0',1),(18,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1768039440908_0.jpg?expire_at=1768040044&er_sign=e1ad71fd6e218935641337d11b2f68ec,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1768039440909_1.png?expire_at=1768040044&er_sign=98554b622fe0ce4d306ae679dec8f22d,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1768039440909_2.jpg?expire_at=1768040044&er_sign=1c023ab2d6ecc04b00258494be976b5b','演示1',2,'123123123','体育馆','2312312312312313','2026-01-10 18:06:44','2026-01-10 18:06:44','2026-01-10 18:06:44',NULL,NULL,'2026-01-10 18:06:44',5,1,'创新创业','学院',1,'2026-01-10 18:08:24',8,'2026-01-10 18:04:05','2026-01-10 18:04:05','4.0',1),(19,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1768051923695_0.jpg?expire_at=1768052524&er_sign=1a5dcfc0acc3f9eac38ffcae57abeb68,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1768051923695_1.jpg?expire_at=1768052525&er_sign=a716b0a2492c114aeda14a0b4127397e','1.10-01',2,'测试','体育馆','12123123','2026-01-10 21:31:27','2026-01-11 21:31:47','2026-01-11 21:31:47',NULL,NULL,'2026-01-31 21:31:51',5,0,'实践实习','学院',1,'2026-01-10 21:32:21',8,'2026-01-10 21:32:05','2026-01-10 21:32:05','0',1),(20,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1772008759921_0.jpg?expire_at=1772009442&er_sign=033e70e2f36b0940777875b6a561dac4,https://env-00jxuc2o76k9.normal.cloudstatic.cn/1772008759921_1.jpg?expire_at=1772009442&er_sign=ea88a5ea3bb0a4123c8721971c1534d8','开学',1,'开学典礼','主楼报告厅','佩戴好校徽','2026-02-25 16:52:05','2026-02-25 16:52:05','2026-02-25 16:52:05',NULL,NULL,'2026-02-25 16:52:05',100,1,'思想成长','学院',1,'2026-02-25 17:13:01',8,'2026-02-25 16:40:42','2026-02-25 16:40:42','5.0',1),(21,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/1773409615827_0.png?expire_at=1773410348&er_sign=ecd0f24faa2da5a88e78953b23dde599','迎新晚会',10,'迎新晚会','主楼报告厅','迎新晚会~~~','2026-03-13 23:57:32','2026-03-13 23:57:32','2026-03-13 23:57:32',NULL,NULL,'2026-03-31 21:46:44',100,1,'思想成长','校级',1,'2026-03-13 23:58:33',8,'2026-03-13 21:49:08','2026-10-19 10:52:53','0',1);
/*!40000 ALTER TABLE `activity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `activity_registration`
--

DROP TABLE IF EXISTS `activity_registration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `activity_registration` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `activity_id` bigint(20) NOT NULL COMMENT '活动ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '待审核' COMMENT '报名状态（待审核、已通过、已拒绝）',
  `score` decimal(5,2) DEFAULT NULL COMMENT '评分（0-100）',
  `comment` text COLLATE utf8mb4_unicode_ci COMMENT '文字评价',
  `audit_user_id` bigint(20) DEFAULT NULL COMMENT '审核人ID',
  `audit_time` datetime DEFAULT NULL COMMENT '审核时间',
  `registration_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '报名时间',
  `checkin_time` datetime DEFAULT NULL COMMENT '签到时间，NULL 表示未签到',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_activity_user` (`activity_id`,`user_id`) USING BTREE COMMENT '活动和用户唯一索引',
  KEY `idx_reg_activity_status_time` (`activity_id`,`status`,`registration_time`) USING BTREE,
  KEY `idx_reg_user_time` (`user_id`,`registration_time`) USING BTREE,
  KEY `idx_reg_audit_user` (`audit_user_id`) USING BTREE,
  CONSTRAINT `fk_reg_activity` FOREIGN KEY (`activity_id`) REFERENCES `activity` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_reg_audit_user` FOREIGN KEY (`audit_user_id`) REFERENCES `user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_reg_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='活动报名表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_registration`
--

LOCK TABLES `activity_registration` WRITE;
/*!40000 ALTER TABLE `activity_registration` DISABLE KEYS */;
INSERT INTO `activity_registration` VALUES (1,2,9,'已通过',4.50,'1213123',8,'2025-12-18 17:02:56','2025-12-18 16:52:44',NULL,'2025-12-18 16:52:43','2025-12-27 15:55:18'),(2,3,9,'已通过',NULL,NULL,NULL,NULL,'2025-12-20 17:29:13',NULL,'2025-12-20 17:29:13','2025-12-20 17:29:13'),(3,4,14,'已通过',NULL,NULL,NULL,NULL,'2025-12-20 20:45:05',NULL,'2025-12-20 20:45:05','2025-12-20 20:45:05'),(4,5,14,'已通过',NULL,NULL,NULL,NULL,'2025-12-20 20:46:26',NULL,'2025-12-20 20:46:25','2025-12-20 20:46:25'),(5,6,14,'已通过',NULL,NULL,8,'2025-12-20 22:41:00','2025-12-20 20:56:03',NULL,'2025-12-20 20:56:03','2025-12-20 20:56:03'),(6,6,9,'已通过',NULL,NULL,8,'2025-12-20 22:40:38','2025-12-20 21:50:07',NULL,'2025-12-20 21:50:06','2025-12-20 21:50:06'),(7,6,8,'已通过',2.50,'121212',8,'2025-12-23 21:49:36','2025-12-21 17:53:55',NULL,'2025-12-21 17:53:55','2025-12-27 15:55:19'),(8,5,8,'已通过',2.50,'11212121',NULL,NULL,'2025-12-21 17:55:58',NULL,'2025-12-21 17:55:58','2025-12-27 15:55:21'),(9,4,8,'已通过',5.00,'喜欢喜欢~~~',NULL,NULL,'2025-12-21 17:56:11','2025-12-26 21:12:38','2025-12-21 17:56:10','2026-10-30 16:56:09'),(10,6,16,'已拒绝',NULL,NULL,8,'2025-12-21 17:59:36','2025-12-21 17:58:24',NULL,'2025-12-21 17:58:23','2025-12-21 17:58:23'),(11,5,16,'已通过',NULL,NULL,NULL,NULL,'2025-12-21 17:58:38',NULL,'2025-12-21 17:58:37','2025-12-21 17:58:37'),(12,7,8,'已通过',NULL,NULL,8,'2025-12-23 21:53:21','2025-12-23 21:52:57','2025-12-25 20:43:35','2025-12-23 21:52:57','2026-10-30 16:56:09'),(13,12,17,'已通过',NULL,NULL,8,'2025-12-25 17:56:20','2025-12-25 17:53:17',NULL,'2025-12-25 17:53:17','2025-12-25 17:53:17'),(14,12,9,'已通过',NULL,NULL,8,'2025-12-25 17:55:46','2025-12-25 17:54:03',NULL,'2025-12-25 17:54:02','2025-12-25 17:54:02'),(15,12,14,'已拒绝',NULL,NULL,8,'2025-12-25 17:55:48','2025-12-25 17:54:21',NULL,'2025-12-25 17:54:20','2025-12-25 17:54:20'),(16,12,15,'已通过',NULL,NULL,8,'2025-12-25 17:55:55','2025-12-25 17:54:39',NULL,'2025-12-25 17:54:39','2025-12-25 17:54:39'),(17,12,16,'已拒绝',NULL,NULL,8,'2025-12-25 17:55:58','2025-12-25 17:54:53',NULL,'2025-12-25 17:54:53','2025-12-25 17:54:53'),(18,14,8,'已通过',NULL,NULL,NULL,NULL,'2025-12-27 16:08:25',NULL,'2025-12-27 16:08:25','2025-12-27 16:08:25'),(19,13,8,'待审核',NULL,NULL,NULL,NULL,'2025-12-27 16:08:30',NULL,'2025-12-27 16:08:29','2025-12-27 16:08:29'),(20,15,9,'已通过',NULL,NULL,9,'2025-12-29 16:36:58','2025-12-29 16:36:19',NULL,'2025-12-29 16:36:18','2025-12-29 16:36:18'),(21,16,18,'已通过',4.00,'还不错',9,'2025-12-29 16:41:04','2025-12-29 16:40:58','2025-12-29 16:41:51','2025-12-29 16:40:57','2026-10-30 16:56:09'),(22,17,14,'已通过',NULL,NULL,8,'2026-01-10 16:54:50','2026-01-10 16:54:34',NULL,'2026-01-10 16:54:33','2026-01-10 16:54:33'),(23,18,25,'已通过',4.00,'bcbc',9,'2026-01-10 18:05:35','2026-01-10 18:05:17','2026-01-10 18:07:51','2026-01-10 18:05:16','2026-10-30 16:56:09'),(25,20,8,'已通过',5.00,'新学期，新气象',8,'2026-02-25 16:52:01','2026-02-25 16:51:24','2026-02-25 17:10:46','2026-02-25 16:51:23','2026-10-30 16:56:09'),(26,21,8,'已通过',NULL,NULL,8,'2026-03-13 23:59:34','2026-03-13 23:54:11','2026-03-13 23:59:43','2026-03-13 23:54:11','2026-10-30 16:56:09');
/*!40000 ALTER TABLE `activity_registration` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tag`
--

DROP TABLE IF EXISTS `entity_tag`;
DROP TABLE IF EXISTS `tag_type`;
DROP TABLE IF EXISTS `tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tag` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '标签ID',
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '标签名称',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '排序',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态(0-停用,1-启用)',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_tag_name` (`name`) USING BTREE,
  KEY `idx_tag_status_sort` (`status`,`sort`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='标签表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tag`
--

LOCK TABLES `tag` WRITE;
/*!40000 ALTER TABLE `tag` DISABLE KEYS */;
INSERT INTO `tag` (`id`,`name`,`sort`,`status`) VALUES (1,'思想成长',10,1),(2,'实践实习',20,1),(3,'公益志愿',30,1),(4,'创业创新',40,1),(5,'文化艺体',50,1),(6,'电影鉴赏',60,1),(7,'创新创业',70,1),(8,'校级',80,1),(9,'院级',90,1),(10,'班级',100,1),(11,'学院',110,1);
/*!40000 ALTER TABLE `tag` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `activity_tag`
--

DROP TABLE IF EXISTS `activity_tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `activity_tag` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '关联ID',
  `activity_id` bigint(20) NOT NULL COMMENT '活动ID',
  `tag_id` bigint(20) NOT NULL COMMENT '标签ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_activity_tag` (`activity_id`,`tag_id`) USING BTREE,
  KEY `idx_activity_tag_tag` (`tag_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='活动标签关联表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `club`
--

DROP TABLE IF EXISTS `club`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `club` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '社团ID',
  `icon_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '社团图标URL',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '社团名称',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '社团简介',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态(0-禁用,1-启用)',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_name` (`name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='社团表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `club`
--

LOCK TABLES `club` WRITE;
/*!40000 ALTER TABLE `club` DISABLE KEYS */;
INSERT INTO `club` VALUES (1,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/buluo.png?expire_at=1765708747&er_sign=f30db4e3eb3a66a4c4cbb9ecd3103eb3','计算机','致力于计算机技术交流与学习的社团',1,'2025-12-14 18:09:45','2026-03-13 21:36:03'),(2,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/club/1765728382458_dayingzhi.png','测试','测试12211',1,'2025-12-15 00:06:23','2025-12-17 20:23:12'),(3,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/club/1765895733415_4k1YB9VSoosa91ae3ab32b7533fb2187e41100345222.png','巧克力派对','分享你喜欢的巧克力，德芙~~',1,'2025-12-16 22:35:34','2025-12-17 20:23:58'),(4,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/club/1765895856131_tXoDVcd1pQbXd10e23de1afb5c87680a8a6f444a3ca9.png','测试21','测2额1额2额2额',1,'2025-12-16 22:37:37','2025-12-17 20:43:21'),(5,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/club/1765895881058_90mIHC2E9k1y193a5891519e00bb2e78103f00693cd1.png','测试4','1121212',1,'2025-12-16 22:38:01','2025-12-17 20:43:19'),(6,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/club/1765896097429_yu37kn5JghOqa92b30a98e641740efd9fc87416cc5ec.jpg','奶牛奶牛','我是乃龙',1,'2025-12-16 22:41:38','2025-12-17 20:23:55'),(7,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/club/1765896183873_kdctXbXmbYp2e8693ab13544c9205fc2df2f4fc4da52.jpg','帅哥部落','都是帅哥',1,'2025-12-16 22:43:04','2025-12-17 20:23:55'),(8,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/club/1765974907543_wyp.jpg','美女部落','这里都是美女',1,'2025-12-17 20:35:08','2025-12-17 20:43:16'),(9,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/club/1765975376014_baozhatou.jpg','非主流社团','里面的都是非主流',1,'2025-12-17 20:42:57','2025-12-17 20:42:57'),(10,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/club/1766045269367_danggao.png','动漫社团','欢迎你的加入~',1,'2025-12-18 16:07:50','2025-12-18 16:07:50'),(11,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/club/1773408703099_0r7Dq_m1eYE782c2208f7ee25deef1a74efcb0d310b3.png','计算机协会','学习计算机基本知识',1,'2026-03-13 21:31:47','2026-03-13 21:31:47');
/*!40000 ALTER TABLE `club` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `club_member`
--

DROP TABLE IF EXISTS `club_member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `club_member` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `club_id` bigint(20) NOT NULL COMMENT '社团ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `status` tinyint(4) NOT NULL DEFAULT '0' COMMENT '状态(0-待审核,1-正常,2-已拒绝)',
  `apply_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '申请时间',
  `join_time` datetime DEFAULT NULL COMMENT '通过审核时间',
  `audit_user_id` bigint(20) DEFAULT NULL COMMENT '审核人ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_club_user` (`club_id`,`user_id`) USING BTREE COMMENT '社团和用户唯一索引',
  KEY `idx_user_status` (`user_id`,`status`) USING BTREE,
  KEY `idx_club_status` (`club_id`,`status`) USING BTREE,
  KEY `idx_audit_user` (`audit_user_id`) USING BTREE,
  CONSTRAINT `fk_club_member_audit_user` FOREIGN KEY (`audit_user_id`) REFERENCES `user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_club_member_club` FOREIGN KEY (`club_id`) REFERENCES `club` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_club_member_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='社团成员关系表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `club_member`
--

LOCK TABLES `club_member` WRITE;
/*!40000 ALTER TABLE `club_member` DISABLE KEYS */;
INSERT INTO `club_member` VALUES (1,1,8,1,'2025-12-14 18:10:19','2025-12-14 18:10:19',NULL,'2025-12-14 18:10:19','2026-10-30 16:03:35'),(2,2,9,1,'2025-12-16 16:24:59','2025-12-16 16:25:00',NULL,'2025-12-16 16:24:59','2026-10-30 16:03:35'),(3,2,8,1,'2025-12-16 16:27:40','2025-12-16 16:27:41',NULL,'2025-12-16 16:27:40','2026-10-30 16:03:35'),(4,3,8,1,'2025-12-16 22:35:50','2025-12-16 22:35:51',NULL,'2025-12-16 22:35:50','2026-10-30 16:03:35'),(5,4,8,1,'2025-12-16 22:41:04','2025-12-16 22:41:04',NULL,'2025-12-16 22:41:04','2026-10-30 16:03:35'),(6,6,8,1,'2025-12-16 22:41:53','2025-12-16 22:41:54',NULL,'2025-12-16 22:41:53','2026-10-30 16:03:35'),(7,7,14,1,'2025-12-17 19:50:08','2025-12-17 19:50:09',NULL,'2025-12-17 19:50:08','2026-10-30 16:03:35'),(8,2,14,1,'2025-12-17 19:53:21','2025-12-17 19:53:21',NULL,'2025-12-17 19:53:21','2026-10-30 16:03:35'),(9,10,8,1,'2025-12-18 16:59:30','2025-12-18 16:59:30',NULL,'2025-12-18 16:59:30','2026-10-30 16:03:35'),(10,2,15,1,'2025-12-20 21:53:23','2025-12-20 21:53:24',NULL,'2025-12-20 21:53:23','2026-10-30 16:03:35'),(11,2,16,1,'2025-12-20 21:54:24','2025-12-20 21:54:24',NULL,'2025-12-20 21:54:24','2026-10-30 16:03:35'),(12,8,8,1,'2025-12-22 15:25:07','2025-12-22 15:25:07',NULL,'2025-12-22 15:25:07','2026-10-30 16:03:35'),(13,9,8,1,'2025-12-22 15:25:16','2025-12-22 15:25:17',NULL,'2025-12-22 15:25:16','2026-10-30 16:03:35'),(14,5,8,1,'2025-12-22 15:25:23','2025-12-22 15:25:23',NULL,'2025-12-22 15:25:23','2026-10-30 16:03:35'),(15,7,8,1,'2025-12-22 15:26:03','2025-12-22 15:26:04',NULL,'2025-12-22 15:26:03','2026-10-30 16:03:35'),(16,10,17,1,'2025-12-25 17:45:46','2025-12-25 17:45:47',NULL,'2025-12-25 17:45:46','2026-10-30 16:03:35'),(17,9,17,1,'2025-12-29 16:15:02','2025-12-29 16:15:02',NULL,'2025-12-29 16:15:02','2026-10-30 16:03:35'),(18,2,18,1,'2026-01-10 17:16:06','2026-01-10 17:16:06',NULL,'2026-01-10 17:16:06','2026-10-30 16:03:35'),(23,11,42,1,'2026-10-28 14:43:33','2026-10-28 14:43:34',NULL,'2026-10-28 14:43:33','2026-10-30 16:03:35');
/*!40000 ALTER TABLE `club_member` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `organization`
--

DROP TABLE IF EXISTS `organization`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `organization` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '组织ID',
  `parent_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '父级组织ID（0-顶级，即学校）',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '组织名称',
  `level` tinyint(4) NOT NULL COMMENT '层级(1-学校,2-学院,3-班级)',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '排序',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '状态(0-停用,1-启用)',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_org_parent_name` (`parent_id`,`name`) USING BTREE COMMENT '同一父级下组织名称唯一',
  KEY `idx_org_level_sort` (`level`,`sort`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='组织表（学校-学院-班级）';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `permission`
--

DROP TABLE IF EXISTS `permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `permission` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '权限ID',
  `code` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '权限编码，如 activity:create',
  `name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '权限名称',
  `resource` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '资源，如 activity',
  `action` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '动作，如 create',
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '权限说明',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_permission_code` (`code`) USING BTREE,
  KEY `idx_permission_resource` (`resource`,`action`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission`
--

LOCK TABLES `permission` WRITE;
/*!40000 ALTER TABLE `permission` DISABLE KEYS */;
INSERT INTO `permission` VALUES (1,'user:update','修改本人资料','user','update',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(2,'user:view','查看用户列表','user','view',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(3,'user:delete','删除用户','user','delete',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(4,'user:role:assign','分配用户角色','user','role:assign',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(5,'user:manage','管理其他用户资料','user','manage',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(6,'club:view','查看社团','club','view',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(7,'club:create','创建社团','club','create',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(8,'club:update','修改社团','club','update',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(9,'club:join','加入社团','club','join',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(10,'club:member:view','查看社团成员','club','member:view',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(11,'club:manager:assign','设置社团管理员','club','manager:assign',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(12,'activity:view','查看活动','activity','view',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(13,'activity:create','创建活动','activity','create',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(14,'activity:update','编辑活动','activity','update',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(15,'activity:delete','删除活动','activity','delete',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(16,'activity:publish','上下架活动','activity','publish',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(17,'activity:review','平台审核活动','activity','review',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(18,'activity:qrcode','生成签到二维码','activity','qrcode',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(19,'activity:register','报名活动','activity','register',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(20,'activity:comment','评价活动','activity','comment',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(21,'activity:checkin','签到活动','activity','checkin',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(22,'activity:stats','查看活动统计','activity','stats',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(23,'activity:export','导出活动数据','activity','export',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(24,'registration:view','查看报名信息','registration','view',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(25,'registration:review','审核报名','registration','review',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(26,'rbac:manage','配置角色与权限','rbac','manage',NULL,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(27,'club:member:audit','审核社团加入申请','club','member:audit',NULL,'2026-10-30 16:12:39','2026-10-30 16:12:39');
/*!40000 ALTER TABLE `permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `role` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色编码：USER/CLUB_MANAGER/ADMIN',
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色名称',
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色说明',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '1启用 0禁用',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_role_code` (`code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'USER','普通用户','登录用户的基础权限',1,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(2,'CLUB_MANAGER','社团管理员','指定社团内的管理权限',1,'2026-10-28 10:44:49','2026-10-28 10:44:49'),(3,'ADMIN','超级管理员','平台全局管理权限',1,'2026-10-28 10:44:49','2026-10-28 10:44:49');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_permission`
--

DROP TABLE IF EXISTS `role_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `role_permission` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `permission_id` bigint(20) NOT NULL COMMENT '权限ID',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_role_permission` (`role_id`,`permission_id`) USING BTREE,
  KEY `idx_role_permission_permission` (`permission_id`) USING BTREE,
  CONSTRAINT `fk_role_permission_permission` FOREIGN KEY (`permission_id`) REFERENCES `permission` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_role_permission_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_permission`
--

LOCK TABLES `role_permission` WRITE;
/*!40000 ALTER TABLE `role_permission` DISABLE KEYS */;
INSERT INTO `role_permission` VALUES (1,1,21,'2026-10-28 10:44:49'),(2,1,20,'2026-10-28 10:44:49'),(3,1,19,'2026-10-28 10:44:49'),(4,1,12,'2026-10-28 10:44:49'),(5,1,7,'2026-10-28 10:44:49'),(6,1,9,'2026-10-28 10:44:49'),(7,1,10,'2026-10-28 10:44:49'),(8,1,6,'2026-10-28 10:44:49'),(9,1,1,'2026-10-28 10:44:49'),(16,2,21,'2026-10-28 10:44:49'),(17,2,20,'2026-10-28 10:44:49'),(18,2,13,'2026-10-28 10:44:49'),(19,2,15,'2026-10-28 10:44:49'),(20,2,23,'2026-10-28 10:44:49'),(21,2,16,'2026-10-28 10:44:49'),(22,2,18,'2026-10-28 10:44:49'),(23,2,19,'2026-10-28 10:44:49'),(24,2,22,'2026-10-28 10:44:49'),(25,2,14,'2026-10-28 10:44:49'),(26,2,12,'2026-10-28 10:44:49'),(27,2,7,'2026-10-28 10:44:49'),(28,2,9,'2026-10-28 10:44:49'),(29,2,10,'2026-10-28 10:44:49'),(30,2,8,'2026-10-28 10:44:49'),(31,2,6,'2026-10-28 10:44:49'),(32,2,25,'2026-10-28 10:44:49'),(33,2,24,'2026-10-28 10:44:49'),(34,2,1,'2026-10-28 10:44:49'),(47,3,21,'2026-10-28 10:44:49'),(48,3,20,'2026-10-28 10:44:49'),(49,3,13,'2026-10-28 10:44:49'),(50,3,15,'2026-10-28 10:44:49'),(51,3,23,'2026-10-28 10:44:49'),(52,3,16,'2026-10-28 10:44:49'),(53,3,18,'2026-10-28 10:44:49'),(54,3,19,'2026-10-28 10:44:49'),(55,3,17,'2026-10-28 10:44:49'),(56,3,22,'2026-10-28 10:44:49'),(57,3,14,'2026-10-28 10:44:49'),(58,3,12,'2026-10-28 10:44:49'),(59,3,7,'2026-10-28 10:44:49'),(60,3,9,'2026-10-28 10:44:49'),(61,3,11,'2026-10-28 10:44:49'),(62,3,10,'2026-10-28 10:44:49'),(63,3,8,'2026-10-28 10:44:49'),(64,3,6,'2026-10-28 10:44:49'),(65,3,26,'2026-10-28 10:44:49'),(66,3,25,'2026-10-28 10:44:49'),(67,3,24,'2026-10-28 10:44:49'),(68,3,3,'2026-10-28 10:44:49'),(69,3,5,'2026-10-28 10:44:49'),(70,3,4,'2026-10-28 10:44:49'),(71,3,1,'2026-10-28 10:44:49'),(72,3,2,'2026-10-28 10:44:49'),(78,3,27,'2026-10-30 16:12:39'),(79,2,27,'2026-10-30 16:12:39');
/*!40000 ALTER TABLE `role_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账号',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码哈希',
  `real_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `student_no` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '学号',
  `gender` tinyint(1) DEFAULT NULL COMMENT '性别(0-女,1-男)',
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号',
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `avatar_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'https://env-00jxuc2o76k9.normal.cloudstatic.cn/avatar/admin.jpg' COMMENT '用户头像',
  `token_version` int(11) NOT NULL DEFAULT '0' COMMENT '令牌版本号',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_username` (`username`) USING BTREE,
  UNIQUE KEY `uk_student_no` (`student_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (8,'admin','$argon2id$v=19$m=65536,t=3,p=4$ajbEhIRL3i6ZLLnBcnhUVg$oZ1FINavn5OW3hhsDJhLNrvR/imFBnDGq/1UvRF506o','admin','202413143500187',0,'15218786403','2914288317@qq.com','https://env-00jxuc2o76k9.normal.cloudstatic.cn/avatar/1765692890867_wyp.jpg',1,'2025-12-13 00:13:49','2026-11-13 14:51:26'),(9,'test01','1111111','管理员','1212112',1,'15293974687','121212@qq.com','https://env-00jxuc2o76k9.normal.cloudstatic.cn/avatar/1765629123191_xin.jpg',0,'2025-12-13 20:27:42','2026-01-10 16:56:19'),(14,'test02','111111','弄囊贝','123456789',1,'15232323232','1213123@qq.com','https://env-00jxuc2o76k9.normal.cloudstatic.cn/avatar/admin.jpg',0,'2025-12-17 19:49:00','2025-12-17 19:49:00'),(15,'test03','111111','测试3','11111',0,'15233232323','121212122@qq.com','https://env-00jxuc2o76k9.normal.cloudstatic.cn/avatar/admin.jpg',0,'2025-12-20 21:52:12','2025-12-20 21:52:34'),(16,'test04','111111','测试4','121212121',1,'15212381313','12121212@qq.com','https://env-00jxuc2o76k9.normal.cloudstatic.cn/avatar/admin.jpg',0,'2025-12-20 21:53:45','2025-12-20 21:53:45'),(17,'test05','111111','测试5','212121212121',0,'15213232323','1213@qq.com','https://env-00jxuc2o76k9.normal.cloudstatic.cn/avatar/1768061460303_huanghou.jpg',0,'2025-12-25 17:43:26','2025-12-25 17:43:26'),(18,'test06','111111','测试06','1231231231',0,'16343434343','23425424@qq.com','https://env-00jxuc2o76k9.normal.cloudstatic.cn/avatar/admin.jpg',0,'2025-12-29 16:38:20','2025-12-29 16:38:20'),(24,'qwe','111111','asdasdas','12314234',1,'14232323232','1212@qq.com','https://env-00jxuc2o76k9.normal.cloudstatic.cn/avatar/admin.jpg',0,'2026-01-10 18:00:49','2026-01-10 18:00:49'),(25,'qwe1','111111','asdas','123123131',1,'17445454545','12131@qq.com','https://env-00jxuc2o76k9.normal.cloudstatic.cn/avatar/admin.jpg',0,'2026-01-10 18:02:33','2026-01-10 18:02:33'),(42,'ljy','$argon2id$v=19$m=65536,t=3,p=4$TZSSgGpK3UsQB22FSFhqJQ$vAB5IBGYCOpiKM+Ny4tOYCHBKikyRTVtUrUSGvFivk0','林小倩','111111111',0,NULL,NULL,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/avatar/admin.jpg',1,'2026-10-28 14:41:18','2026-11-20 17:18:19'),(43,'wyp','$argon2id$v=19$m=65536,t=3,p=4$DdxCbFSaDO6D8+dfjEqPGw$z7aY3BmIprpmaQLNyRMyzsbsXWlK7cNtuzGk8QTKkZs','韦女士',NULL,NULL,NULL,NULL,'https://env-00jxuc2o76k9.normal.cloudstatic.cn/avatar/admin.jpg',0,'2026-10-29 11:06:35','2026-11-13 16:27:40');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role`
--

DROP TABLE IF EXISTS `user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_role` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `club_id` bigint(20) NOT NULL DEFAULT '0' COMMENT '0=全局角色；非0=角色只在对应社团内生效',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_user_role_scope` (`user_id`,`role_id`,`club_id`) USING BTREE,
  KEY `idx_user_role_role` (`role_id`) USING BTREE,
  KEY `idx_user_role_club` (`club_id`) USING BTREE,
  CONSTRAINT `fk_user_role_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`),
  CONSTRAINT `fk_user_role_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role`
--

LOCK TABLES `user_role` WRITE;
/*!40000 ALTER TABLE `user_role` DISABLE KEYS */;
INSERT INTO `user_role` VALUES (1,8,3,0,'2026-10-28 10:44:49'),(2,8,2,1,'2026-10-28 10:44:49'),(3,9,2,2,'2026-10-28 10:44:49'),(4,8,2,2,'2026-10-28 10:44:49'),(5,8,2,3,'2026-10-28 10:44:49'),(6,8,2,4,'2026-10-28 10:44:49'),(7,8,2,6,'2026-10-28 10:44:49'),(8,8,2,10,'2026-10-28 10:44:49'),(9,8,2,8,'2026-10-28 10:44:49'),(10,8,2,9,'2026-10-28 10:44:49'),(11,8,2,5,'2026-10-28 10:44:49'),(12,8,2,7,'2026-10-28 10:44:49'),(17,15,1,0,'2026-10-28 10:44:49'),(18,9,1,0,'2026-10-28 10:44:49'),(19,16,1,0,'2026-10-28 10:44:49'),(20,18,1,0,'2026-10-28 10:44:49'),(21,25,1,0,'2026-10-28 10:44:49'),(22,24,1,0,'2026-10-28 10:44:49'),(25,8,1,0,'2026-10-28 10:44:49'),(26,17,1,0,'2026-10-28 10:44:49'),(39,14,1,0,'2026-10-28 11:19:45'),(41,42,3,3,'2026-10-28 14:41:18'),(42,43,1,0,'2026-10-29 11:06:35');
/*!40000 ALTER TABLE `user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Migrate activity tags to tag / activity_tag
--

-- 兼容旧数据中未预置的标签值
INSERT IGNORE INTO `tag` (`name`)
SELECT DISTINCT TRIM(`activity_type`) AS name
FROM `activity`
WHERE `activity_type` IS NOT NULL AND TRIM(`activity_type`) <> '';

INSERT IGNORE INTO `tag` (`name`)
SELECT DISTINCT TRIM(`activity_level`) AS name
FROM `activity`
WHERE `activity_level` IS NOT NULL AND TRIM(`activity_level`) <> '';

-- 回填活动标签关联
INSERT IGNORE INTO `activity_tag` (`activity_id`,`tag_id`)
SELECT a.id, t.id
FROM `activity` a
JOIN `tag` t ON t.name = TRIM(a.`activity_type`)
WHERE a.`activity_type` IS NOT NULL AND TRIM(a.`activity_type`) <> '';

INSERT IGNORE INTO `activity_tag` (`activity_id`,`tag_id`)
SELECT a.id, t.id
FROM `activity` a
JOIN `tag` t ON t.name = TRIM(a.`activity_level`)
WHERE a.`activity_level` IS NOT NULL AND TRIM(a.`activity_level`) <> '';

-- 标签管理权限
INSERT IGNORE INTO `permission` (`code`,`name`,`resource`,`action`)
VALUES ('tag:manage','管理标签','tag','manage');

INSERT IGNORE INTO `role_permission` (`role_id`,`permission_id`)
SELECT r.id, p.id
FROM `role` r
JOIN `permission` p ON p.code = 'tag:manage'
WHERE r.code = 'ADMIN';

-- 组织架构管理权限
INSERT IGNORE INTO `permission` (`code`,`name`,`resource`,`action`)
VALUES ('organization:manage','管理组织架构','organization','manage');

INSERT IGNORE INTO `role_permission` (`role_id`,`permission_id`)
SELECT r.id, p.id
FROM `role` r
JOIN `permission` p ON p.code = 'organization:manage'
WHERE r.code = 'ADMIN';

-- 删除旧的分类、等级列（数据已回填到 activity_tag）
ALTER TABLE `activity`
  DROP INDEX `idx_activity_type`,
  DROP INDEX `idx_activity_level`,
  DROP COLUMN `activity_type`,
  DROP COLUMN `activity_level`;

--
-- Dumping events for database 'graduation'
--

--
-- Dumping routines for database 'graduation'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-25 20:56:35
