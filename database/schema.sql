-- =============================================
-- MateMatch - Database Initialization Script
-- =============================================
-- Run this script to set up the database:
--   mysql -u root -p < database/schema.sql
-- Or:
--   source database/schema.sql;

CREATE DATABASE IF NOT EXISTS mate_match
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_general_ci;

USE mate_match;

-- ---------- User Table ----------
CREATE TABLE IF NOT EXISTS `user` (
    `id`          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
    `username`    VARCHAR(256)          DEFAULT NULL COMMENT '用户昵称',
    `userAccount` VARCHAR(256) NOT NULL           COMMENT '登录账号',
    `avatarUrl`   VARCHAR(1024)         DEFAULT NULL COMMENT '头像URL',
    `gender`      TINYINT               DEFAULT NULL COMMENT '性别 0-女 1-男',
    `userPassword` VARCHAR(512) NOT NULL          COMMENT '密码(BCrypt哈希)',
    `phone`       VARCHAR(128)          DEFAULT NULL COMMENT '手机号',
    `email`       VARCHAR(512)          DEFAULT NULL COMMENT '邮箱',
    `tags`        VARCHAR(1024)         DEFAULT NULL COMMENT '用户标签(JSON数组)',
    `userStatus`  INT                   DEFAULT 0   COMMENT '用户状态 0-正常',
    `createTime`  DATETIME              DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updateTime`  DATETIME              DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `isDelete`    TINYINT               DEFAULT 0   COMMENT '逻辑删除 0-未删除 1-已删除',
    `userRole`    INT                   DEFAULT 0   COMMENT '用户角色 0-普通用户 1-管理员',
    `planetCode`  VARCHAR(512)          DEFAULT NULL COMMENT '星球编号',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_userAccount` (`userAccount`),
    UNIQUE KEY `uk_planetCode` (`planetCode`),
    KEY `idx_tags` (`tags`(255))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ---------- Team Table ----------
CREATE TABLE IF NOT EXISTS `team` (
    `id`          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '主键',
    `name`        VARCHAR(256) NOT NULL           COMMENT '队伍名称',
    `description` VARCHAR(1024)         DEFAULT NULL COMMENT '队伍描述',
    `maxNum`      INT                   DEFAULT 1   COMMENT '最大人数',
    `expireTime`  DATETIME              DEFAULT NULL COMMENT '过期时间(NULL表示永不过期)',
    `userId`      BIGINT       NOT NULL           COMMENT '队长ID',
    `status`      INT                   DEFAULT 0   COMMENT '队伍状态 0-公开 1-私有 2-加密',
    `password`    VARCHAR(512)          DEFAULT NULL COMMENT '入队密码(加密队伍)',
    `createTime`  DATETIME              DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updateTime`  DATETIME              DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `isDelete`    TINYINT               DEFAULT 0   COMMENT '逻辑删除 0-未删除 1-已删除',
    PRIMARY KEY (`id`),
    KEY `idx_userId` (`userId`),
    KEY `idx_status` (`status`),
    KEY `idx_expireTime` (`expireTime`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='队伍表';

-- ---------- User-Team Relationship Table ----------
CREATE TABLE IF NOT EXISTS `user_team` (
    `id`         BIGINT   NOT NULL AUTO_INCREMENT COMMENT '主键',
    `userId`     BIGINT   NOT NULL                COMMENT '用户ID',
    `teamId`     BIGINT   NOT NULL                COMMENT '队伍ID',
    `joinTime`   DATETIME          DEFAULT NULL   COMMENT '加入时间',
    `createTime` DATETIME          DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updateTime` DATETIME          DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `isDelete`   TINYINT           DEFAULT 0      COMMENT '逻辑删除 0-未删除 1-已删除',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_team` (`userId`, `teamId`),
    KEY `idx_teamId` (`teamId`),
    KEY `idx_userId` (`userId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户-队伍关系表';
