-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl3196870
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl3196870`
--

/*!40000 DROP DATABASE IF EXISTS `cl3196870`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl3196870` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl3196870`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dabianlunwen`
--

DROP TABLE IF EXISTS `dabianlunwen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dabianlunwen` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `timubianhao` varchar(200) DEFAULT NULL COMMENT '题目编号',
  `ketimingcheng` varchar(200) DEFAULT NULL COMMENT '课题名称',
  `timuleixing` varchar(200) DEFAULT NULL COMMENT '题目类型',
  `zhuanye` varchar(200) DEFAULT NULL COMMENT '专业',
  `ketixingzhi` longtext COMMENT '课题性质',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `lunwenjianjie` longtext COMMENT '论文简介',
  `lunwenfujian` longtext COMMENT '论文附件',
  `tijiaoshijian` datetime DEFAULT NULL COMMENT '提交时间',
  `pingfenzhuangtai` varchar(200) DEFAULT NULL COMMENT '评分状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8 COMMENT='答辩论文';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dabianlunwen`
--

LOCK TABLES `dabianlunwen` WRITE;
/*!40000 ALTER TABLE `dabianlunwen` DISABLE KEYS */;
INSERT INTO `dabianlunwen` VALUES (121,'2024-02-27 04:32:50','题目编号1','课题名称1','题目类型1','专业1','课题性质1','教师工号1','教师姓名1','学号1','学生姓名1','论文简介1','','2024-02-27 12:32:50','已评分'),(122,'2024-02-27 04:32:50','题目编号2','课题名称2','题目类型2','专业2','课题性质2','教师工号2','教师姓名2','学号2','学生姓名2','论文简介2','','2024-02-27 12:32:50','已评分'),(123,'2024-02-27 04:32:50','题目编号3','课题名称3','题目类型3','专业3','课题性质3','教师工号3','教师姓名3','学号3','学生姓名3','论文简介3','','2024-02-27 12:32:50','已评分'),(124,'2024-02-27 04:32:50','题目编号4','课题名称4','题目类型4','专业4','课题性质4','教师工号4','教师姓名4','学号4','学生姓名4','论文简介4','','2024-02-27 12:32:50','已评分'),(125,'2024-02-27 04:32:50','题目编号5','课题名称5','题目类型5','专业5','课题性质5','教师工号5','教师姓名5','学号5','学生姓名5','论文简介5','','2024-02-27 12:32:50','已评分'),(126,'2024-02-27 04:32:50','题目编号6','课题名称6','题目类型6','专业6','课题性质6','教师工号6','教师姓名6','学号6','学生姓名6','论文简介6','','2024-02-27 12:32:50','已评分');
/*!40000 ALTER TABLE `dabianlunwen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `daibanxinxi`
--

DROP TABLE IF EXISTS `daibanxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `daibanxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `biaoti` varchar(200) DEFAULT NULL COMMENT '标题',
  `neirong` varchar(200) DEFAULT NULL COMMENT '内容',
  `tixingshijian` datetime DEFAULT NULL COMMENT '提醒时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=157 DEFAULT CHARSET=utf8 COMMENT='待办信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `daibanxinxi`
--

LOCK TABLES `daibanxinxi` WRITE;
/*!40000 ALTER TABLE `daibanxinxi` DISABLE KEYS */;
INSERT INTO `daibanxinxi` VALUES (151,'2024-02-27 04:32:51','学号1','学生姓名1','标题1','内容1','2024-02-27 12:32:51'),(152,'2024-02-27 04:32:51','学号2','学生姓名2','标题2','内容2','2024-02-27 12:32:51'),(153,'2024-02-27 04:32:51','学号3','学生姓名3','标题3','内容3','2024-02-27 12:32:51'),(154,'2024-02-27 04:32:51','学号4','学生姓名4','标题4','内容4','2024-02-27 12:32:51'),(155,'2024-02-27 04:32:51','学号5','学生姓名5','标题5','内容5','2024-02-27 12:32:51'),(156,'2024-02-27 04:32:51','学号6','学生姓名6','标题6','内容6','2024-02-27 12:32:51');
/*!40000 ALTER TABLE `daibanxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiaoshi`
--

DROP TABLE IF EXISTS `jiaoshi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiaoshi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaoshigonghao` varchar(200) NOT NULL COMMENT '教师工号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `jiaoshixingming` varchar(200) NOT NULL COMMENT '教师姓名',
  `touxiang` longtext COMMENT '头像',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiaoshigonghao` (`jiaoshigonghao`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8 COMMENT='教师';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiaoshi`
--

LOCK TABLES `jiaoshi` WRITE;
/*!40000 ALTER TABLE `jiaoshi` DISABLE KEYS */;
INSERT INTO `jiaoshi` VALUES (51,'2024-02-27 04:32:50','教师工号1','123456','教师姓名1','file/jiaoshiTouxiang1.jpg','19819881111','男'),(52,'2024-02-27 04:32:50','教师工号2','123456','教师姓名2','file/jiaoshiTouxiang2.jpg','19819881112','男'),(53,'2024-02-27 04:32:50','教师工号3','123456','教师姓名3','file/jiaoshiTouxiang3.jpg','19819881113','男'),(54,'2024-02-27 04:32:50','教师工号4','123456','教师姓名4','file/jiaoshiTouxiang4.jpg','19819881114','男'),(55,'2024-02-27 04:32:50','教师工号5','123456','教师姓名5','file/jiaoshiTouxiang5.jpg','19819881115','男'),(56,'2024-02-27 04:32:50','教师工号6','123456','教师姓名6','file/jiaoshiTouxiang6.jpg','19819881116','男');
/*!40000 ALTER TABLE `jiaoshi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kaitibaogao`
--

DROP TABLE IF EXISTS `kaitibaogao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kaitibaogao` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `timubianhao` varchar(200) DEFAULT NULL COMMENT '题目编号',
  `ketimingcheng` varchar(200) DEFAULT NULL COMMENT '课题名称',
  `timuleixing` varchar(200) DEFAULT NULL COMMENT '题目类型',
  `zhuanye` varchar(200) DEFAULT NULL COMMENT '专业',
  `ketixingzhi` longtext COMMENT '课题性质',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `kaitibaogao` longtext COMMENT '开题报告',
  `tijiaoshijian` datetime DEFAULT NULL COMMENT '提交时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8 COMMENT='开题报告';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kaitibaogao`
--

LOCK TABLES `kaitibaogao` WRITE;
/*!40000 ALTER TABLE `kaitibaogao` DISABLE KEYS */;
INSERT INTO `kaitibaogao` VALUES (111,'2024-02-27 04:32:50','题目编号1','课题名称1','题目类型1','专业1','课题性质1','教师工号1','教师姓名1','学号1','学生姓名1','','2024-02-27 12:32:50'),(112,'2024-02-27 04:32:50','题目编号2','课题名称2','题目类型2','专业2','课题性质2','教师工号2','教师姓名2','学号2','学生姓名2','','2024-02-27 12:32:50'),(113,'2024-02-27 04:32:50','题目编号3','课题名称3','题目类型3','专业3','课题性质3','教师工号3','教师姓名3','学号3','学生姓名3','','2024-02-27 12:32:50'),(114,'2024-02-27 04:32:50','题目编号4','课题名称4','题目类型4','专业4','课题性质4','教师工号4','教师姓名4','学号4','学生姓名4','','2024-02-27 12:32:50'),(115,'2024-02-27 04:32:50','题目编号5','课题名称5','题目类型5','专业5','课题性质5','教师工号5','教师姓名5','学号5','学生姓名5','','2024-02-27 12:32:50'),(116,'2024-02-27 04:32:50','题目编号6','课题名称6','题目类型6','专业6','课题性质6','教师工号6','教师姓名6','学号6','学生姓名6','','2024-02-27 12:32:50');
/*!40000 ALTER TABLE `kaitibaogao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lunwenchugao`
--

DROP TABLE IF EXISTS `lunwenchugao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lunwenchugao` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `timubianhao` varchar(200) DEFAULT NULL COMMENT '题目编号',
  `ketimingcheng` varchar(200) DEFAULT NULL COMMENT '课题名称',
  `timuleixing` varchar(200) DEFAULT NULL COMMENT '题目类型',
  `zhuanye` varchar(200) DEFAULT NULL COMMENT '专业',
  `ketixingzhi` longtext COMMENT '课题性质',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `chugaojianjie` longtext COMMENT '初稿简介',
  `chugaofujian` longtext COMMENT '初稿附件',
  `chugaoshijian` datetime DEFAULT NULL COMMENT '初稿时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=147 DEFAULT CHARSET=utf8 COMMENT='论文初稿';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lunwenchugao`
--

LOCK TABLES `lunwenchugao` WRITE;
/*!40000 ALTER TABLE `lunwenchugao` DISABLE KEYS */;
INSERT INTO `lunwenchugao` VALUES (141,'2024-02-27 04:32:51','题目编号1','课题名称1','题目类型1','专业1','课题性质1','教师工号1','教师姓名1','学号1','学生姓名1','初稿简介1','','2024-02-27 12:32:51'),(142,'2024-02-27 04:32:51','题目编号2','课题名称2','题目类型2','专业2','课题性质2','教师工号2','教师姓名2','学号2','学生姓名2','初稿简介2','','2024-02-27 12:32:51'),(143,'2024-02-27 04:32:51','题目编号3','课题名称3','题目类型3','专业3','课题性质3','教师工号3','教师姓名3','学号3','学生姓名3','初稿简介3','','2024-02-27 12:32:51'),(144,'2024-02-27 04:32:51','题目编号4','课题名称4','题目类型4','专业4','课题性质4','教师工号4','教师姓名4','学号4','学生姓名4','初稿简介4','','2024-02-27 12:32:51'),(145,'2024-02-27 04:32:51','题目编号5','课题名称5','题目类型5','专业5','课题性质5','教师工号5','教师姓名5','学号5','学生姓名5','初稿简介5','','2024-02-27 12:32:51'),(146,'2024-02-27 04:32:51','题目编号6','课题名称6','题目类型6','专业6','课题性质6','教师工号6','教师姓名6','学号6','学生姓名6','初稿简介6','','2024-02-27 12:32:51');
/*!40000 ALTER TABLE `lunwenchugao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-02-27 04:32:51','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-cardboard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"},{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common6\",\"menu\":\"管理员管理\",\"unicode\":\"&#xedad;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"学生\",\"menuJump\":\"列表\",\"tableName\":\"xuesheng\"}],\"fontClass\":\"icon-user2\",\"menu\":\"学生管理\",\"unicode\":\"&#xef98;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-similar\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"教师\",\"menuJump\":\"列表\",\"tableName\":\"jiaoshi\"}],\"fontClass\":\"icon-user8\",\"menu\":\"教师管理\",\"unicode\":\"&#xef9e;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"题目类型\",\"menuJump\":\"列表\",\"tableName\":\"timuleixing\"},{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"题目信息\",\"menuJump\":\"列表\",\"tableName\":\"timuxinxi\"}],\"fontClass\":\"icon-common6\",\"menu\":\"题目信息管理\",\"unicode\":\"&#xedad;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"查看\"],\"menu\":\"选题申请\",\"menuJump\":\"列表\",\"tableName\":\"xuantishenqing\"}],\"fontClass\":\"icon-common6\",\"menu\":\"选题申请管理\",\"unicode\":\"&#xedad;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"审核建议\",\"menuJump\":\"列表\",\"tableName\":\"shenhejianyi\"}],\"fontClass\":\"icon-common10\",\"menu\":\"审核建议管理\",\"unicode\":\"&#xedd1;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"开题报告\",\"menuJump\":\"列表\",\"tableName\":\"kaitibaogao\"}],\"fontClass\":\"icon-common44\",\"menu\":\"开题报告管理\",\"unicode\":\"&#xef28;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"论文初稿\",\"menuJump\":\"列表\",\"tableName\":\"lunwenchugao\"}],\"fontClass\":\"icon-common1\",\"menu\":\"论文初稿管理\",\"unicode\":\"&#xeda3;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"答辩论文\",\"menuJump\":\"列表\",\"tableName\":\"dabianlunwen\"}],\"fontClass\":\"icon-common24\",\"menu\":\"论文答辩管理\",\"unicode\":\"&#xee07;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\",\"删除\",\"评分统计\",\"首页统计\",\"首页总数\"],\"menu\":\"评分审核\",\"menuJump\":\"列表\",\"tableName\":\"pingfenshenhe\"}],\"fontClass\":\"icon-common10\",\"menu\":\"评分审核管理\",\"unicode\":\"&#xedd1;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"待办信息\",\"menuJump\":\"列表\",\"tableName\":\"daibanxinxi\"}],\"fontClass\":\"icon-common17\",\"menu\":\"待办信息管理\",\"unicode\":\"&#xedfe;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\",\"申请\"],\"menu\":\"题目信息\",\"menuJump\":\"列表\",\"tableName\":\"timuxinxi\"}],\"menu\":\"题目信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"查看\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"公告信息\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"选题申请\",\"menuJump\":\"列表\",\"tableName\":\"xuantishenqing\"}],\"fontClass\":\"icon-common6\",\"menu\":\"选题申请管理\",\"unicode\":\"&#xedad;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"查看\",\"删除\",\"进度\",\"开题报告\"],\"menu\":\"审核建议\",\"menuJump\":\"列表\",\"tableName\":\"shenhejianyi\"}],\"fontClass\":\"icon-common10\",\"menu\":\"审核建议管理\",\"unicode\":\"&#xedd1;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"提交\",\"初稿\"],\"menu\":\"开题报告\",\"menuJump\":\"列表\",\"tableName\":\"kaitibaogao\"}],\"fontClass\":\"icon-common44\",\"menu\":\"开题报告管理\",\"unicode\":\"&#xef28;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"答辩论文\"],\"menu\":\"论文初稿\",\"menuJump\":\"列表\",\"tableName\":\"lunwenchugao\"}],\"fontClass\":\"icon-common1\",\"menu\":\"论文初稿管理\",\"unicode\":\"&#xeda3;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"查看\",\"删除\",\"修改\"],\"menu\":\"答辩论文\",\"menuJump\":\"列表\",\"tableName\":\"dabianlunwen\"}],\"fontClass\":\"icon-common24\",\"menu\":\"论文答辩管理\",\"unicode\":\"&#xee07;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"评分审核\",\"menuJump\":\"列表\",\"tableName\":\"pingfenshenhe\"}],\"fontClass\":\"icon-common10\",\"menu\":\"评分审核管理\",\"unicode\":\"&#xedd1;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\"],\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common10\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xedd1;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-clothes\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"待办信息\",\"menuJump\":\"列表\",\"tableName\":\"daibanxinxi\"}],\"fontClass\":\"icon-common17\",\"menu\":\"待办信息管理\",\"unicode\":\"&#xedfe;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\",\"申请\"],\"menu\":\"题目信息\",\"menuJump\":\"列表\",\"tableName\":\"timuxinxi\"}],\"menu\":\"题目信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"查看\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"公告信息\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"学生\",\"tableName\":\"xuesheng\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"题目信息\",\"menuJump\":\"列表\",\"tableName\":\"timuxinxi\"},{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"题目类型\",\"menuJump\":\"列表\",\"tableName\":\"timuleixing\"}],\"fontClass\":\"icon-common6\",\"menu\":\"题目信息管理\",\"unicode\":\"&#xedad;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"查看\",\"删除\",\"审核建议\"],\"menu\":\"选题申请\",\"menuJump\":\"列表\",\"tableName\":\"xuantishenqing\"}],\"fontClass\":\"icon-common6\",\"menu\":\"选题申请管理\",\"unicode\":\"&#xedad;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-album\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"审核建议\",\"menuJump\":\"列表\",\"tableName\":\"shenhejianyi\"}],\"fontClass\":\"icon-common10\",\"menu\":\"审核建议管理\",\"unicode\":\"&#xedd1;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"开题报告\",\"menuJump\":\"列表\",\"tableName\":\"kaitibaogao\"}],\"fontClass\":\"icon-common44\",\"menu\":\"开题报告管理\",\"unicode\":\"&#xef28;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"论文初稿\",\"menuJump\":\"列表\",\"tableName\":\"lunwenchugao\"}],\"fontClass\":\"icon-common1\",\"menu\":\"论文初稿管理\",\"unicode\":\"&#xeda3;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"查看\",\"删除\",\"评分审核\"],\"menu\":\"答辩论文\",\"menuJump\":\"列表\",\"tableName\":\"dabianlunwen\"}],\"fontClass\":\"icon-common24\",\"menu\":\"论文答辩管理\",\"unicode\":\"&#xee07;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"评分统计\",\"首页统计\",\"首页总数\"],\"menu\":\"评分审核\",\"menuJump\":\"列表\",\"tableName\":\"pingfenshenhe\"}],\"fontClass\":\"icon-common10\",\"menu\":\"评分审核管理\",\"unicode\":\"&#xedd1;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-explore\",\"buttons\":[\"查看\",\"申请\"],\"menu\":\"题目信息\",\"menuJump\":\"列表\",\"tableName\":\"timuxinxi\"}],\"menu\":\"题目信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"查看\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"menu\":\"公告信息\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"教师\",\"tableName\":\"jiaoshi\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `introduction` longtext COMMENT '简介',
  `picture` longtext NOT NULL COMMENT '图片',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8 COMMENT='公告信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (31,'2024-02-27 04:32:50','青花瓷','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起','file/newsPicture1.jpg','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起， 隔江千万里，在瓶底书前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起， 晕开了局，如传世的青花瓷自顾自美丽，你眼带笑意，色白花青的锦鲤跃然于碗底，临摹宋体落款时却惦记着你，你隐藏在窑烧里千年的秘密，极细腻犹如绣花针落地，帘外芭蕉惹骤雨门环惹铜绿，而我路过那江南小镇惹了你，在泼墨山水画里，你从墨色深处被隐去，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天色等烟雨 ，而我在等你，月色被打捞起， 晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起 ，晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意。'),(32,'2024-02-27 04:32:50','理想三旬','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在','file/newsPicture2.jpg','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在，青春又醉倒在，籍籍无名的怀，靠嬉笑来虚度，聚散得慷慨，辗转却去不到，对的站台，如果漂泊是成长，必经的路牌，你迷醒岁月中，那贫瘠的未来，像遗憾季节里，未结果的爱，弄脏了每一页诗，吻最疼痛的告白，而风声吹到这，已不需要释怀，就老去吧，孤独别醒来，渴望的离开只是无处停摆就歌唱吧，眼睛眯起来而热泪的崩坏，只是没抵达的存在，就甜蜜地忍耐，繁星润湿窗台，光影跳动着像在，困倦里说爱，再无谓的感慨，以为明白，梦倒塌的地方，今已爬满青苔。'),(33,'2024-02-27 04:32:50','七里香','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠','file/newsPicture3.jpg','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，雨下整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，你是我唯一想要的了解，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，那饱满的稻穗幸福了这个季节，而你的脸颊像田里熟透的番茄，你突然对我说七里香的名字很美，我此刻却只想亲吻你倔强的嘴，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，是我唯一想要的了解。'),(34,'2024-02-27 04:32:50','江南','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸','file/newsPicture4.jpg','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天 抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，相信爱一天抵过永远。在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂。'),(35,'2024-02-27 04:32:50','那些你很冒险的梦','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落','file/newsPicture5.jpg','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心有多执着就加倍心痛，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，我不想放手 你松开的左手，你爱的放纵 我白不回天空，我输了 累了，但你再也 不回头，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，你真的不懂 我的爱已降落。'),(36,'2024-02-27 04:32:50','孤勇者','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望','file/newsPicture6.jpg','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望，不肯哭一场，爱你破烂的衣裳，却敢堵命运的枪，爱你和我那么像，缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，他们说 要戒了你的狂，就像擦掉了污垢，他们说 要顺台阶而上，而代价是低头，那就让我 不可 乘风，你一样骄傲着 那种孤勇，谁说对弈平凡的不算英雄，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你破烂的衣裳 却敢堵命运的枪，爱你和我那么像 缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，你的斑驳 与众不同 与众不同，你的沉默 震耳欲聋 震耳欲聋，You Are The Hero，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你来自于蛮荒 一生不借谁的光，你将造你的城邦 在废墟之上，去吗 去啊 以最卑微的梦，战吗 战啊 以最孤高的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄。');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pingfenshenhe`
--

DROP TABLE IF EXISTS `pingfenshenhe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pingfenshenhe` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `timubianhao` varchar(200) DEFAULT NULL COMMENT '题目编号',
  `ketimingcheng` varchar(200) DEFAULT NULL COMMENT '课题名称',
  `timuleixing` varchar(200) DEFAULT NULL COMMENT '题目类型',
  `zhuanye` varchar(200) DEFAULT NULL COMMENT '专业',
  `ketixingzhi` longtext COMMENT '课题性质',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `lunwenjianjie` longtext COMMENT '论文简介',
  `shenhejieguo` varchar(200) DEFAULT NULL COMMENT '审核结果',
  `pingfen` int(11) DEFAULT NULL COMMENT '评分',
  `pingjianeirong` longtext COMMENT '评价内容',
  `pingfenshijian` datetime DEFAULT NULL COMMENT '评分时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8 COMMENT='评分审核';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pingfenshenhe`
--

LOCK TABLES `pingfenshenhe` WRITE;
/*!40000 ALTER TABLE `pingfenshenhe` DISABLE KEYS */;
INSERT INTO `pingfenshenhe` VALUES (131,'2024-02-27 04:32:50','题目编号1','课题名称1','题目类型1','专业1','课题性质1','教师工号1','教师姓名1','学号1','学生姓名1','论文简介1','通过',1,'评价内容1','2024-02-27 12:32:50'),(132,'2024-02-27 04:32:50','题目编号2','课题名称2','题目类型2','专业2','课题性质2','教师工号2','教师姓名2','学号2','学生姓名2','论文简介2','通过',2,'评价内容2','2024-02-27 12:32:50'),(133,'2024-02-27 04:32:50','题目编号3','课题名称3','题目类型3','专业3','课题性质3','教师工号3','教师姓名3','学号3','学生姓名3','论文简介3','通过',3,'评价内容3','2024-02-27 12:32:50'),(134,'2024-02-27 04:32:50','题目编号4','课题名称4','题目类型4','专业4','课题性质4','教师工号4','教师姓名4','学号4','学生姓名4','论文简介4','通过',4,'评价内容4','2024-02-27 12:32:50'),(135,'2024-02-27 04:32:50','题目编号5','课题名称5','题目类型5','专业5','课题性质5','教师工号5','教师姓名5','学号5','学生姓名5','论文简介5','通过',5,'评价内容5','2024-02-27 12:32:50'),(136,'2024-02-27 04:32:50','题目编号6','课题名称6','题目类型6','专业6','课题性质6','教师工号6','教师姓名6','学号6','学生姓名6','论文简介6','通过',6,'评价内容6','2024-02-27 12:32:50');
/*!40000 ALTER TABLE `pingfenshenhe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shenhejianyi`
--

DROP TABLE IF EXISTS `shenhejianyi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shenhejianyi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `timubianhao` varchar(200) DEFAULT NULL COMMENT '题目编号',
  `ketimingcheng` varchar(200) DEFAULT NULL COMMENT '课题名称',
  `timuleixing` varchar(200) DEFAULT NULL COMMENT '题目类型',
  `zhuanye` varchar(200) DEFAULT NULL COMMENT '专业',
  `ketixingzhi` longtext COMMENT '课题性质',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `shenpijieguo` varchar(200) DEFAULT NULL COMMENT '审批结果',
  `jianyineirong` longtext COMMENT '建议内容',
  `zhidaoyijian` longtext COMMENT '指导意见',
  `shenheshijian` datetime DEFAULT NULL COMMENT '审核时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8 COMMENT='审核建议';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shenhejianyi`
--

LOCK TABLES `shenhejianyi` WRITE;
/*!40000 ALTER TABLE `shenhejianyi` DISABLE KEYS */;
INSERT INTO `shenhejianyi` VALUES (101,'2024-02-27 04:32:50','题目编号1','课题名称1','题目类型1','专业1','课题性质1','教师工号1','教师姓名1','学号1','学生姓名1','通过','建议内容1','指导意见1','2024-02-27 12:32:50'),(102,'2024-02-27 04:32:50','题目编号2','课题名称2','题目类型2','专业2','课题性质2','教师工号2','教师姓名2','学号2','学生姓名2','通过','建议内容2','指导意见2','2024-02-27 12:32:50'),(103,'2024-02-27 04:32:50','题目编号3','课题名称3','题目类型3','专业3','课题性质3','教师工号3','教师姓名3','学号3','学生姓名3','通过','建议内容3','指导意见3','2024-02-27 12:32:50'),(104,'2024-02-27 04:32:50','题目编号4','课题名称4','题目类型4','专业4','课题性质4','教师工号4','教师姓名4','学号4','学生姓名4','通过','建议内容4','指导意见4','2024-02-27 12:32:50'),(105,'2024-02-27 04:32:50','题目编号5','课题名称5','题目类型5','专业5','课题性质5','教师工号5','教师姓名5','学号5','学生姓名5','通过','建议内容5','指导意见5','2024-02-27 12:32:50'),(106,'2024-02-27 04:32:50','题目编号6','课题名称6','题目类型6','专业6','课题性质6','教师工号6','教师姓名6','学号6','学生姓名6','通过','建议内容6','指导意见6','2024-02-27 12:32:50');
/*!40000 ALTER TABLE `shenhejianyi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `picture` longtext NOT NULL COMMENT '图片',
  `type` varchar(200) DEFAULT NULL COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `timuleixing`
--

DROP TABLE IF EXISTS `timuleixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `timuleixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `timuleixing` varchar(200) NOT NULL COMMENT '题目类型',
  PRIMARY KEY (`id`),
  UNIQUE KEY `timuleixing` (`timuleixing`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8 COMMENT='题目类型';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `timuleixing`
--

LOCK TABLES `timuleixing` WRITE;
/*!40000 ALTER TABLE `timuleixing` DISABLE KEYS */;
INSERT INTO `timuleixing` VALUES (61,'2024-02-27 04:32:50','题目类型1'),(62,'2024-02-27 04:32:50','题目类型2'),(63,'2024-02-27 04:32:50','题目类型3'),(64,'2024-02-27 04:32:50','题目类型4'),(65,'2024-02-27 04:32:50','题目类型5'),(66,'2024-02-27 04:32:50','题目类型6');
/*!40000 ALTER TABLE `timuleixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `timuxinxi`
--

DROP TABLE IF EXISTS `timuxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `timuxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `timubianhao` varchar(200) DEFAULT NULL COMMENT '题目编号',
  `ketimingcheng` varchar(200) DEFAULT NULL COMMENT '课题名称',
  `timuleixing` varchar(200) DEFAULT NULL COMMENT '题目类型',
  `zhuanye` varchar(200) DEFAULT NULL COMMENT '专业',
  `timufengmian` longtext COMMENT '题目封面',
  `ketixingzhi` longtext COMMENT '课题性质',
  `timufanwei` longtext COMMENT '题目范围',
  `xuantishijian` varchar(200) DEFAULT NULL COMMENT '选题时间',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  PRIMARY KEY (`id`),
  UNIQUE KEY `timubianhao` (`timubianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8 COMMENT='题目信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `timuxinxi`
--

LOCK TABLES `timuxinxi` WRITE;
/*!40000 ALTER TABLE `timuxinxi` DISABLE KEYS */;
INSERT INTO `timuxinxi` VALUES (71,'2024-02-27 04:32:50','1111111111','课题名称1','题目类型1','专业1','file/timuxinxiTimufengmian1.jpg,file/timuxinxiTimufengmian2.jpg,file/timuxinxiTimufengmian3.jpg','课题性质1','题目范围1','选题时间1','教师工号1','教师姓名1','2024-02-27 12:32:50',1),(72,'2024-02-27 04:32:50','2222222222','课题名称2','题目类型2','专业2','file/timuxinxiTimufengmian2.jpg,file/timuxinxiTimufengmian3.jpg,file/timuxinxiTimufengmian4.jpg','课题性质2','题目范围2','选题时间2','教师工号2','教师姓名2','2024-02-27 12:32:50',2),(73,'2024-02-27 04:32:50','3333333333','课题名称3','题目类型3','专业3','file/timuxinxiTimufengmian3.jpg,file/timuxinxiTimufengmian4.jpg,file/timuxinxiTimufengmian5.jpg','课题性质3','题目范围3','选题时间3','教师工号3','教师姓名3','2024-02-27 12:32:50',3),(74,'2024-02-27 04:32:50','4444444444','课题名称4','题目类型4','专业4','file/timuxinxiTimufengmian4.jpg,file/timuxinxiTimufengmian5.jpg,file/timuxinxiTimufengmian6.jpg','课题性质4','题目范围4','选题时间4','教师工号4','教师姓名4','2024-02-27 12:32:50',4),(75,'2024-02-27 04:32:50','5555555555','课题名称5','题目类型5','专业5','file/timuxinxiTimufengmian5.jpg,file/timuxinxiTimufengmian6.jpg,file/timuxinxiTimufengmian7.jpg','课题性质5','题目范围5','选题时间5','教师工号5','教师姓名5','2024-02-27 12:32:50',5),(76,'2024-02-27 04:32:50','6666666666','课题名称6','题目类型6','专业6','file/timuxinxiTimufengmian6.jpg,file/timuxinxiTimufengmian7.jpg,file/timuxinxiTimufengmian8.jpg','课题性质6','题目范围6','选题时间6','教师工号6','教师姓名6','2024-02-27 12:32:50',6);
/*!40000 ALTER TABLE `timuxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,41,'学号1','xuesheng','学生','oqfkv3e9bnzkg74p8sqgccs911ddrww7','2024-02-27 04:42:14','2024-02-27 05:42:15'),(2,1,'admin','users','管理员','mc29wpdx35w5cfxzkik9231f7kihct1j','2024-02-27 04:42:59','2024-02-27 05:43:00');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-02-27 04:32:51','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xuantishenqing`
--

DROP TABLE IF EXISTS `xuantishenqing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xuantishenqing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `timubianhao` varchar(200) DEFAULT NULL COMMENT '题目编号',
  `ketimingcheng` varchar(200) DEFAULT NULL COMMENT '课题名称',
  `timuleixing` varchar(200) DEFAULT NULL COMMENT '题目类型',
  `zhuanye` varchar(200) DEFAULT NULL COMMENT '专业',
  `ketixingzhi` longtext COMMENT '课题性质',
  `xuantishijian` varchar(200) DEFAULT NULL COMMENT '选题时间',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `shenqingyuanyin` varchar(200) DEFAULT NULL COMMENT '申请原因',
  `shenqingshijian` datetime DEFAULT NULL COMMENT '申请时间',
  `shenhezhuangtai` varchar(200) DEFAULT NULL COMMENT '审核状态',
  `crossuserid` bigint(20) DEFAULT NULL COMMENT '跨表用户id',
  `crossrefid` bigint(20) DEFAULT NULL COMMENT '跨表主键id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8 COMMENT='选题申请';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xuantishenqing`
--

LOCK TABLES `xuantishenqing` WRITE;
/*!40000 ALTER TABLE `xuantishenqing` DISABLE KEYS */;
INSERT INTO `xuantishenqing` VALUES (81,'2024-02-27 04:32:50','题目编号1','课题名称1','题目类型1','专业1','课题性质1','选题时间1','教师工号1','教师姓名1','学号1','学生姓名1','申请原因1','2024-02-27 12:32:50','已审核',1,1),(82,'2024-02-27 04:32:50','题目编号2','课题名称2','题目类型2','专业2','课题性质2','选题时间2','教师工号2','教师姓名2','学号2','学生姓名2','申请原因2','2024-02-27 12:32:50','已审核',2,2),(83,'2024-02-27 04:32:50','题目编号3','课题名称3','题目类型3','专业3','课题性质3','选题时间3','教师工号3','教师姓名3','学号3','学生姓名3','申请原因3','2024-02-27 12:32:50','已审核',3,3),(84,'2024-02-27 04:32:50','题目编号4','课题名称4','题目类型4','专业4','课题性质4','选题时间4','教师工号4','教师姓名4','学号4','学生姓名4','申请原因4','2024-02-27 12:32:50','已审核',4,4),(85,'2024-02-27 04:32:50','题目编号5','课题名称5','题目类型5','专业5','课题性质5','选题时间5','教师工号5','教师姓名5','学号5','学生姓名5','申请原因5','2024-02-27 12:32:50','已审核',5,5),(86,'2024-02-27 04:32:50','题目编号6','课题名称6','题目类型6','专业6','课题性质6','选题时间6','教师工号6','教师姓名6','学号6','学生姓名6','申请原因6','2024-02-27 12:32:50','已审核',6,6);
/*!40000 ALTER TABLE `xuantishenqing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xuesheng`
--

DROP TABLE IF EXISTS `xuesheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xuesheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xuehao` varchar(200) NOT NULL COMMENT '学号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `xueshengxingming` varchar(200) NOT NULL COMMENT '学生姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `xueyuan` varchar(200) DEFAULT NULL COMMENT '学院',
  `banji` varchar(200) DEFAULT NULL COMMENT '班级',
  PRIMARY KEY (`id`),
  UNIQUE KEY `xuehao` (`xuehao`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COMMENT='学生';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xuesheng`
--

LOCK TABLES `xuesheng` WRITE;
/*!40000 ALTER TABLE `xuesheng` DISABLE KEYS */;
INSERT INTO `xuesheng` VALUES (41,'2024-02-27 04:32:50','学号1','123456','学生姓名1','file/xueshengTouxiang1.jpg','男','19819881111','学院1','班级1'),(42,'2024-02-27 04:32:50','学号2','123456','学生姓名2','file/xueshengTouxiang2.jpg','男','19819881112','学院2','班级2'),(43,'2024-02-27 04:32:50','学号3','123456','学生姓名3','file/xueshengTouxiang3.jpg','男','19819881113','学院3','班级3'),(44,'2024-02-27 04:32:50','学号4','123456','学生姓名4','file/xueshengTouxiang4.jpg','男','19819881114','学院4','班级4'),(45,'2024-02-27 04:32:50','学号5','123456','学生姓名5','file/xueshengTouxiang5.jpg','男','19819881115','学院5','班级5'),(46,'2024-02-27 04:32:50','学号6','123456','学生姓名6','file/xueshengTouxiang6.jpg','男','19819881116','学院6','班级6');
/*!40000 ALTER TABLE `xuesheng` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-03-06 22:36:47
