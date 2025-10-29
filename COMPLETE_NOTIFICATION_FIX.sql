-- ============================================
-- COMPLETE NOTIFICATION SYSTEM FIX
-- Fix karta hai: notification_settings + email_notifications
-- Run this on cPanel to fix all notification errors
-- ============================================

USE cybaemtechnet_LMS_Project;

-- ============================================
-- FIX 1: notification_settings TABLE
-- ============================================

-- Drop old table (agar existing data hai toh delete ho jayega)
DROP TABLE IF EXISTS `notification_settings`;

-- Create new table with CORRECT structure
CREATE TABLE `notification_settings` (
    `id` CHAR(36) NOT NULL,
    `user_id` CHAR(36) DEFAULT NULL,
    `notify_45_days` TINYINT(1) DEFAULT 1,
    `notify_30_days` TINYINT(1) DEFAULT 1,
    `notify_15_days` TINYINT(1) DEFAULT 1,
    `notify_7_days` TINYINT(1) DEFAULT 1,
    `notify_5_days` TINYINT(1) DEFAULT 1,
    `notify_1_day` TINYINT(1) DEFAULT 1,
    `notify_0_days` TINYINT(1) DEFAULT 1,
    `email_notifications_enabled` TINYINT(1) DEFAULT 1,
    `notification_time` TIME DEFAULT '09:00:00',
    `timezone` VARCHAR(50) DEFAULT 'UTC',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    UNIQUE KEY `user_id` (`user_id`),
    KEY `idx_notification_settings_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SELECT '✅ notification_settings table created!' as Status;

-- ============================================
-- FIX 2: email_notifications TABLE
-- ============================================

-- Drop old table (agar existing email logs hai toh delete ho jayegi)
DROP TABLE IF EXISTS `email_notifications`;

-- Create new table with CORRECT structure
CREATE TABLE `email_notifications` (
    `id` CHAR(36) NOT NULL,
    `user_id` CHAR(36) DEFAULT NULL,
    `license_id` CHAR(36) DEFAULT NULL,
    `notification_type` ENUM('30_days', '15_days', '5_days', '1_day', '0_days', 'expired') NOT NULL,
    `email_sent_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `email_status` ENUM('sent', 'failed', 'pending') NOT NULL DEFAULT 'sent',
    `email_subject` VARCHAR(500) NOT NULL,
    `email_body` TEXT NOT NULL,
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_email_notifications_user_id` (`user_id`),
    KEY `idx_email_notifications_license_id` (`license_id`),
    KEY `idx_email_notifications_type` (`notification_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SELECT '✅ email_notifications table created!' as Status;

-- ============================================
-- VERIFY TABLES
-- ============================================

-- Show notification_settings structure
SELECT '📋 notification_settings structure:' as Info;
DESCRIBE notification_settings;

-- Show email_notifications structure
SELECT '📋 email_notifications structure:' as Info;
DESCRIBE email_notifications;

-- Count records
SELECT 'notification_settings' as `table`, COUNT(*) as records FROM notification_settings
UNION ALL
SELECT 'email_notifications', COUNT(*) FROM email_notifications;

-- ============================================
-- SUCCESS MESSAGE
-- ============================================
SELECT '✅ NOTIFICATION SYSTEM FIXED!' as Status,
       'Settings page should work now' as Message,
       NOW() as completed_at;

-- ============================================
-- NEXT STEPS:
-- ============================================
-- 1. Go to website: https://cybaemtech.net/License/
-- 2. Login as admin
-- 3. Open Settings/Notification Settings page
-- 4. Page should load without errors ✅
-- 5. All checkboxes should be visible and working ✅
-- 6. Save settings should work ✅
-- ============================================
