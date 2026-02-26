-- ============================================
-- بيانات الاختبار الجاهزة - Test Data
-- نظام LIMS - MainLims
-- ============================================

-- ============================================
-- 1. إنشاء Schema (خطة اشتراك)
-- ============================================

INSERT INTO `schemas` (`name`, `price`, `currency`, `status`, `created_at`, `updated_at`) VALUES
('خطة أساسية', 1000.00, 'SAR', 'active', NOW(), NOW()),
('خطة متقدمة', 2000.00, 'SAR', 'active', NOW(), NOW()),
('خطة احترافية', 3000.00, 'SAR', 'active', NOW(), NOW());

-- ============================================
-- 2. ملاحظة: Tenant سيتم إنشاؤه من خلال النظام
-- لأن إنشاء Tenant يتطلب إنشاء قاعدة بيانات منفصلة
-- ============================================

-- ============================================
-- 3. بيانات الاختبار للمستأجر (بعد إنشاء Tenant)
-- يجب تنفيذ هذه في قاعدة بيانات المستأجر (lims_{tenant_id})
-- ============================================

-- ============================================
-- 3.1. إنشاء Units (وحدات القياس)
-- ============================================

INSERT INTO `units` (`name`, `created_at`, `updated_at`) VALUES
('%', NOW(), NOW()),
('CFU/ml', NOW(), NOW()),
('mg/L', NOW(), NOW()),
('ppm', NOW(), NOW()),
('mg/kg', NOW(), NOW()),
('g/L', NOW(), NOW());

-- ============================================
-- 3.2. إنشاء Result Types (أنواع النتائج)
-- ============================================

INSERT INTO `result_types` (`name`, `created_at`, `updated_at`) VALUES
('Numeric', NOW(), NOW()),
('Text', NOW(), NOW()),
('Boolean', NOW(), NOW()),
('Date', NOW(), NOW());

-- ============================================
-- 3.3. إنشاء Toxic Degrees (درجات السمية)
-- ============================================

INSERT INTO `toxic_degrees` (`name`, `created_at`, `updated_at`) VALUES
('منخفض', NOW(), NOW()),
('متوسط', NOW(), NOW()),
('عالي', NOW(), NOW()),
('حرج', NOW(), NOW());

-- ============================================
-- 3.4. إنشاء Frequencies (التكرارات)
-- ============================================

INSERT INTO `frequencies` (`name`, `created_at`, `updated_at`) VALUES
('يومي', NOW(), NOW()),
('أسبوعي', NOW(), NOW()),
('شهري', NOW(), NOW()),
('ربع سنوي', NOW(), NOW()),
('سنوي', NOW(), NOW());

-- ============================================
-- 3.5. إنشاء Roles (الأدوار)
-- ============================================

INSERT INTO `roles` (`name`, `created_at`, `updated_at`) VALUES
('user', NOW(), NOW()),
('admin', NOW(), NOW()),
('manager', NOW(), NOW()),
('technician', NOW(), NOW());

-- ============================================
-- 3.6. إنشاء Plants (النباتات/المنشآت)
-- ============================================

-- Plant رئيسي
INSERT INTO `plants` (`name`, `plant_id`, `created_at`, `updated_at`) VALUES
('مصنع الألبان الرئيسي', NULL, NOW(), NOW()),
('مصنع العصائر', NULL, NOW(), NOW()),
('مصنع المعلبات', NULL, NOW(), NOW());

-- Sub-Plants
-- الحصول على ID النبات الرئيسي أولاً (افترض أنه 1)
INSERT INTO `plants` (`name`, `plant_id`, `created_at`, `updated_at`) VALUES
('خط إنتاج الحليب', 1, NOW(), NOW()),
('خط إنتاج الجبن', 1, NOW(), NOW()),
('خط إنتاج الزبادي', 1, NOW(), NOW()),
('خط إنتاج عصير البرتقال', 2, NOW(), NOW()),
('خط إنتاج عصير التفاح', 2, NOW(), NOW());

-- ============================================
-- 3.7. إنشاء Plant Samples (عينات النباتات)
-- ============================================

INSERT INTO `plant_samples` (`name`, `plant_id`, `created_at`, `updated_at`) VALUES
('عينة حليب كامل الدسم', 1, NOW(), NOW()),
('عينة حليب قليل الدسم', 1, NOW(), NOW()),
('عينة جبن أبيض', 1, NOW(), NOW()),
('عينة زبادي', 1, NOW(), NOW()),
('عينة عصير برتقال', 2, NOW(), NOW()),
('عينة عصير تفاح', 2, NOW(), NOW());

-- ============================================
-- 3.8. إنشاء Test Methods (طرق الاختبار)
-- ============================================

INSERT INTO `test_methods` (`name`, `description`, `created_at`, `updated_at`) VALUES
('اختبار الجودة الكيميائية', 'اختبار المكونات الكيميائية الأساسية للمنتج', NOW(), NOW()),
('اختبار الميكروبيولوجي', 'اختبار البكتيريا والكائنات الدقيقة', NOW(), NOW()),
('اختبار الفيزيائي', 'اختبار الخصائص الفيزيائية للمنتج', NOW(), NOW()),
('اختبار الحسي', 'اختبار الطعم والرائحة والمظهر', NOW(), NOW());

-- ============================================
-- 3.9. إنشاء Test Method Items (مكونات الاختبار)
-- ============================================

-- مكونات اختبار الجودة الكيميائية (افترض test_method_id = 1)
INSERT INTO `test_method_items` (`test_method_id`, `name`, `unit_id`, `result_type_id`, `created_at`, `updated_at`) VALUES
(1, 'البروتين', 1, 1, NOW(), NOW()),  -- % (Numeric)
(1, 'الدهون', 1, 1, NOW(), NOW()),    -- % (Numeric)
(1, 'اللاكتوز', 1, 1, NOW(), NOW()),  -- % (Numeric)
(1, 'الرماد', 1, 1, NOW(), NOW()),    -- % (Numeric)
(1, 'الرطوبة', 1, 1, NOW(), NOW());   -- % (Numeric)

-- مكونات الاختبار الميكروبيولوجي (افترض test_method_id = 2)
INSERT INTO `test_method_items` (`test_method_id`, `name`, `unit_id`, `result_type_id`, `created_at`, `updated_at`) VALUES
(2, 'البكتيريا الكلية', 2, 1, NOW(), NOW()),  -- CFU/ml (Numeric)
(2, 'الإشريكية القولونية', 2, 1, NOW(), NOW()),  -- CFU/ml (Numeric)
(2, 'السالمونيلا', 3, 3, NOW(), NOW()),  -- Present/Absent (Boolean)
(2, 'المكورات العنقودية', 2, 1, NOW(), NOW());  -- CFU/ml (Numeric)

-- مكونات الاختبار الفيزيائي (افترض test_method_id = 3)
INSERT INTO `test_method_items` (`test_method_id`, `name`, `unit_id`, `result_type_id`, `created_at`, `updated_at`) VALUES
(3, 'الكثافة', 6, 1, NOW(), NOW()),  -- g/L (Numeric)
(3, 'اللزوجة', 6, 1, NOW(), NOW()),  -- g/L (Numeric)
(3, 'اللون', 2, 2, NOW(), NOW());  -- Text

-- ============================================
-- 3.10. إنشاء Samples (العينات)
-- ============================================

-- ملاحظة: يجب إنشاء Sample من خلال النظام
-- لأن Sample يحتاج ربط Test Methods و Components

-- ============================================
-- 3.11. إنشاء Clients (العملاء)
-- ============================================

INSERT INTO `clients` (`name`, `email`, `phone`, `address`, `created_at`, `updated_at`) VALUES
('شركة الألبان السعودية', 'info@saudidairy.com', '+966112345678', 'الرياض، المملكة العربية السعودية', NOW(), NOW()),
('شركة العصائر الوطنية', 'info@nationaljuice.com', '+966112345679', 'جدة، المملكة العربية السعودية', NOW(), NOW()),
('شركة المعلبات المتقدمة', 'info@advancedcanned.com', '+966112345680', 'الدمام، المملكة العربية السعودية', NOW(), NOW());

-- ============================================
-- 4. بيانات الاختبار للنتائج (مثال)
-- ============================================

-- ملاحظة: هذه البيانات للتوضيح فقط
-- يجب إنشاء Results من خلال النظام

-- مثال على Result صحيح:
-- Result ID: 1
-- Submission ID: 1
-- Sample ID: 1
-- Status: pending
-- Created: NOW()

-- مثال على Result Items:
-- Result Item 1:
--   - Test Method Item: البروتين
--   - Value: 3.2
--   - Status: in_range

-- Result Item 2:
--   - Test Method Item: الدهون
--   - Value: 3.5
--   - Status: in_range

-- ============================================
-- 5. استعلامات مفيدة للاختبار
-- ============================================

-- عرض جميع Plants
-- SELECT * FROM plants WHERE plant_id IS NULL;

-- عرض جميع Sub-Plants لـ Plant معين
-- SELECT * FROM plants WHERE plant_id = 1;

-- عرض جميع Test Methods
-- SELECT * FROM test_methods;

-- عرض جميع Components لـ Test Method معين
-- SELECT * FROM test_method_items WHERE test_method_id = 1;

-- عرض جميع Samples
-- SELECT * FROM samples;

-- عرض جميع Submissions
-- SELECT * FROM submissions ORDER BY created_at DESC;

-- عرض جميع Results المعلقة
-- SELECT * FROM results WHERE status = 'pending';

-- عرض جميع Certificates
-- SELECT * FROM certificates;

-- ============================================
-- 6. بيانات اختبار للمستخدمين
-- ============================================

-- ملاحظة: كلمات المرور يجب تشفيرها باستخدام Hash::make()
-- هذه أمثلة فقط

-- User 1: Admin
-- INSERT INTO `users` (`name`, `user_name`, `email`, `password`, `role_name`, `role_id`, `created_at`, `updated_at`) VALUES
-- ('مدير النظام', 'admin', 'admin@test.com', '$2y$10$...', 'admin', 2, NOW(), NOW());

-- User 2: Technician
-- INSERT INTO `users` (`name`, `user_name`, `email`, `password`, `role_name`, `role_id`, `created_at`, `updated_at`) VALUES
-- ('فني المختبر', 'technician', 'tech@test.com', '$2y$10$...', 'user', 1, NOW(), NOW());

-- User 3: Manager
-- INSERT INTO `users` (`name`, `user_name`, `email`, `password`, `role_name`, `role_id`, `created_at`, `updated_at`) VALUES
-- ('مدير المختبر', 'manager', 'manager@test.com', '$2y$10$...', 'manager', 3, NOW(), NOW());

-- ============================================
-- 7. تنظيف بيانات الاختبار (Cleanup)
-- ============================================

-- حذف جميع البيانات (استخدم بحذر!)
-- DELETE FROM certificates;
-- DELETE FROM results;
-- DELETE FROM submissions;
-- DELETE FROM samples;
-- DELETE FROM test_method_items;
-- DELETE FROM test_methods;
-- DELETE FROM plant_samples;
-- DELETE FROM plants WHERE plant_id IS NOT NULL;
-- DELETE FROM plants WHERE plant_id IS NULL;
-- DELETE FROM clients;
-- DELETE FROM users WHERE id > 1;  -- احتفظ بالمستخدم الأول

-- ============================================
-- نهاية ملف بيانات الاختبار
-- ============================================