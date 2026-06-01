-- MySQL dump 10.13  Distrib 8.0.35, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: sky_take_out
-- ------------------------------------------------------
-- Server version	8.0.35

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `address_book`
--

DROP TABLE IF EXISTS `address_book`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address_book` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `consignee` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '收货人',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '性别',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '手机号',
  `province_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '省级区划编号',
  `province_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '省级名称',
  `city_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '市级区划编号',
  `city_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '市级名称',
  `district_code` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '区级区划编号',
  `district_name` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '区级名称',
  `detail` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '详细地址',
  `label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '标签',
  `is_default` tinyint(1) NOT NULL DEFAULT '0' COMMENT '默认 0 否 1是',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='地址簿';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address_book`
--

LOCK TABLES `address_book` WRITE;
/*!40000 ALTER TABLE `address_book` DISABLE KEYS */;
INSERT INTO `address_book` VALUES (4,4,'张三','0','15665325623','44','广东省','4452','揭阳市','445222','揭西县','棉湖中学','3',0),(6,4,'sun','0','15669856523','44','广东省','4402','韶关市','440204','浈江区','新韶镇大学路288号','3',1);
/*!40000 ALTER TABLE `address_book` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` int DEFAULT NULL COMMENT '类型   1 菜品分类 2 套餐分类',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '分类名称',
  `sort` int NOT NULL DEFAULT '0' COMMENT '顺序',
  `status` int DEFAULT NULL COMMENT '分类状态 0:禁用，1:启用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint DEFAULT NULL COMMENT '创建人',
  `update_user` bigint DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_category_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='菜品及套餐分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (11,1,'酒水饮料',10,1,'2022-06-09 22:09:18','2022-06-09 22:09:18',1,1),(12,1,'传统主食',9,1,'2022-06-09 22:09:32','2022-06-09 22:18:53',1,1),(13,2,'人气套餐',12,1,'2022-06-09 22:11:38','2022-06-10 11:04:40',1,1),(15,2,'商务套餐',13,1,'2022-06-09 22:14:10','2022-06-10 11:04:48',1,1),(16,1,'蜀味烤鱼',4,1,'2022-06-09 22:15:37','2022-08-31 14:27:25',1,1),(17,1,'蜀味牛蛙',5,1,'2022-06-09 22:16:14','2022-08-31 14:39:44',1,1),(18,1,'特色蒸菜',6,1,'2022-06-09 22:17:42','2022-06-09 22:17:42',1,1),(19,1,'新鲜时蔬',7,1,'2022-06-09 22:18:12','2022-06-09 22:18:28',1,1),(20,1,'水煮鱼',8,1,'2022-06-09 22:22:29','2022-06-09 22:23:45',1,1),(21,1,'汤类',11,1,'2022-06-10 10:51:47','2022-06-10 10:51:47',1,1);
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dish`
--

DROP TABLE IF EXISTS `dish`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dish` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '菜品名称',
  `category_id` bigint NOT NULL COMMENT '菜品分类id',
  `price` decimal(10,2) DEFAULT NULL COMMENT '菜品价格',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '图片',
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '描述信息',
  `status` int DEFAULT '1' COMMENT '0 停售 1 起售',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint DEFAULT NULL COMMENT '创建人',
  `update_user` bigint DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_dish_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='菜品';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dish`
--

LOCK TABLES `dish` WRITE;
/*!40000 ALTER TABLE `dish` DISABLE KEYS */;
INSERT INTO `dish` VALUES (46,'王老吉',11,6.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/1.png','',1,'2022-06-09 22:40:47','2026-03-16 17:30:05',1,1),(47,'北冰洋',11,4.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/2.png','还是小时候的味道',1,'2022-06-10 09:18:49','2022-06-10 09:18:49',1,1),(48,'雪花啤酒',11,4.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/3.png','',1,'2022-06-10 09:22:54','2022-06-10 09:22:54',1,1),(49,'米饭',12,2.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/4.png','精选五常大米',1,'2022-06-10 09:30:17','2022-06-10 09:30:17',1,1),(50,'馒头',12,1.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/5.png','优质面粉',1,'2022-06-10 09:34:28','2022-06-10 09:34:28',1,1),(51,'老坛酸菜鱼',20,56.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/6.png','原料：汤，草鱼，酸菜',1,'2022-06-10 09:40:51','2022-06-10 09:40:51',1,1),(52,'经典酸菜鮰鱼',20,66.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/7.png','原料：酸菜，江团，鮰鱼',1,'2022-06-10 09:46:02','2022-06-10 09:46:02',1,1),(53,'蜀味水煮草鱼',20,38.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/8.png','原料：草鱼，汤',1,'2022-06-10 09:48:37','2022-06-10 09:48:37',1,1),(54,'清炒小油菜',19,18.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/9.png','原料：小油菜',1,'2022-06-10 09:51:46','2022-06-10 09:51:46',1,1),(55,'蒜蓉娃娃菜',19,18.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/10.png','原料：蒜，娃娃菜',1,'2022-06-10 09:53:37','2022-06-10 09:53:37',1,1),(56,'清炒西兰花',19,18.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/11.png','原料：西兰花',1,'2022-06-10 09:55:44','2022-06-10 09:55:44',1,1),(57,'炝炒圆白菜',19,18.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/12.png','原料：圆白菜',1,'2022-06-10 09:58:35','2022-06-10 09:58:35',1,1),(58,'清蒸鲈鱼',18,98.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/13.png','原料：鲈鱼',1,'2022-06-10 10:12:28','2022-06-10 10:12:28',1,1),(59,'东坡肘子',18,138.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/14.png','原料：猪肘棒',1,'2022-06-10 10:24:03','2022-06-10 10:24:03',1,1),(60,'梅菜扣肉',18,58.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/15.png','原料：猪肉，梅菜',1,'2022-06-10 10:26:03','2022-06-10 10:26:03',1,1),(61,'剁椒鱼头',18,66.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/16.png','原料：鲢鱼，剁椒',1,'2022-06-10 10:28:54','2022-06-10 10:28:54',1,1),(62,'金汤酸菜牛蛙',17,88.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/17.png','原料：鲜活牛蛙，酸菜',1,'2022-06-10 10:33:05','2022-06-10 10:33:05',1,1),(63,'香锅牛蛙',17,88.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/18.png','配料：鲜活牛蛙，莲藕，青笋',1,'2022-06-10 10:35:40','2022-06-10 10:35:40',1,1),(64,'馋嘴牛蛙',17,88.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/19.png','配料：鲜活牛蛙，丝瓜，黄豆芽',1,'2022-06-10 10:37:52','2022-06-10 10:37:52',1,1),(65,'草鱼2斤',16,68.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/20.png','原料：草鱼，黄豆芽，莲藕',1,'2022-06-10 10:41:08','2022-06-10 10:41:08',1,1),(66,'江团鱼2斤',16,119.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/21.png','配料：江团鱼，黄豆芽，莲藕',1,'2022-06-10 10:42:42','2022-06-10 10:42:42',1,1),(67,'鮰鱼2斤',16,72.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/22.png','原料：鮰鱼，黄豆芽，莲藕',1,'2022-06-10 10:43:56','2022-06-10 10:43:56',1,1),(68,'鸡蛋汤',21,4.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/26.png','配料：鸡蛋，紫菜',1,'2022-06-10 10:54:25','2022-06-10 10:54:25',1,1),(69,'平菇豆腐汤',21,6.00,'https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/27.png','配料：豆腐，平菇',1,'2022-06-10 10:55:02','2022-06-10 10:55:02',1,1);
/*!40000 ALTER TABLE `dish` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dish_flavor`
--

DROP TABLE IF EXISTS `dish_flavor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dish_flavor` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `dish_id` bigint NOT NULL COMMENT '菜品',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '口味名称',
  `value` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '口味数据list',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='菜品口味关系表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dish_flavor`
--

LOCK TABLES `dish_flavor` WRITE;
/*!40000 ALTER TABLE `dish_flavor` DISABLE KEYS */;
INSERT INTO `dish_flavor` VALUES (40,10,'甜味','[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]'),(41,7,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(42,7,'温度','[\"热饮\",\"常温\",\"去冰\",\"少冰\",\"多冰\"]'),(45,6,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(46,6,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(47,5,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(48,5,'甜味','[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]'),(49,2,'甜味','[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]'),(50,4,'甜味','[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]'),(51,3,'甜味','[\"无糖\",\"少糖\",\"半糖\",\"多糖\",\"全糖\"]'),(52,3,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(86,52,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(87,52,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(88,51,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(89,51,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(92,53,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(93,53,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(94,54,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\"]'),(95,56,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(96,57,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(97,60,'忌口','[\"不要葱\",\"不要蒜\",\"不要香菜\",\"不要辣\"]'),(101,66,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(102,67,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]'),(103,65,'辣度','[\"不辣\",\"微辣\",\"中辣\",\"重辣\"]');
/*!40000 ALTER TABLE `dish_flavor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '姓名',
  `username` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '用户名',
  `password` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '密码',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '手机号',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '性别',
  `id_number` varchar(18) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '身份证号',
  `status` int NOT NULL DEFAULT '1' COMMENT '状态 0:禁用，1:启用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint DEFAULT NULL COMMENT '创建人',
  `update_user` bigint DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='员工信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,'管理员','admin','e10adc3949ba59abbe56e057f20f883e','13812312312','1','110101199001010047',1,'2022-02-15 15:51:20','2022-02-17 09:16:20',10,1),(2,'李四','lisi','e10adc3949ba59abbe56e057f20f883e','15569856359','1','111222333444555666',1,NULL,'2026-03-16 17:42:40',NULL,1),(5,'王五','wangwu','e10adc3949ba59abbe56e057f20f883e','15698569856','1','111222333445556666',1,'2026-05-08 11:32:41','2026-05-08 11:32:41',1,1),(6,'赵六','zhaoliu','e10adc3949ba59abbe56e057f20f883e','15698965458','1','111122223333445566',1,'2026-05-08 12:50:14','2026-05-17 21:53:09',1,1),(7,'黑马程序员','itcast','e10adc3949ba59abbe56e057f20f883e','15666523265','1','111222333444555666',1,'2026-05-18 09:37:03','2026-05-18 13:15:41',1,1);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_detail`
--

DROP TABLE IF EXISTS `order_detail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_detail` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '名字',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '图片',
  `order_id` bigint NOT NULL COMMENT '订单id',
  `dish_id` bigint DEFAULT NULL COMMENT '菜品id',
  `setmeal_id` bigint DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '口味',
  `number` int NOT NULL DEFAULT '1' COMMENT '数量',
  `amount` decimal(10,2) NOT NULL COMMENT '金额',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='订单明细表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_detail`
--

LOCK TABLES `order_detail` WRITE;
/*!40000 ALTER TABLE `order_detail` DISABLE KEYS */;
INSERT INTO `order_detail` VALUES (28,'鮰鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/22.png',16,67,NULL,'不辣',1,72.00),(29,'鮰鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/22.png',17,67,NULL,'不辣',1,72.00),(30,'鮰鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/22.png',18,67,NULL,'不辣',1,72.00),(31,'鮰鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/22.png',19,67,NULL,'不辣',1,72.00),(32,'鮰鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/22.png',20,67,NULL,'不辣',1,72.00),(33,'鮰鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/22.png',21,67,NULL,'不辣',1,72.00),(34,'鮰鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/22.png',22,67,NULL,'不辣',1,72.00),(35,'江团鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/21.png',22,66,NULL,'不辣',1,119.00),(36,'鮰鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/22.png',23,67,NULL,'不辣',1,72.00),(37,'江团鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/21.png',23,66,NULL,'不辣',1,119.00),(38,'剁椒鱼头','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/16.png',23,61,NULL,NULL,1,66.00),(39,'鮰鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/22.png',24,67,NULL,'不辣',1,72.00),(40,'鮰鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/22.png',25,67,NULL,'不辣',1,72.00),(41,'江团鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/21.png',25,66,NULL,'不辣',1,119.00),(42,'鮰鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/22.png',26,67,NULL,'不辣',1,72.00),(43,'江团鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/21.png',26,66,NULL,'不辣',1,119.00),(44,'鮰鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/22.png',27,67,NULL,'不辣',1,72.00),(45,'江团鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/21.png',27,66,NULL,'不辣',1,119.00),(46,'香锅牛蛙','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/18.png',28,63,NULL,NULL,1,88.00),(47,'金汤酸菜牛蛙','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/17.png',28,62,NULL,NULL,1,88.00),(48,'蒜蓉娃娃菜','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/10.png',29,55,NULL,NULL,1,18.00),(49,'香锅牛蛙','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/18.png',30,63,NULL,NULL,1,88.00),(50,'金汤酸菜牛蛙','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/17.png',30,62,NULL,NULL,1,88.00),(51,'草鱼2斤','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/20.png',31,65,NULL,'不辣',1,68.00),(52,'蒜蓉娃娃菜','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/10.png',32,55,NULL,NULL,1,18.00),(53,'香锅牛蛙','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/18.png',33,63,NULL,NULL,1,88.00),(54,'金汤酸菜牛蛙','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/17.png',33,62,NULL,NULL,1,88.00),(55,'香锅牛蛙','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/18.png',34,63,NULL,NULL,1,88.00),(56,'金汤酸菜牛蛙','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/17.png',34,62,NULL,NULL,1,88.00),(57,'香锅牛蛙','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/18.png',35,63,NULL,NULL,1,88.00),(58,'金汤酸菜牛蛙','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/17.png',35,62,NULL,NULL,1,88.00);
/*!40000 ALTER TABLE `order_detail` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `number` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '订单号',
  `status` int NOT NULL DEFAULT '1' COMMENT '订单状态 1待付款 2待接单 3已接单 4派送中 5已完成 6已取消 7退款',
  `user_id` bigint NOT NULL COMMENT '下单用户',
  `address_book_id` bigint NOT NULL COMMENT '地址id',
  `order_time` datetime NOT NULL COMMENT '下单时间',
  `checkout_time` datetime DEFAULT NULL COMMENT '结账时间',
  `pay_method` int NOT NULL DEFAULT '1' COMMENT '支付方式 1微信,2支付宝',
  `pay_status` tinyint NOT NULL DEFAULT '0' COMMENT '支付状态 0未支付 1已支付 2退款',
  `amount` decimal(10,2) NOT NULL COMMENT '实收金额',
  `remark` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '备注',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '手机号',
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '地址',
  `user_name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '用户名称',
  `consignee` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '收货人',
  `cancel_reason` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '订单取消原因',
  `rejection_reason` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '订单拒绝原因',
  `cancel_time` datetime DEFAULT NULL COMMENT '订单取消时间',
  `estimated_delivery_time` datetime DEFAULT NULL COMMENT '预计送达时间',
  `delivery_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '配送状态  1立即送出  0选择具体时间',
  `delivery_time` datetime DEFAULT NULL COMMENT '送达时间',
  `pack_amount` int DEFAULT NULL COMMENT '打包费',
  `tableware_number` int DEFAULT NULL COMMENT '餐具数量',
  `tableware_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '餐具数量状态  1按餐量提供  0选择具体数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='订单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (16,'1778069412952',6,4,4,'2026-05-06 20:10:13','2026-05-06 20:10:15',1,1,79.00,NULL,NULL,NULL,NULL,NULL,'菜品已销售完，暂时无法接单',NULL,'2026-05-07 14:52:02',NULL,1,NULL,NULL,NULL,1),(17,'1778069489566',6,4,4,'2026-05-06 20:11:30','2026-05-06 20:11:31',1,1,79.00,NULL,NULL,NULL,NULL,NULL,'菜品已销售完，暂时无法接单',NULL,'2026-05-07 14:52:00',NULL,1,NULL,NULL,NULL,1),(18,'1778069781856',6,4,4,'2026-05-06 20:16:22','2026-05-06 20:16:25',1,1,79.00,NULL,'15665325623','广东省揭阳市揭西县棉湖中学',NULL,'张三',NULL,'订单量较多，暂时无法接单','2026-05-06 23:20:45',NULL,1,NULL,NULL,NULL,1),(19,'1778069864735',6,4,4,'2026-05-06 20:17:45','2026-05-06 20:17:46',1,1,79.00,NULL,'15665325623','广东省揭阳市揭西县棉湖中学',NULL,'张三','用户取消',NULL,'2026-05-06 21:01:06',NULL,1,NULL,NULL,NULL,1),(20,'1778069963289',6,4,4,'2026-05-06 20:19:23','2026-05-06 20:19:25',1,1,79.00,'','15665325623','广东省揭阳市揭西县棉湖中学',NULL,'张三','用户取消',NULL,'2026-05-06 21:00:46',NULL,1,NULL,1,1,0),(21,'1778069993267',6,4,4,'2026-05-06 20:19:53','2026-05-06 20:19:55',1,1,79.00,'','15665325623','广东省揭阳市揭西县棉湖中学',NULL,'张三','用户取消',NULL,'2026-05-06 21:00:32',NULL,1,NULL,1,2,0),(22,'1778077084682',6,4,4,'2026-05-06 22:18:05','2026-05-06 22:18:07',1,1,199.00,'','15665325623','广东省揭阳市揭西县棉湖中学',NULL,'张三','订单量较多，暂时无法接单',NULL,'2026-05-06 23:25:44',NULL,1,NULL,2,0,0),(23,'1778081157540',5,4,4,'2026-05-06 23:25:58','2026-05-06 23:25:59',1,1,266.00,'','15665325623','广东省揭阳市揭西县棉湖中学',NULL,'张三',NULL,NULL,NULL,NULL,1,'2026-05-06 23:36:53',3,0,0),(24,'1778113340323',6,4,6,'2026-05-07 08:22:20','2026-05-07 08:22:22',1,1,79.00,'','15669856523','广东省韶关市浈江区新韶镇大学路288号',NULL,'sun',NULL,'菜品已销售完，暂时无法接单','2026-05-07 14:52:11',NULL,1,NULL,1,0,0),(25,'1778113597604',6,4,6,'2026-05-07 08:26:38','2026-05-07 08:26:40',1,1,199.00,'','15669856523','广东省韶关市浈江区新韶镇大学路288号',NULL,'sun',NULL,'订单量较多，暂时无法接单','2026-05-07 14:52:08',NULL,1,NULL,2,0,0),(26,'1778136743350',6,4,6,'2026-05-07 14:52:23',NULL,1,0,199.00,'','15669856523','广东省韶关市浈江区新韶镇大学路288号',NULL,'sun','订单超时未支付，系统自动取消',NULL,'2026-05-07 15:02:46',NULL,1,NULL,2,0,0),(27,'1778137418021',5,4,6,'2026-05-07 15:03:38','2026-05-07 15:03:40',1,1,199.00,'','15669856523','广东省韶关市浈江区新韶镇大学路288号',NULL,'sun',NULL,NULL,NULL,NULL,1,NULL,2,0,0),(28,'1778138374145',6,4,6,'2026-05-07 15:19:34','2026-05-07 15:19:37',1,1,184.00,'','15669856523','广东省韶关市浈江区新韶镇大学路288号',NULL,'sun',NULL,'订单量较多，暂时无法接单','2026-05-07 16:11:01',NULL,1,NULL,2,0,0),(29,'1778138539524',6,4,6,'2026-05-07 15:22:20','2026-05-07 15:22:21',1,1,25.00,'','15669856523','广东省韶关市浈江区新韶镇大学路288号',NULL,'sun',NULL,'餐厅已打烊，暂时无法接单','2026-05-07 16:10:59',NULL,1,NULL,1,0,0),(30,'1778138632987',6,4,6,'2026-05-07 15:23:53','2026-05-07 15:23:55',1,1,184.00,'','15669856523','广东省韶关市浈江区新韶镇大学路288号',NULL,'sun',NULL,'订单量较多，暂时无法接单','2026-05-07 16:10:56',NULL,1,NULL,2,0,0),(31,'1778138677360',6,4,6,'2026-05-07 15:24:37','2026-05-07 15:24:39',1,1,75.00,'','15669856523','广东省韶关市浈江区新韶镇大学路288号',NULL,'sun',NULL,'菜品已销售完，暂时无法接单','2026-05-07 16:10:54',NULL,1,NULL,1,0,0),(32,'1778139008058',5,4,6,'2026-05-07 15:30:08','2026-05-07 15:30:10',1,1,25.00,'','15669856523','广东省韶关市浈江区新韶镇大学路288号',NULL,'sun',NULL,NULL,NULL,NULL,1,'2026-05-07 16:10:45',1,0,0),(33,'1778139190864',6,4,6,'2026-05-07 15:33:11','2026-05-07 15:33:13',1,1,184.00,'','15669856523','广东省韶关市浈江区新韶镇大学路288号',NULL,'sun','订单量较多，暂时无法接单',NULL,'2026-05-07 16:11:06',NULL,1,NULL,2,0,0),(34,'1778139725985',3,4,6,'2026-05-07 15:42:06','2026-05-07 15:42:08',1,1,184.00,'','15669856523','广东省韶关市浈江区新韶镇大学路288号',NULL,'sun',NULL,NULL,NULL,'2026-05-07 16:41:00',1,NULL,2,1,0),(35,'1778140843013',3,4,6,'2026-05-07 16:00:43','2026-05-07 16:00:45',1,1,184.00,'','15669856523','广东省韶关市浈江区新韶镇大学路288号',NULL,'sun',NULL,NULL,NULL,'2026-05-07 17:00:00',1,NULL,2,0,0);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `setmeal`
--

DROP TABLE IF EXISTS `setmeal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `setmeal` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `category_id` bigint NOT NULL COMMENT '菜品分类id',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL COMMENT '套餐名称',
  `price` decimal(10,2) NOT NULL COMMENT '套餐价格',
  `status` int DEFAULT '1' COMMENT '售卖状态 0:停售 1:起售',
  `description` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '描述信息',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '图片',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint DEFAULT NULL COMMENT '创建人',
  `update_user` bigint DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_setmeal_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='套餐';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `setmeal`
--

LOCK TABLES `setmeal` WRITE;
/*!40000 ALTER TABLE `setmeal` DISABLE KEYS */;
INSERT INTO `setmeal` VALUES (32,13,'测试套餐1',60.00,1,'','https://web-tliasser.oss-cn-shenzhen.aliyuncs.com/721c727b-da92-41ac-8c5a-5c1e45b89d53.jpg','2026-03-16 17:41:32','2026-05-20 12:45:24',1,1);
/*!40000 ALTER TABLE `setmeal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `setmeal_dish`
--

DROP TABLE IF EXISTS `setmeal_dish`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `setmeal_dish` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `setmeal_id` bigint DEFAULT NULL COMMENT '套餐id',
  `dish_id` bigint DEFAULT NULL COMMENT '菜品id',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '菜品名称 （冗余字段）',
  `price` decimal(10,2) DEFAULT NULL COMMENT '菜品单价（冗余字段）',
  `copies` int DEFAULT NULL COMMENT '菜品份数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='套餐菜品关系';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `setmeal_dish`
--

LOCK TABLES `setmeal_dish` WRITE;
/*!40000 ALTER TABLE `setmeal_dish` DISABLE KEYS */;
INSERT INTO `setmeal_dish` VALUES (47,32,65,'草鱼2斤',68.00,1),(48,32,66,'江团鱼2斤',119.00,1),(49,32,67,'鮰鱼2斤',72.00,1);
/*!40000 ALTER TABLE `setmeal_dish` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shopping_cart`
--

DROP TABLE IF EXISTS `shopping_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shopping_cart` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '商品名称',
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '图片',
  `user_id` bigint NOT NULL COMMENT '主键',
  `dish_id` bigint DEFAULT NULL COMMENT '菜品id',
  `setmeal_id` bigint DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '口味',
  `number` int NOT NULL DEFAULT '1' COMMENT '数量',
  `amount` decimal(10,2) NOT NULL COMMENT '金额',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='购物车';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shopping_cart`
--

LOCK TABLES `shopping_cart` WRITE;
/*!40000 ALTER TABLE `shopping_cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `shopping_cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `openid` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '微信用户唯一标识',
  `name` varchar(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '姓名',
  `phone` varchar(11) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '手机号',
  `sex` varchar(2) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '性别',
  `id_number` varchar(18) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '身份证号',
  `avatar` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '头像',
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='用户信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (4,'oK_Gu7bEmhuMxFTK6XhVT6WuQKII',NULL,NULL,NULL,NULL,NULL,'2026-03-16 20:32:44');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ai_chat_message`
--

DROP TABLE IF EXISTS `ai_chat_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_chat_message` (
  `id`          bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id`     bigint DEFAULT NULL COMMENT 'C端用户ID',
  `employee_id` bigint DEFAULT NULL COMMENT '管理员ID',
  `role`        varchar(16) NOT NULL COMMENT 'user | assistant',
  `content`     text NOT NULL COMMENT '消息内容',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_employee_id` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI聊天消息记录';
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-22 11:33:57
