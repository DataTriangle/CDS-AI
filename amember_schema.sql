/*M!999999\- enable the sandbox mode */ 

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
DROP TABLE IF EXISTS `am_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_access` (
  `access_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` int(10) unsigned DEFAULT NULL,
  `invoice_payment_id` int(10) unsigned DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `product_id` int(11) NOT NULL,
  `transaction_id` varchar(64) DEFAULT NULL,
  `begin_date` date NOT NULL,
  `expire_date` date NOT NULL,
  `invoice_item_id` int(10) unsigned DEFAULT NULL,
  `qty` int(11) NOT NULL DEFAULT 1,
  `comment` varchar(255) DEFAULT NULL,
  `invoice_public_id` char(64) DEFAULT NULL,
  PRIMARY KEY (`access_id`),
  UNIQUE KEY `invoice_id_2` (`invoice_id`,`user_id`,`product_id`,`transaction_id`),
  KEY `user_id` (`user_id`),
  KEY `invoice_id` (`invoice_id`,`invoice_item_id`),
  KEY `invoice_public_id` (`invoice_public_id`),
  KEY `product_id` (`product_id`),
  KEY `transaction_product` (`transaction_id`,`product_id`),
  KEY `invoice_item_id__expire_date` (`invoice_item_id`,`expire_date`)
) ENGINE=MyISAM AUTO_INCREMENT=78178 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_access_cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_access_cache` (
  `user_id` int(10) unsigned NOT NULL,
  `fn` enum('product_id','product_category_id','user_group_id','special') NOT NULL,
  `id` int(11) NOT NULL,
  `days` int(11) NOT NULL DEFAULT 0,
  `begin_date` date DEFAULT NULL,
  `expire_date` date DEFAULT NULL,
  `status` enum('active','expired') NOT NULL,
  `payments_count` int(11) NOT NULL DEFAULT 0,
  `days_active` date DEFAULT NULL,
  PRIMARY KEY (`user_id`,`fn`,`id`),
  KEY `fn-id-status` (`fn`,`id`,`status`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_access_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_access_log` (
  `log_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `time` datetime NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `remote_addr` varchar(39) DEFAULT NULL,
  `referrer` varchar(255) DEFAULT NULL,
  `method` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `user_id` (`user_id`,`time`,`remote_addr`),
  KEY `time` (`time`)
) ENGINE=MyISAM AUTO_INCREMENT=3101180 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_address` (
  `address_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `type` varchar(32) NOT NULL,
  `hash` varchar(32) DEFAULT NULL,
  `name_f` varchar(255) DEFAULT NULL,
  `name_l` varchar(255) DEFAULT NULL,
  `street` varchar(255) DEFAULT NULL,
  `street2` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `zip` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `added` datetime NOT NULL,
  `updated` datetime NOT NULL,
  PRIMARY KEY (`address_id`),
  UNIQUE KEY `hash` (`user_id`,`hash`),
  KEY `address` (`user_id`,`type`),
  KEY `country` (`country`(3)),
  KEY `state` (`state`(191))
) ENGINE=InnoDB AUTO_INCREMENT=75339 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_admin` (
  `admin_id` int(11) NOT NULL AUTO_INCREMENT,
  `login` varchar(32) NOT NULL,
  `name_f` varchar(64) NOT NULL,
  `name_l` varchar(64) NOT NULL,
  `pass` varchar(128) NOT NULL,
  `last_login` datetime DEFAULT NULL,
  `last_ip` varchar(39) DEFAULT NULL,
  `last_session` varchar(32) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `super_user` smallint(6) NOT NULL DEFAULT 0,
  `perms` text DEFAULT NULL,
  `prefs` blob DEFAULT NULL,
  `reseller_id` int(11) DEFAULT NULL,
  `lang` varchar(16) DEFAULT NULL,
  `is_disabled` tinyint(4) NOT NULL DEFAULT 0,
  `pass_dattm` datetime DEFAULT NULL,
  `auth_key` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `login` (`login`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_admin_log` (
  `log_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `dattm` datetime DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `ip` varchar(39) DEFAULT NULL,
  `tablename` varchar(32) NOT NULL,
  `record_id` varchar(32) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `admin_login` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `al` (`tablename`,`record_id`)
) ENGINE=MyISAM AUTO_INCREMENT=52325 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_aff3_banner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_aff3_banner` (
  `banner_id` int(11) NOT NULL AUTO_INCREMENT,
  `banner_link_id` int(11) NOT NULL,
  `url` varchar(255) NOT NULL,
  `type` char(1) NOT NULL,
  PRIMARY KEY (`banner_id`),
  UNIQUE KEY `banner_type` (`banner_link_id`,`type`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_aff_banner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_aff_banner` (
  `banner_id` int(11) NOT NULL AUTO_INCREMENT,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `type` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `desc` text DEFAULT NULL,
  `html` text DEFAULT NULL,
  `upload_id` int(11) DEFAULT NULL,
  `upload_big_id` int(11) DEFAULT NULL,
  `url` varchar(255) NOT NULL,
  `mime` varchar(64) DEFAULT NULL,
  `width` int(11) DEFAULT NULL,
  `height` int(11) DEFAULT NULL,
  `is_disabled` smallint(6) NOT NULL DEFAULT 0,
  `user_group_id` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `is_blank` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`banner_id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_aff_click`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_aff_click` (
  `log_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `aff_id` int(10) unsigned DEFAULT NULL,
  `time` datetime NOT NULL,
  `banner_id` int(11) DEFAULT NULL,
  `remote_addr` varchar(15) DEFAULT NULL,
  `referer` varchar(255) DEFAULT NULL,
  `keyword_id` int(10) unsigned DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `aff_id` (`aff_id`,`time`,`remote_addr`),
  KEY `time` (`time`),
  KEY `keyword_id` (`keyword_id`),
  KEY `visitor_id` (`remote_addr`,`user_agent`(131))
) ENGINE=MyISAM AUTO_INCREMENT=3245 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_aff_commission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_aff_commission` (
  `commission_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `aff_id` int(10) unsigned NOT NULL,
  `date` date NOT NULL,
  `amount` decimal(12,2) DEFAULT NULL,
  `record_type` enum('commission','void') NOT NULL DEFAULT 'commission',
  `invoice_id` int(10) unsigned DEFAULT NULL,
  `invoice_item_id` int(10) unsigned DEFAULT NULL,
  `invoice_payment_id` int(10) unsigned DEFAULT NULL,
  `receipt_id` char(32) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `is_first` int(11) NOT NULL,
  `payout_detail_id` int(11) DEFAULT NULL,
  `tier` smallint(6) DEFAULT 0,
  `is_voided` tinyint(4) DEFAULT 0,
  `commission_id_void` int(10) unsigned DEFAULT NULL,
  `keyword_id` int(10) unsigned DEFAULT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `is_manual` tinyint(4) DEFAULT 0,
  PRIMARY KEY (`commission_id`),
  UNIQUE KEY `payment` (`invoice_id`,`invoice_payment_id`,`invoice_item_id`,`product_id`,`record_type`,`tier`),
  KEY `aff_id` (`aff_id`,`date`),
  KEY `ac` (`date`),
  KEY `keyword_id` (`keyword_id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_aff_commission_commission_rule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_aff_commission_commission_rule` (
  `commission_commission_rule_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `commission_id` int(10) unsigned NOT NULL,
  `rule_id` int(11) NOT NULL,
  PRIMARY KEY (`commission_commission_rule_id`),
  UNIQUE KEY `commission_rule` (`commission_id`,`rule_id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_aff_commission_rule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_aff_commission_rule` (
  `rule_id` int(11) NOT NULL AUTO_INCREMENT,
  `comment` text DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0,
  `type` enum('custom','multi','global','global-2','global-1') DEFAULT NULL,
  `tier` smallint(6) DEFAULT 0,
  `conditions` text DEFAULT NULL,
  `free_signup_c` decimal(12,2) DEFAULT NULL,
  `free_signup_t` varchar(16) DEFAULT NULL,
  `first_payment_c` decimal(12,2) DEFAULT NULL,
  `first_payment_t` varchar(16) DEFAULT NULL,
  `recurring_c` decimal(12,2) DEFAULT NULL,
  `recurring_t` varchar(16) DEFAULT NULL,
  `multi` decimal(12,2) DEFAULT NULL,
  `is_disabled` smallint(6) NOT NULL DEFAULT 0,
  PRIMARY KEY (`rule_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_aff_keyword`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_aff_keyword` (
  `keyword_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `aff_id` int(10) unsigned NOT NULL,
  `value` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`keyword_id`),
  UNIQUE KEY `keyword` (`aff_id`,`value`(187))
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_aff_lead`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_aff_lead` (
  `lead_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `aff_id` int(10) unsigned DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `time` datetime NOT NULL,
  `banner_id` int(11) DEFAULT NULL,
  `remote_addr` varchar(15) DEFAULT NULL,
  `referer` varchar(255) DEFAULT NULL,
  `first_visited` datetime DEFAULT NULL,
  `keyword_id` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`lead_id`),
  KEY `time` (`time`),
  KEY `keyword_id` (`keyword_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_aff_payout`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_aff_payout` (
  `payout_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `thresehold_date` date NOT NULL,
  `total` decimal(12,2) DEFAULT NULL,
  `type` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`payout_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_aff_payout_detail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_aff_payout_detail` (
  `payout_detail_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `aff_id` int(10) unsigned NOT NULL,
  `payout_id` int(10) unsigned NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `is_paid` tinyint(4) NOT NULL DEFAULT 0,
  `receipt_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`payout_detail_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_agreement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_agreement` (
  `agreement_revision_id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(64) NOT NULL,
  `title` varchar(128) NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `body` mediumtext DEFAULT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `dattm` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_current` tinyint(4) NOT NULL DEFAULT 0,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `meta_description` varchar(255) DEFAULT NULL,
  `meta_robots` set('noindex','nofollow','noarchive') DEFAULT NULL,
  PRIMARY KEY (`agreement_revision_id`),
  KEY `type` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_ban`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_ban` (
  `ban_id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(32) NOT NULL,
  `value` varchar(255) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ban_id`),
  KEY `type` (`type`)
) ENGINE=MyISAM AUTO_INCREMENT=233 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_billing_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_billing_plan` (
  `plan_id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `terms` varchar(255) NOT NULL,
  `first_price` decimal(12,2) NOT NULL,
  `first_period` varchar(32) NOT NULL,
  `rebill_times` int(11) NOT NULL DEFAULT 0,
  `second_price` decimal(12,2) DEFAULT NULL,
  `second_period` varchar(32) DEFAULT NULL,
  `disabled` tinyint(4) NOT NULL DEFAULT 0,
  `qty` int(11) NOT NULL DEFAULT 1,
  `variable_qty` tinyint(4) NOT NULL DEFAULT 0,
  `paysys_id` varchar(255) DEFAULT NULL,
  `currency` char(3) DEFAULT NULL,
  `sort_order` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`plan_id`),
  KEY `product` (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=1575 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_billing_plan_billing_plan_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_billing_plan_billing_plan_category` (
  `billing_plan_billing_plan_category_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `billing_plan_id` int(11) NOT NULL,
  `billing_plan_category_id` int(11) NOT NULL,
  PRIMARY KEY (`billing_plan_billing_plan_category_id`),
  UNIQUE KEY `billing_plan_category` (`billing_plan_id`,`billing_plan_billing_plan_category_id`),
  KEY `billing_plan_category_id` (`billing_plan_category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_billing_plan_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_billing_plan_category` (
  `billing_plan_category_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `sort_order` int(11) DEFAULT NULL,
  PRIMARY KEY (`billing_plan_category_id`),
  KEY `parent_id` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_button`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_button` (
  `button_id` int(11) NOT NULL AUTO_INCREMENT,
  `hash` varchar(64) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `coupon` varchar(255) DEFAULT NULL,
  `is_disabled` tinyint(4) DEFAULT 0,
  `paysys_id` varchar(255) DEFAULT NULL,
  `billing_plan_id` varchar(255) DEFAULT NULL,
  `saved_form_id` int(11) DEFAULT NULL,
  `use_coupons` tinyint(4) DEFAULT 0,
  PRIMARY KEY (`button_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_cc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_cc` (
  `cc_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `cc` varchar(25) DEFAULT NULL,
  `cc_number` varchar(255) DEFAULT NULL,
  `cc_expire` char(4) DEFAULT NULL,
  `cc_name_f` varchar(128) DEFAULT NULL,
  `cc_name_l` varchar(128) DEFAULT NULL,
  `cc_country` varchar(255) DEFAULT NULL,
  `cc_street` varchar(255) DEFAULT NULL,
  `cc_street2` varchar(255) DEFAULT NULL,
  `cc_city` varchar(255) DEFAULT NULL,
  `cc_state` varchar(255) DEFAULT NULL,
  `cc_zip` varchar(255) DEFAULT NULL,
  `cc_company` varchar(255) DEFAULT NULL,
  `cc_phone` varchar(255) DEFAULT NULL,
  `cc_housenumber` varchar(255) DEFAULT NULL,
  `cc_province` varchar(50) DEFAULT NULL,
  `cc_issuenum` varchar(25) DEFAULT NULL,
  `cc_startdate` varchar(12) DEFAULT NULL,
  `cc_type` varchar(255) DEFAULT NULL,
  `invoice_id` int(10) unsigned DEFAULT NULL,
  `paysys_id` varchar(128) NOT NULL,
  `token` text DEFAULT NULL,
  PRIMARY KEY (`cc_id`),
  KEY `invoice_id` (`invoice_id`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=32882 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_cc_rebill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_cc_rebill` (
  `cc_rebill_id` int(11) NOT NULL AUTO_INCREMENT,
  `tm_added` datetime NOT NULL,
  `paysys_id` varchar(64) DEFAULT NULL,
  `invoice_id` int(11) DEFAULT NULL,
  `rebill_date` date DEFAULT NULL,
  `status` smallint(6) DEFAULT NULL,
  `status_tm` datetime DEFAULT NULL,
  `status_msg` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`cc_rebill_id`),
  UNIQUE KEY `invoice_date` (`invoice_id`,`rebill_date`),
  KEY `by_date` (`rebill_date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_config` (
  `config_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` char(64) NOT NULL,
  `config` mediumblob DEFAULT NULL,
  PRIMARY KEY (`config_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM AUTO_INCREMENT=233 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_country`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_country` (
  `country_id` int(11) NOT NULL AUTO_INCREMENT,
  `country` char(2) NOT NULL,
  `alpha2` char(2) NOT NULL,
  `alpha3` char(3) NOT NULL,
  `numeric` smallint(6) NOT NULL,
  `title` varchar(64) DEFAULT NULL,
  `tag` int(11) DEFAULT NULL,
  `status` enum('added','changed') DEFAULT NULL,
  `phone_code` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`country_id`),
  UNIQUE KEY `country` (`country`)
) ENGINE=MyISAM AUTO_INCREMENT=252 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_coupon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_coupon` (
  `coupon_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `batch_id` int(10) unsigned NOT NULL,
  `code` varchar(32) NOT NULL,
  `used_count` int(11) NOT NULL DEFAULT 0,
  `user_id` int(10) unsigned DEFAULT NULL,
  `aff_id` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`coupon_id`),
  UNIQUE KEY `code` (`code`),
  KEY `batch_id` (`batch_id`)
) ENGINE=MyISAM AUTO_INCREMENT=407 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_coupon_batch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_coupon_batch` (
  `batch_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `comment` varchar(128) DEFAULT NULL,
  `discount_type` enum('percent','number') DEFAULT 'number',
  `discount` decimal(12,2) DEFAULT NULL,
  `begin_date` date DEFAULT NULL,
  `expire_date` date DEFAULT NULL,
  `is_disabled` tinyint(4) NOT NULL DEFAULT 0,
  `is_recurring` tinyint(4) NOT NULL DEFAULT 0,
  `product_ids` varchar(255) DEFAULT NULL,
  `use_count` int(11) DEFAULT NULL,
  `user_use_count` int(11) DEFAULT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `require_product` text DEFAULT NULL,
  `prevent_if_product` text DEFAULT NULL,
  `aff_id` int(10) unsigned DEFAULT NULL,
  `not_product_ids` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`batch_id`)
) ENGINE=MyISAM AUTO_INCREMENT=245 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_cron`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_cron` (
  `cron_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `tm_cron` int(10) unsigned NOT NULL,
  `tm_started` decimal(16,6) unsigned NOT NULL,
  `tm_finished` decimal(16,6) unsigned DEFAULT NULL,
  `event` varchar(32) NOT NULL,
  `callback` varchar(255) NOT NULL,
  `flags` int(10) unsigned NOT NULL DEFAULT 0,
  `error` text DEFAULT NULL,
  PRIMARY KEY (`cron_id`)
) ENGINE=InnoDB AUTO_INCREMENT=35091 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_currency_exchange`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_currency_exchange` (
  `rate_id` int(11) NOT NULL AUTO_INCREMENT,
  `currency` char(3) NOT NULL,
  `date` date NOT NULL,
  `rate` decimal(12,6) NOT NULL,
  `base` char(3) DEFAULT NULL,
  PRIMARY KEY (`rate_id`),
  UNIQUE KEY `currency_rate` (`currency`,`date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_custom_field_sort`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_custom_field_sort` (
  `custom_field_sort_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `custom_field_table` varchar(32) NOT NULL,
  `custom_field_name` varchar(64) NOT NULL,
  `sort_order` int(11) NOT NULL,
  PRIMARY KEY (`custom_field_sort_id`),
  UNIQUE KEY `res` (`custom_field_table`,`custom_field_name`),
  KEY `sort_order` (`sort_order`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_custom_fields_sort`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_custom_fields_sort` (
  `custom_fields_sort_id` int(11) NOT NULL AUTO_INCREMENT,
  `custom_field_table` varchar(32) NOT NULL,
  `custom_field_name` varchar(32) NOT NULL,
  `sort_order` int(11) NOT NULL,
  PRIMARY KEY (`custom_fields_sort_id`),
  UNIQUE KEY `res` (`custom_field_table`,`custom_field_name`),
  KEY `sort_order` (`sort_order`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_data` (
  `table` varchar(64) NOT NULL,
  `id` int(10) unsigned NOT NULL,
  `key` varchar(255) NOT NULL,
  `type` smallint(6) NOT NULL DEFAULT 0,
  `value` varchar(255) DEFAULT NULL,
  `blob` mediumblob DEFAULT NULL,
  `data_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`data_id`),
  UNIQUE KEY `table` (`table`(16),`id`,`key`(160)),
  KEY `key` (`table`(16),`key`(160))
) ENGINE=MyISAM AUTO_INCREMENT=362748 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_debug_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_debug_log` (
  `log_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT 0,
  `time` datetime NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `remote_addr` varchar(39) DEFAULT NULL,
  `referrer` varchar(255) DEFAULT NULL,
  `error` text DEFAULT NULL,
  `trace` text DEFAULT NULL,
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_echeck`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_echeck` (
  `echeck_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `echeck` varchar(25) DEFAULT NULL,
  `echeck_ban` varchar(255) DEFAULT NULL,
  `echeck_aba` varchar(255) DEFAULT NULL,
  `echeck_bank_name` varchar(255) DEFAULT NULL,
  `echeck_account_name` varchar(255) DEFAULT NULL,
  `echeck_name_f` varchar(64) DEFAULT NULL,
  `echeck_name_l` varchar(64) DEFAULT NULL,
  `echeck_country` varchar(255) DEFAULT NULL,
  `echeck_street` varchar(255) DEFAULT NULL,
  `echeck_street2` varchar(255) DEFAULT NULL,
  `echeck_city` varchar(255) DEFAULT NULL,
  `echeck_state` varchar(255) DEFAULT NULL,
  `echeck_zip` varchar(255) DEFAULT NULL,
  `echeck_company` varchar(255) DEFAULT NULL,
  `echeck_phone` varchar(255) DEFAULT NULL,
  `echeck_housenumber` varchar(255) DEFAULT NULL,
  `echeck_province` varchar(50) DEFAULT NULL,
  `echeck_issuenum` varchar(25) DEFAULT NULL,
  `echeck_startdate` varchar(12) DEFAULT NULL,
  `echeck_type` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`echeck_id`),
  UNIQUE KEY `user_id` (`user_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_email_sent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_email_sent` (
  `email_sent_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `subject` varchar(255) DEFAULT NULL,
  `format` varchar(16) DEFAULT NULL,
  `body` longtext DEFAULT NULL,
  `files` varchar(255) DEFAULT NULL,
  `newsletter_ids` varchar(255) DEFAULT NULL,
  `count_users` int(11) DEFAULT NULL,
  `sent_users` int(11) DEFAULT NULL,
  `last_email` varchar(255) DEFAULT NULL,
  `desc_users` varchar(255) DEFAULT NULL,
  `is_cancelled` varchar(255) DEFAULT NULL,
  `serialized_vars` longtext DEFAULT NULL,
  `tm_added` datetime NOT NULL,
  `tm_finished` datetime DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`email_sent_id`)
) ENGINE=MyISAM AUTO_INCREMENT=92 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_email_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_email_template` (
  `email_template_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  `lang` varchar(10) NOT NULL,
  `format` enum('text','html','multipart') NOT NULL DEFAULT 'text',
  `subject` varchar(255) NOT NULL,
  `txt` mediumtext NOT NULL,
  `plain_txt` mediumtext DEFAULT NULL,
  `attachments` mediumtext DEFAULT NULL,
  `day` int(11) DEFAULT NULL,
  `days` varchar(255) DEFAULT NULL,
  `conditions` text DEFAULT NULL,
  `not_conditions` text DEFAULT NULL,
  `not_conditions_expired` tinyint(4) DEFAULT NULL,
  `recipient_user` tinyint(4) NOT NULL DEFAULT 1,
  `recipient_admin` tinyint(4) NOT NULL DEFAULT 0,
  `recipient_emails` text DEFAULT NULL,
  `bcc` text DEFAULT NULL,
  `email_template_layout_id` int(11) DEFAULT NULL,
  `not_conditions_future` tinyint(4) DEFAULT NULL,
  `recipient_aff` tinyint(4) NOT NULL DEFAULT 0,
  `reply_to` int(10) unsigned DEFAULT NULL,
  `recipient_admins` varchar(255) DEFAULT NULL,
  `attach_pdf_invoice` tinyint(4) DEFAULT NULL,
  `recurring` tinyint(4) DEFAULT NULL,
  `paysys_ids` varchar(255) DEFAULT NULL,
  `newsletter_lists` text DEFAULT NULL,
  `cancelled` tinyint(4) DEFAULT NULL,
  `payment_type` enum('any','first','second') DEFAULT 'any',
  `recipient_subusers_parent` tinyint(4) NOT NULL DEFAULT 0,
  `template_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`email_template_id`)
) ENGINE=MyISAM AUTO_INCREMENT=72 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_email_template_layout`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_email_template_layout` (
  `email_template_layout_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  `layout` mediumtext NOT NULL,
  PRIMARY KEY (`email_template_layout_id`)
) ENGINE=MyISAM AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_error_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_error_log` (
  `log_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT 0,
  `time` datetime NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `remote_addr` varchar(39) DEFAULT NULL,
  `referrer` varchar(255) DEFAULT NULL,
  `error` text DEFAULT NULL,
  `trace` text DEFAULT NULL,
  `level` smallint(5) unsigned DEFAULT NULL,
  `channel` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`log_id`)
) ENGINE=MyISAM AUTO_INCREMENT=1049181 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_exchange_rate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_exchange_rate` (
  `rate_id` int(11) NOT NULL AUTO_INCREMENT,
  `from` char(3) NOT NULL,
  `to` char(3) NOT NULL,
  `date` date DEFAULT NULL,
  PRIMARY KEY (`rate_id`),
  KEY `date` (`date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_failed_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_failed_login` (
  `failed_login_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ip` char(39) NOT NULL,
  `login_type` int(11) NOT NULL,
  `failed_logins` int(11) NOT NULL,
  `last_failed` int(11) NOT NULL,
  PRIMARY KEY (`failed_login_id`),
  UNIQUE KEY `ip` (`ip`,`login_type`)
) ENGINE=MyISAM AUTO_INCREMENT=77081 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_file` (
  `file_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `desc` text DEFAULT NULL,
  `path` varchar(255) NOT NULL,
  `mime` varchar(64) DEFAULT NULL,
  `size` int(11) DEFAULT NULL,
  `display_type` varchar(255) DEFAULT NULL,
  `dattm` datetime DEFAULT NULL,
  `hide` smallint(6) DEFAULT 0,
  `download_limit` varchar(50) NOT NULL,
  `no_access_url` varchar(255) DEFAULT NULL,
  `filename` varchar(255) DEFAULT NULL,
  `add_stamp` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`file_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_file_download`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_file_download` (
  `download_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `file_id` int(11) NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `dattm` datetime NOT NULL,
  `remote_addr` varchar(39) DEFAULT NULL,
  PRIMARY KEY (`download_id`),
  KEY `download` (`file_id`,`user_id`,`dattm`)
) ENGINE=MyISAM AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_folder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_folder` (
  `folder_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `desc` text DEFAULT NULL,
  `path` varchar(255) NOT NULL,
  `url` varchar(255) NOT NULL,
  `method` varchar(64) DEFAULT NULL,
  `dattm` datetime DEFAULT NULL,
  `hide` smallint(6) DEFAULT 0,
  `no_access_url` varchar(255) DEFAULT NULL,
  `options` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`folder_id`),
  UNIQUE KEY `path` (`path`(191)),
  UNIQUE KEY `url` (`url`(191))
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_helpdesk_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_helpdesk_category` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `owner_id` int(11) DEFAULT NULL,
  `is_disabled` tinyint(4) NOT NULL DEFAULT 0,
  `sort_order` int(11) NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_helpdesk_faq`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_helpdesk_faq` (
  `faq_id` int(11) NOT NULL AUTO_INCREMENT,
  `category` varchar(255) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `sort_order` int(11) NOT NULL,
  PRIMARY KEY (`faq_id`),
  FULLTEXT KEY `search` (`title`,`content`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_helpdesk_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_helpdesk_message` (
  `message_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ticket_id` int(10) unsigned NOT NULL,
  `dattm` datetime NOT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `type` enum('message','comment') NOT NULL,
  `content` text NOT NULL,
  `attachments` varchar(255) NOT NULL,
  PRIMARY KEY (`message_id`),
  KEY `ticket_id` (`ticket_id`),
  KEY `ticket_id_type` (`ticket_id`,`type`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_helpdesk_snippet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_helpdesk_snippet` (
  `snippet_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  PRIMARY KEY (`snippet_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_helpdesk_ticket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_helpdesk_ticket` (
  `ticket_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ticket_mask` varchar(16) NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `owner_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `status` enum('new','awaiting_user_response','awaiting_admin_response','closed') NOT NULL,
  `subject` varchar(255) NOT NULL,
  `created` datetime NOT NULL,
  `updated` datetime NOT NULL,
  `lock_admin_id` int(11) DEFAULT NULL,
  `lock_admin` varchar(255) DEFAULT NULL,
  `lock_until` datetime DEFAULT NULL,
  PRIMARY KEY (`ticket_id`),
  UNIQUE KEY `ticket_mask` (`ticket_mask`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_integration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_integration` (
  `integration_id` int(11) NOT NULL AUTO_INCREMENT,
  `comment` varchar(255) NOT NULL,
  `plugin` text DEFAULT NULL,
  `vars` text DEFAULT NULL,
  PRIMARY KEY (`integration_id`)
) ENGINE=MyISAM AUTO_INCREMENT=1762 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_invoice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_invoice` (
  `invoice_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `paysys_id` varchar(64) DEFAULT NULL,
  `currency` char(3) NOT NULL,
  `first_subtotal` decimal(12,2) DEFAULT NULL,
  `first_discount` decimal(12,2) DEFAULT NULL,
  `first_tax` decimal(12,2) DEFAULT NULL,
  `first_shipping` decimal(12,2) DEFAULT NULL,
  `first_total` decimal(12,2) DEFAULT NULL,
  `first_period` varchar(32) NOT NULL,
  `rebill_times` int(11) DEFAULT NULL,
  `second_subtotal` decimal(12,2) DEFAULT NULL,
  `second_discount` decimal(12,2) DEFAULT NULL,
  `second_tax` decimal(12,2) DEFAULT NULL,
  `second_shipping` decimal(12,2) DEFAULT NULL,
  `second_total` decimal(12,2) DEFAULT NULL,
  `second_period` varchar(32) DEFAULT NULL,
  `tax_rate` varchar(255) DEFAULT NULL,
  `tax_type` varchar(255) DEFAULT NULL,
  `tax_title` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `coupon_id` int(11) DEFAULT NULL,
  `is_confirmed` tinyint(4) DEFAULT NULL,
  `is_cancelled` datetime DEFAULT NULL,
  `public_id` char(64) NOT NULL,
  `invoice_key` varchar(32) DEFAULT NULL,
  `tm_added` datetime NOT NULL,
  `tm_started` datetime DEFAULT NULL,
  `tm_cancelled` datetime DEFAULT NULL,
  `rebill_date` date DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `base_currency_multi` decimal(12,6) DEFAULT 1.000000,
  `aff_id` int(10) unsigned DEFAULT NULL,
  `coupon_code` varchar(255) DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `discount_first` decimal(12,2) DEFAULT NULL,
  `discount_second` decimal(12,2) DEFAULT NULL,
  `keyword_id` int(10) unsigned DEFAULT NULL,
  `terms` varchar(255) DEFAULT NULL,
  `saved_form_id` int(10) unsigned DEFAULT NULL,
  `remote_addr` varchar(39) DEFAULT NULL,
  PRIMARY KEY (`invoice_id`),
  UNIQUE KEY `public_id` (`public_id`),
  KEY `user_id` (`user_id`),
  KEY `rebill_date` (`rebill_date`),
  KEY `tm_cancelled` (`tm_cancelled`),
  KEY `user_id__status` (`user_id`,`status`),
  KEY `status` (`status`)
) ENGINE=MyISAM AUTO_INCREMENT=92232 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_invoice_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_invoice_item` (
  `invoice_item_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` int(10) unsigned NOT NULL,
  `item_id` int(11) DEFAULT NULL,
  `item_type` varchar(16) NOT NULL DEFAULT 'product',
  `item_title` varchar(255) NOT NULL,
  `item_description` text NOT NULL,
  `qty` int(11) NOT NULL DEFAULT 1,
  `first_price` decimal(12,2) NOT NULL,
  `first_discount` decimal(12,2) NOT NULL,
  `first_tax` decimal(12,2) NOT NULL,
  `first_total` decimal(12,2) NOT NULL,
  `first_shipping` decimal(12,2) NOT NULL,
  `first_period` varchar(32) NOT NULL,
  `rebill_times` int(11) DEFAULT NULL,
  `second_price` decimal(12,2) DEFAULT NULL,
  `second_discount` decimal(12,2) DEFAULT NULL,
  `second_tax` decimal(12,2) DEFAULT NULL,
  `second_total` decimal(12,2) DEFAULT NULL,
  `second_shipping` decimal(12,2) DEFAULT NULL,
  `second_period` varchar(32) DEFAULT NULL,
  `currency` char(3) DEFAULT NULL,
  `tax_group` varchar(255) DEFAULT '-1',
  `is_countable` tinyint(4) NOT NULL DEFAULT 0,
  `variable_qty` tinyint(4) NOT NULL DEFAULT 0,
  `is_tangible` tinyint(4) DEFAULT NULL,
  `billing_plan_id` int(11) DEFAULT NULL,
  `billing_plan_data` text DEFAULT NULL,
  `option1` varchar(255) DEFAULT NULL,
  `option2` varchar(255) DEFAULT NULL,
  `option3` varchar(255) DEFAULT NULL,
  `invoice_public_id` char(64) DEFAULT NULL,
  `options` blob DEFAULT NULL,
  `tax_rate` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`invoice_item_id`),
  KEY `invoice_id` (`invoice_id`),
  KEY `invoice_public_id` (`invoice_public_id`)
) ENGINE=MyISAM AUTO_INCREMENT=109830 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_invoice_item_option`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_invoice_item_option` (
  `invoice_item_option_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `invoice_item_id` int(10) unsigned NOT NULL,
  `invoice_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `item_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `value` varchar(1024) DEFAULT NULL,
  `first_price` decimal(12,2) DEFAULT NULL,
  `second_price` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`invoice_item_option_id`),
  KEY `invoice_id` (`invoice_id`),
  KEY `invoice_item_id` (`invoice_item_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_invoice_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_invoice_log` (
  `log_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `tm` datetime NOT NULL,
  `invoice_id` int(10) unsigned DEFAULT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `paysys_id` varchar(64) DEFAULT NULL,
  `type` varchar(32) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `details` mediumtext DEFAULT NULL,
  `remote_addr` varchar(39) DEFAULT NULL,
  `is_processed` tinyint(4) DEFAULT 0,
  PRIMARY KEY (`log_id`),
  KEY `invoice_id` (`invoice_id`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=189754 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_invoice_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_invoice_payment` (
  `invoice_payment_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `paysys_id` varchar(64) DEFAULT NULL,
  `receipt_id` varchar(64) NOT NULL,
  `transaction_id` varchar(64) NOT NULL,
  `dattm` datetime NOT NULL,
  `currency` char(3) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `discount` decimal(12,2) DEFAULT NULL,
  `tax` decimal(12,2) DEFAULT NULL,
  `shipping` decimal(12,2) DEFAULT NULL,
  `refund_dattm` datetime DEFAULT NULL,
  `base_currency_multi` decimal(12,6) DEFAULT 1.000000,
  `invoice_public_id` char(64) NOT NULL,
  `display_invoice_id` char(32) DEFAULT NULL,
  `refund_amount` decimal(12,2) DEFAULT NULL,
  `tax_rate` varchar(255) DEFAULT NULL,
  `tax_address_id` int(10) unsigned DEFAULT NULL,
  `is_first` tinyint(4) NOT NULL,
  PRIMARY KEY (`invoice_payment_id`),
  UNIQUE KEY `invoice_id` (`invoice_id`,`user_id`,`transaction_id`),
  KEY `user_id` (`user_id`),
  KEY `dattm` (`dattm`),
  KEY `invoice_public_id` (`invoice_public_id`),
  KEY `tax_address_id` (`tax_address_id`)
) ENGINE=MyISAM AUTO_INCREMENT=43184 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_invoice_refund`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_invoice_refund` (
  `invoice_refund_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `invoice_id` int(10) unsigned NOT NULL,
  `invoice_payment_id` int(10) unsigned DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `paysys_id` varchar(64) DEFAULT NULL,
  `receipt_id` varchar(64) NOT NULL,
  `transaction_id` varchar(64) NOT NULL,
  `dattm` datetime NOT NULL,
  `currency` char(3) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `refund_type` int(11) NOT NULL DEFAULT 0,
  `base_currency_multi` decimal(12,6) DEFAULT 1.000000,
  `invoice_public_id` char(64) NOT NULL,
  `display_invoice_id` char(32) DEFAULT NULL,
  `tax` decimal(12,2) DEFAULT NULL,
  `tax_rate` varchar(255) DEFAULT NULL,
  `tax_address_id` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`invoice_refund_id`),
  UNIQUE KEY `invoice_id` (`invoice_id`,`user_id`,`transaction_id`),
  KEY `user_id` (`user_id`),
  KEY `dattm` (`dattm`),
  KEY `invoice_payment_id` (`invoice_payment_id`),
  KEY `invoice_public_id` (`invoice_public_id`),
  KEY `tax_address_id` (`tax_address_id`)
) ENGINE=MyISAM AUTO_INCREMENT=860 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_l10n_page`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_l10n_page` (
  `l10n_page_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `desc` text DEFAULT NULL,
  `use_layout` int(11) DEFAULT 0,
  `html` mediumtext DEFAULT NULL,
  `tpl` varchar(255) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `meta_description` varchar(255) DEFAULT NULL,
  `page_id` int(11) NOT NULL,
  `lang` varchar(10) NOT NULL,
  PRIMARY KEY (`l10n_page_id`),
  UNIQUE KEY `page_id__lang` (`page_id`,`lang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_link`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_link` (
  `link_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `url` varchar(255) NOT NULL,
  `dattm` datetime DEFAULT NULL,
  `hide` smallint(6) DEFAULT 0,
  `desc` text DEFAULT NULL,
  `onmenu` smallint(6) DEFAULT 0,
  PRIMARY KEY (`link_id`)
) ENGINE=MyISAM AUTO_INCREMENT=785 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_mail_queue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_mail_queue` (
  `queue_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `from` varchar(255) NOT NULL,
  `recipients` varchar(255) NOT NULL,
  `count_recipients` smallint(6) NOT NULL,
  `subject` text DEFAULT NULL,
  `added` int(11) NOT NULL,
  `sent` int(11) DEFAULT NULL,
  `failures` int(11) DEFAULT 0,
  `priority` int(11) DEFAULT 0,
  `last_error` varchar(255) DEFAULT NULL,
  `headers` blob DEFAULT NULL,
  `body` longblob DEFAULT NULL,
  `message_type` varchar(64) NOT NULL,
  `is_postponed` int(11) DEFAULT NULL,
  `wait_for_email_confirm` varchar(255) DEFAULT NULL,
  `email_template_name` varchar(64) DEFAULT NULL,
  `serialized` longblob DEFAULT NULL,
  `email_template_id` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`queue_id`),
  KEY `sent` (`sent`,`priority`,`added`)
) ENGINE=MyISAM AUTO_INCREMENT=286159 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_newsletter_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_newsletter_list` (
  `list_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `plugin_id` varchar(64) DEFAULT NULL,
  `plugin_list_id` varchar(255) DEFAULT NULL,
  `title` varchar(90) NOT NULL,
  `desc` text DEFAULT NULL,
  `disabled` smallint(6) NOT NULL DEFAULT 0,
  `auto_subscribe` smallint(6) NOT NULL DEFAULT 0,
  `auto_unsubscribe` varchar(255) DEFAULT NULL,
  `hide` smallint(6) DEFAULT 0,
  `vars` text DEFAULT NULL,
  PRIMARY KEY (`list_id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_newsletter_user_subscription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_newsletter_user_subscription` (
  `subscription_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `list_id` int(11) NOT NULL,
  `is_active` smallint(6) NOT NULL DEFAULT 1,
  `type` enum('auto','user','unsubscribed') NOT NULL DEFAULT 'auto',
  PRIMARY KEY (`subscription_id`),
  UNIQUE KEY `user_list` (`user_id`,`list_id`),
  KEY `list` (`list_id`)
) ENGINE=MyISAM AUTO_INCREMENT=10266 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_notification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_notification` (
  `notification_id` int(11) NOT NULL AUTO_INCREMENT,
  `content` text DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `is_blank` tinyint(4) NOT NULL,
  `begin` date DEFAULT NULL,
  `expire` date DEFAULT NULL,
  `is_disabled` tinyint(4) NOT NULL,
  `limit` tinyint(4) DEFAULT NULL,
  `is_custom` tinyint(4) NOT NULL,
  `css_class` varchar(32) NOT NULL,
  `sort_order` int(11) DEFAULT NULL,
  `filter_products` text DEFAULT NULL,
  `countdown` tinyint(4) NOT NULL,
  `countdown_type` varchar(255) DEFAULT NULL,
  `countdown_start` datetime DEFAULT NULL,
  `countdown_format` varchar(255) DEFAULT NULL,
  `countdown_period` int(11) NOT NULL,
  `countdown_products` varchar(255) DEFAULT NULL,
  `zone` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`notification_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_notification_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_notification_access` (
  `notification_access_id` int(11) NOT NULL AUTO_INCREMENT,
  `notification_id` int(11) DEFAULT NULL,
  `fn` enum('product_id','product_category_id','free','user_id','user_group_id','free_without_login') DEFAULT NULL,
  `id` int(11) DEFAULT NULL,
  `start_days` int(11) DEFAULT NULL,
  `stop_days` int(11) DEFAULT NULL,
  `start_payments` int(11) DEFAULT NULL,
  `date_based` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`notification_access_id`)
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_notification_click`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_notification_click` (
  `notification_click_id` int(11) NOT NULL AUTO_INCREMENT,
  `notification_id` int(11) DEFAULT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `dattm` datetime DEFAULT NULL,
  PRIMARY KEY (`notification_click_id`)
) ENGINE=InnoDB AUTO_INCREMENT=168 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_otp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_otp` (
  `otp_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `sid` varchar(32) NOT NULL,
  `code` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `adapter` varchar(16) NOT NULL,
  `created` datetime NOT NULL,
  `expires` datetime NOT NULL,
  PRIMARY KEY (`otp_id`),
  UNIQUE KEY `sid` (`sid`),
  KEY `code` (`code`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_page`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_page` (
  `page_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `desc` text DEFAULT NULL,
  `path` varchar(255) DEFAULT NULL,
  `use_layout` int(11) DEFAULT 0,
  `html` mediumtext DEFAULT NULL,
  `dattm` datetime DEFAULT NULL,
  `hide` smallint(6) DEFAULT 0,
  `tpl` varchar(255) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `meta_description` varchar(255) DEFAULT NULL,
  `no_access_url` varchar(255) DEFAULT NULL,
  `meta_robots` set('noindex','nofollow','noarchive') DEFAULT NULL,
  `onmenu` smallint(6) DEFAULT 0,
  PRIMARY KEY (`page_id`),
  UNIQUE KEY `path` (`path`(191))
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_product` (
  `product_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `trial_group` varchar(32) DEFAULT NULL,
  `start_date` varchar(255) DEFAULT NULL,
  `currency` char(3) DEFAULT NULL,
  `tax_group` varchar(64) DEFAULT '-1',
  `sort_order` int(10) unsigned NOT NULL,
  `renewal_group` varchar(64) DEFAULT NULL,
  `start_date_fixed` date DEFAULT NULL,
  `require_other` text DEFAULT NULL,
  `prevent_if_other` text DEFAULT NULL,
  `paysys_id` varchar(255) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `default_billing_plan_id` int(11) DEFAULT NULL,
  `is_tangible` tinyint(4) NOT NULL DEFAULT 0,
  `is_disabled` tinyint(4) NOT NULL DEFAULT 0,
  `img` varchar(255) DEFAULT NULL,
  `img_path` varchar(255) DEFAULT NULL,
  `cart_description` mediumtext DEFAULT NULL,
  `subusers_product_id` int(10) unsigned DEFAULT NULL,
  `subusers_count` int(11) DEFAULT NULL,
  `path` varchar(255) DEFAULT NULL,
  `img_detail_path` varchar(255) DEFAULT NULL,
  `img_cart_path` varchar(255) DEFAULT NULL,
  `img_orig_path` varchar(255) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `meta_description` varchar(255) DEFAULT NULL,
  `tax_digital` tinyint(4) DEFAULT 0,
  `is_archived` tinyint(4) NOT NULL DEFAULT 0,
  `tags` varchar(255) DEFAULT NULL,
  `meta_robots` set('noindex','nofollow','noarchive') DEFAULT NULL,
  `tax_rate_group` varchar(64) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `cart_new` smallint(6) NOT NULL DEFAULT 0,
  `skip_period` smallint(6) NOT NULL DEFAULT 0,
  PRIMARY KEY (`product_id`),
  UNIQUE KEY `path` (`path`(191))
) ENGINE=MyISAM AUTO_INCREMENT=1555 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_product_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_product_category` (
  `product_category_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `code` varchar(64) DEFAULT NULL,
  `sort_order` int(11) DEFAULT NULL,
  PRIMARY KEY (`product_category_id`),
  KEY `parent_id` (`parent_id`)
) ENGINE=MyISAM AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_product_option`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_product_option` (
  `product_option_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` varchar(1024) DEFAULT NULL,
  `type` varchar(32) NOT NULL,
  `size` int(11) DEFAULT NULL,
  `default` varchar(255) DEFAULT NULL,
  `options` text DEFAULT NULL,
  `is_required` tinyint(4) DEFAULT 0,
  `sort_order` int(11) NOT NULL DEFAULT 999,
  `desc` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`product_option_id`),
  UNIQUE KEY `product_name` (`product_id`,`name`(187))
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_product_product_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_product_product_category` (
  `product_product_category_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(11) NOT NULL,
  `product_category_id` int(11) NOT NULL,
  PRIMARY KEY (`product_product_category_id`),
  UNIQUE KEY `product_category` (`product_id`,`product_category_id`),
  KEY `product_category_id` (`product_category_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3000 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_product_upgrade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_product_upgrade` (
  `product_upgrade_id` int(11) NOT NULL AUTO_INCREMENT,
  `from_billing_plan_id` int(11) DEFAULT NULL,
  `to_billing_plan_id` int(11) DEFAULT NULL,
  `surcharge` decimal(12,2) DEFAULT 0.00,
  `type` varchar(32) DEFAULT 'default',
  `comment` varchar(255) DEFAULT 'default',
  `hide_if_to` tinyint(4) NOT NULL DEFAULT 0,
  `terms` varchar(255) NOT NULL,
  `is_disabled` tinyint(4) NOT NULL DEFAULT 0,
  `sort_order` int(10) unsigned NOT NULL,
  `only_recurring` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`product_upgrade_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_rate_limit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_rate_limit` (
  `rate_limit_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `hash` char(40) NOT NULL,
  `tm` double DEFAULT NULL,
  `expires` int(11) NOT NULL,
  PRIMARY KEY (`rate_limit_id`),
  KEY `api_name_key` (`hash`)
) ENGINE=InnoDB AUTO_INCREMENT=33546 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_rebill_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_rebill_log` (
  `rebill_log_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `added_tm` datetime NOT NULL,
  `payment_date` date NOT NULL,
  `payment_id` int(10) unsigned NOT NULL,
  `rebill_payment_id` int(10) unsigned NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `status` smallint(6) DEFAULT NULL,
  `status_tm` datetime DEFAULT NULL,
  `status_msg` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`rebill_log_id`),
  KEY `payment_id` (`payment_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_resource_access`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_resource_access` (
  `resource_access_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `resource_id` int(10) unsigned DEFAULT NULL,
  `resource_type` varchar(64) NOT NULL,
  `fn` enum('product_id','product_category_id','free','free_without_login','user_group_id','special','billing_plan_id') NOT NULL,
  `id` int(11) NOT NULL,
  `start_days` int(11) DEFAULT NULL,
  `stop_days` int(11) DEFAULT NULL,
  `start_payments` int(11) NOT NULL DEFAULT 0,
  `date_based` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`resource_access_id`),
  KEY `res` (`resource_type`,`resource_id`)
) ENGINE=MyISAM AUTO_INCREMENT=10649 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_resource_access_sort`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_resource_access_sort` (
  `resource_access_sort_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `resource_id` int(10) unsigned DEFAULT NULL,
  `resource_type` varchar(64) NOT NULL,
  `sort_order` int(11) NOT NULL,
  PRIMARY KEY (`resource_access_sort_id`),
  UNIQUE KEY `res` (`resource_type`,`resource_id`),
  KEY `sort_order` (`sort_order`)
) ENGINE=MyISAM AUTO_INCREMENT=2607 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_resource_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_resource_category` (
  `resource_category_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `sort_order` int(11) DEFAULT NULL,
  PRIMARY KEY (`resource_category_id`),
  KEY `parent_id` (`parent_id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_resource_resource_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_resource_resource_category` (
  `resource_resource_category_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `resource_id` int(11) NOT NULL,
  `resource_type` varchar(64) NOT NULL,
  `resource_category_id` int(11) NOT NULL,
  PRIMARY KEY (`resource_resource_category_id`),
  UNIQUE KEY `resource_category` (`resource_id`,`resource_type`,`resource_category_id`),
  KEY `resource_category_id` (`resource_category_id`)
) ENGINE=MyISAM AUTO_INCREMENT=217 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_saved_form`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_saved_form` (
  `saved_form_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `code` varchar(64) DEFAULT NULL,
  `fields` mediumtext DEFAULT NULL,
  `tpl` varchar(255) DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL,
  `default_for` varchar(255) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `meta_description` varchar(255) DEFAULT NULL,
  `hide` smallint(6) DEFAULT 0,
  `sort_order` int(11) DEFAULT NULL,
  `meta_robots` set('noindex','nofollow','noarchive') DEFAULT NULL,
  `is_disabled` smallint(6) DEFAULT 0,
  PRIMARY KEY (`saved_form_id`)
) ENGINE=MyISAM AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_saved_pass`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_saved_pass` (
  `saved_pass_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `format` varchar(32) NOT NULL,
  `pass` varchar(255) NOT NULL,
  `salt` varchar(255) DEFAULT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`saved_pass_id`),
  UNIQUE KEY `user` (`user_id`,`format`)
) ENGINE=MyISAM AUTO_INCREMENT=231919 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_saved_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_saved_report` (
  `saved_report_id` int(11) NOT NULL AUTO_INCREMENT,
  `report_id` varchar(64) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `request` blob DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`saved_report_id`)
) ENGINE=MyISAM AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_saved_search`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_saved_search` (
  `saved_search_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  `class` varchar(64) NOT NULL,
  `search` text DEFAULT NULL,
  `updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `admin_id` int(11) DEFAULT NULL,
  `sort_order` int(11) DEFAULT NULL,
  PRIMARY KEY (`saved_search_id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_session` (
  `id` char(32) NOT NULL,
  `modified` int(11) DEFAULT NULL,
  `lifetime` int(11) DEFAULT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `data` mediumtext DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_sms_queue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_sms_queue` (
  `queue_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `to` varchar(255) NOT NULL,
  `added` datetime NOT NULL,
  `after` datetime DEFAULT NULL,
  `status_date` datetime DEFAULT NULL,
  `body` text DEFAULT NULL,
  `attempt` int(11) DEFAULT 0,
  `priority` int(11) NOT NULL DEFAULT 0,
  `error` text DEFAULT NULL,
  `status` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`queue_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_state`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_state` (
  `state_id` int(11) NOT NULL AUTO_INCREMENT,
  `state` char(12) NOT NULL,
  `country` char(2) NOT NULL,
  `title` varchar(64) DEFAULT NULL,
  `status` enum('added','changed') DEFAULT NULL,
  `tag` int(11) DEFAULT 0,
  PRIMARY KEY (`state_id`),
  UNIQUE KEY `state` (`state`),
  KEY `country` (`country`)
) ENGINE=MyISAM AUTO_INCREMENT=4123 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_store` (
  `store_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `value` varchar(255) DEFAULT NULL,
  `blob_value` mediumblob DEFAULT NULL,
  `expires` datetime DEFAULT NULL,
  PRIMARY KEY (`store_id`),
  UNIQUE KEY `name` (`name`(191))
) ENGINE=MyISAM AUTO_INCREMENT=141244 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_store_rebuild`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_store_rebuild` (
  `store_rebuild_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `rebuild_name` char(32) NOT NULL,
  `session_id` char(32) NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `expires` datetime DEFAULT NULL,
  PRIMARY KEY (`store_rebuild_id`),
  UNIQUE KEY `full_name` (`rebuild_name`,`session_id`,`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5230782 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_subusers_invite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_subusers_invite` (
  `subusers_invite_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `dattm` datetime NOT NULL,
  `dattm_join` datetime DEFAULT NULL,
  `parent_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `product_ids` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`subusers_invite_id`),
  UNIQUE KEY `parent_user` (`parent_id`,`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_subusers_product_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_subusers_product_product` (
  `subusers_product_product_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) unsigned NOT NULL,
  `subusers_product_id` int(11) NOT NULL,
  `subusers_count` int(11) DEFAULT NULL,
  PRIMARY KEY (`subusers_product_product_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_subusers_subscription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_subusers_subscription` (
  `subusers_subscription_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `status` tinyint(4) DEFAULT 0,
  PRIMARY KEY (`subusers_subscription_id`),
  UNIQUE KEY `user_list` (`product_id`,`user_id`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=354 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_task`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_task` (
  `task_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `added` int(10) unsigned NOT NULL,
  `after` int(10) unsigned DEFAULT NULL,
  `skip_after` int(10) unsigned DEFAULT NULL,
  `status` int(11) NOT NULL DEFAULT 0,
  `tm_started` decimal(16,6) unsigned NOT NULL,
  `tm_finished` decimal(16,6) unsigned DEFAULT NULL,
  `callback` varchar(1024) NOT NULL,
  `params` text DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `priority` int(11) DEFAULT 5,
  `error` text DEFAULT NULL,
  PRIMARY KEY (`task_id`),
  KEY `st` (`status`,`priority`,`task_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_translation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_translation` (
  `language` varchar(10) NOT NULL,
  `translations` mediumtext NOT NULL,
  PRIMARY KEY (`language`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_upload`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_upload` (
  `upload_id` int(11) NOT NULL AUTO_INCREMENT,
  `path` varchar(255) DEFAULT NULL,
  `desc` varchar(255) DEFAULT NULL,
  `prefix` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `mime` varchar(255) DEFAULT NULL,
  `size` int(11) DEFAULT NULL,
  `delete` int(11) DEFAULT NULL,
  `uploaded` int(11) DEFAULT NULL,
  `storage_id` varchar(32) DEFAULT 'null',
  `admin_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `session_id` char(32) DEFAULT NULL,
  PRIMARY KEY (`upload_id`),
  KEY `prefix` (`prefix`(191))
) ENGINE=MyISAM AUTO_INCREMENT=161 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_user` (
  `user_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `login` varchar(64) NOT NULL,
  `pass` varchar(64) DEFAULT NULL,
  `email` varchar(64) DEFAULT NULL,
  `name_f` varchar(64) NOT NULL,
  `name_l` varchar(64) NOT NULL,
  `street` varchar(255) DEFAULT NULL,
  `street2` varchar(255) DEFAULT NULL,
  `city` varchar(64) DEFAULT NULL,
  `state` varchar(64) DEFAULT NULL,
  `zip` varchar(64) DEFAULT NULL,
  `country` char(2) DEFAULT NULL,
  `phone` varchar(64) DEFAULT NULL,
  `added` datetime DEFAULT NULL,
  `remote_addr` varchar(39) DEFAULT NULL,
  `status` smallint(6) NOT NULL DEFAULT 0,
  `unsubscribed` tinyint(4) NOT NULL DEFAULT 0,
  `lang` varchar(16) DEFAULT NULL,
  `i_agree` tinyint(4) DEFAULT 0,
  `is_approved` tinyint(4) DEFAULT 1,
  `is_locked` tinyint(4) DEFAULT 0,
  `reseller_id` int(11) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `tax_id` varchar(64) DEFAULT NULL,
  `aff_id` int(10) unsigned DEFAULT NULL,
  `is_affiliate` tinyint(4) DEFAULT NULL,
  `aff_payout_type` varchar(32) DEFAULT NULL,
  `subusers_parent_id` int(10) unsigned NOT NULL,
  `last_login` datetime DEFAULT NULL,
  `last_ip` varchar(39) DEFAULT NULL,
  `last_session` varchar(32) DEFAULT NULL,
  `aff_added` datetime DEFAULT NULL,
  `aff_custom_redirect` tinyint(4) NOT NULL DEFAULT 0,
  `plain_password` varchar(255) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `last_user_agent` varchar(255) DEFAULT NULL,
  `disable_lock_until` datetime DEFAULT NULL,
  `remember_key` varchar(40) DEFAULT NULL,
  `pass_dattm` datetime DEFAULT NULL,
  `saved_form_id` int(10) unsigned DEFAULT NULL,
  `email_confirmed` tinyint(4) NOT NULL DEFAULT 0,
  `email_confirmation_date` datetime DEFAULT NULL,
  `auth_key` varchar(40) DEFAULT NULL,
  `phone_confirmed` tinyint(4) NOT NULL DEFAULT 0,
  `phone_confirmation_date` datetime DEFAULT NULL,
  `mobile_area_code` varchar(64) DEFAULT NULL,
  `mobile_number` varchar(64) DEFAULT NULL,
  `mobile_confirmed` tinyint(4) NOT NULL DEFAULT 0,
  `mobile_confirmation_date` datetime DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `login` (`login`),
  KEY `subusers` (`subusers_parent_id`),
  KEY `aff_id` (`aff_id`),
  KEY `email` (`email`),
  KEY `remote_addr` (`remote_addr`),
  KEY `country` (`country`),
  KEY `state` (`state`),
  KEY `added` (`added`)
) ENGINE=MyISAM AUTO_INCREMENT=62962 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_user_consent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_user_consent` (
  `consent_id` int(11) NOT NULL AUTO_INCREMENT,
  `revision_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `type` varchar(64) NOT NULL,
  `dattm` datetime DEFAULT NULL,
  `remote_addr` varchar(39) NOT NULL,
  `source` varchar(255) DEFAULT NULL,
  `cancel_dattm` datetime DEFAULT NULL,
  `cancel_remote_addr` varchar(39) DEFAULT NULL,
  `cancel_source` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`consent_id`),
  KEY `agreement_revision_id` (`revision_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=523 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_user_delete_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_user_delete_request` (
  `request_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `added` datetime DEFAULT NULL,
  `processed` datetime DEFAULT NULL,
  `admin_id` int(10) unsigned DEFAULT NULL,
  `remote_addr` varchar(39) DEFAULT NULL,
  `errors` text DEFAULT NULL,
  `completed` int(11) NOT NULL,
  PRIMARY KEY (`request_id`),
  UNIQUE KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_user_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_user_group` (
  `user_group_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `parent_id` int(11) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_group_id`),
  KEY `parent_id` (`parent_id`)
) ENGINE=MyISAM AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_user_note`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_user_note` (
  `note_id` int(11) NOT NULL AUTO_INCREMENT,
  `admin_id` int(11) DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `content` text DEFAULT NULL,
  `dattm` datetime DEFAULT NULL,
  `attachments` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`note_id`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_user_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_user_status` (
  `user_status_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `product_id` int(11) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_status_id`),
  UNIQUE KEY `user_id` (`user_id`,`product_id`),
  KEY `product_id` (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=379425 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_user_user_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_user_user_group` (
  `user_user_group_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` int(11) NOT NULL,
  PRIMARY KEY (`user_user_group_id`),
  UNIQUE KEY `user_group` (`user_id`,`user_group_id`),
  KEY `user_group_id` (`user_group_id`)
) ENGINE=MyISAM AUTO_INCREMENT=1146 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_video`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_video` (
  `video_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `desc` text DEFAULT NULL,
  `path` varchar(255) NOT NULL,
  `mime` varchar(64) DEFAULT NULL,
  `size` int(11) DEFAULT NULL,
  `dattm` datetime DEFAULT NULL,
  `hide` smallint(6) DEFAULT 0,
  `config` blob DEFAULT NULL,
  `tpl` varchar(255) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `meta_description` varchar(255) DEFAULT NULL,
  `no_access_url` varchar(255) DEFAULT NULL,
  `poster_id` varchar(255) DEFAULT NULL,
  `meta_robots` set('noindex','nofollow','noarchive') DEFAULT NULL,
  `cc_id` int(11) DEFAULT NULL,
  `filename` varchar(255) DEFAULT NULL,
  `cc_vtt_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`video_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `am_widget`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `am_widget` (
  `widget_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `target` text DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `not_conditions` varchar(255) DEFAULT NULL,
  `not_conditions_expired` tinyint(4) DEFAULT NULL,
  `not_conditions_future` tinyint(4) DEFAULT NULL,
  `order` int(11) DEFAULT NULL,
  PRIMARY KEY (`widget_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

