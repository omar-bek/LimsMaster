# 📋 شرح Workflow و User Journey - نظام MainLims

## 🎯 نظرة عامة
هذا المستند يشرح التدفقات الكاملة (Workflows) ورحلات المستخدمين (User Journeys) في نظام LIMS متعدد المستأجرين.

---

## 🔄 التدفقات الرئيسية (Main Workflows)

### 1️⃣ تدفق إنشاء مستأجر جديد (Tenant Registration Workflow)

```
┌─────────────────────────────────────────────────────────────┐
│                    TENANT REGISTRATION FLOW                  │
└─────────────────────────────────────────────────────────────┘

1. Super Admin يفتح صفحة التسجيل
   ↓
2. يختار Schema (خطة الاشتراك)
   ↓
3. يملأ بيانات المستأجر:
   - اسم الشركة/المختبر
   - tenant_id (معرف فريد)
   - بيانات المستخدم Admin
   - رقم الهاتف والبريد الإلكتروني
   ↓
4. النظام يقوم بـ:
   ✓ إنشاء سجل في جدول tenants
   ✓ إنشاء مستخدم admin
   ✓ إطلاق Event: CompanyCreated
   ↓
5. Listener: CreateCompanyDatabase
   ✓ إنشاء قاعدة بيانات جديدة: lims_{tenant_id}
   ✓ تشغيل migrations
   ✓ نسخ البيانات الأساسية (roles, permissions, settings)
   ✓ نسخ بيانات المستخدم والمستأجر
   ↓
6. إعادة توجيه لصفحة الدفع
   ↓
7. بعد الدفع → تفعيل المستأجر
```

**الحالات (Status):**
- `active`: نشط
- `inactive`: غير نشط (انتهت صلاحية الاشتراك)

---

### 2️⃣ تدفق إدارة العينات (Sample Management Workflow)

```
┌─────────────────────────────────────────────────────────────┐
│                    SAMPLE MANAGEMENT FLOW                     │
└─────────────────────────────────────────────────────────────┘

المرحلة 1: إعداد البيانات الأساسية
├─ إنشاء Plant (نبات/منشأة)
├─ إنشاء Test Method (طريقة اختبار)
│  └─ إضافة Test Method Items (مكونات الاختبار)
│     └─ تحديد الوحدة (Unit) لكل مكون
└─ إعداد Units, Result Types, Toxic Degrees

المرحلة 2: إنشاء Sample
├─ اختيار Plant الرئيسي
├─ اختيار Sub-Plant (اختياري)
├─ اختيار Sample Name من Plant Samples
├─ اختيار Test Method
├─ اختيار Components (مكونات الاختبار)
│  └─ تحديد Limits لكل مكون:
│     ├─ Warning Limit (حد التحذير)
│     ├─ Action Limit (حد الإجراء)
│     └─ Limit Type (نوع الحد)
└─ حفظ Sample

المرحلة 3: إدارة Sample
├─ عرض جميع Samples
├─ تعديل Sample
├─ إضافة Test Methods إضافية
└─ حذف Sample
```

**العلاقات:**
- `Sample` → `Plant` (نبات رئيسي)
- `Sample` → `Sub-Plant` (نبات فرعي - اختياري)
- `Sample` → `SampleTestMethod` → `TestMethod`
- `SampleTestMethod` → `SampleTestMethodItem` → `TestMethodItem`

---

### 3️⃣ تدفق التقديمات (Submission Workflow)

```
┌─────────────────────────────────────────────────────────────┐
│                    SUBMISSION WORKFLOW                       │
└─────────────────────────────────────────────────────────────┘

الخطوة 1: إنشاء Submission
├─ اختيار Plant
├─ اختيار Sub-Plant (اختياري)
├─ اختيار Sample
├─ اختيار Test Method Items المطلوبة
├─ تحديد Priority:
│  ├─ high (عالي)
│  ├─ normal (عادي)
│  └─ critical (حرج)
├─ تحديد Sampling Date & Time
└─ إضافة Comment (اختياري)
   ↓
النظام يولد: SUB-000001 (Submission Number)

الخطوة 2: حالات Submission
├─ first_step: تم الإنشاء
├─ second_step: تم استلام العينة (بعد مسح الباركود)
├─ third_step: قيد المعالجة
├─ fourth_step: تم إدخال النتائج
└─ fifth_step: اكتملت جميع النتائج

الخطوة 3: تحديث الحالة
├─ يدوياً: تغيير الحالة من القائمة
└─ تلقائياً: عند مسح الباركود
   ↓
   POST /submission/barcode/update-status
   {
     "barcode": "SUB-000001"
   }
```

**ملاحظات:**
- يمكن مسح الباركود لتحديث الحالة تلقائياً
- يمكن تغيير الحالة يدوياً بدون QR Code

---

### 4️⃣ تدفق النتائج (Result Workflow) - الأهم ⭐

```
┌─────────────────────────────────────────────────────────────┐
│                    RESULT WORKFLOW                           │
└─────────────────────────────────────────────────────────────┘

المرحلة 1: إنشاء Result
├─ اختيار Submission
├─ عرض Sample Information
├─ عرض Test Methods المطلوبة
├─ إدخال النتائج لكل Component:
│  ├─ Result Value (القيمة)
│  ├─ Status (الحالة):
│  │  ├─ in_range (في النطاق)
│  │  ├─ warning (تحذير)
│  │  └─ action_required (يحتاج إجراء)
│  └─ Comments (اختياري)
└─ حفظ النتائج
   ↓
النظام:
✓ يحدث Submission Status → fourth_step
✓ يتحقق: هل جميع النتائج تم إدخالها؟
  ├─ نعم → fifth_step
  └─ لا → يبقى fourth_step

المرحلة 2: مراجعة النتائج (Review)
├─ عرض جميع النتائج
├─ مقارنة مع النتائج السابقة (Recent Results)
└─ مراجعة القيم والحدود

المرحلة 3: تأكيد النتائج (Confirmation)
├─ فتح صفحة Confirm Results
├─ مراجعة كل Test Method
├─ خيارات التأكيد:
│  ├─ Approve (موافقة) - لكل Test Method أو للكل
│  └─ Cancel (إلغاء) - لكل Test Method أو للكل
└─ عند الموافقة:
   ✓ تحديث Result Status → approve
   ✓ إنشاء Certificate تلقائياً
   ✓ تحديث Certificate Status → issued (عند اكتمال الكل)

المرحلة 4: حالات Result
├─ pending: قيد الانتظار
├─ result: تم إدخال النتائج
├─ approve: تم الموافقة
├─ cancel: تم الإلغاء
└─ completed: مكتمل (جميع Test Methods موافق عليها)

المرحلة 5: إنشاء Certificate
├─ تلقائياً عند Approve
├─ يحتوي على:
│  ├─ COA Number (COA-XXXXX)
│  ├─ جميع النتائج الموافق عليها
│  ├─ Status لكل Result Item
│  └─ معلومات المختبر
└─ يمكن تعديل Certificate لاحقاً
```

**التحقق التلقائي:**
```php
// عند إدخال جميع النتائج
if (all submission_items have results) {
    submission.status = 'fifth_step'
}

// عند الموافقة على جميع Test Methods
if (all result_items.acceptance_status == 'approve') {
    result.status = 'completed'
    certificate.status = 'issued'
}
```

---

### 5️⃣ تدفق الجدولة الروتينية (Routine Scheduling Workflow)

```
┌─────────────────────────────────────────────────────────────┐
│              ROUTINE SCHEDULING WORKFLOW                     │
└─────────────────────────────────────────────────────────────┘

1. إنشاء Schedule
├─ اختيار Plant
├─ اختيار Sample
├─ اختيار Test Method Items
├─ تحديد Frequency (التكرار):
│  ├─ Daily (يومي)
│  ├─ Weekly (أسبوعي)
│  ├─ Monthly (شهري)
│  └─ Custom (مخصص)
└─ تحديد Priority

2. Command: ScheduleSample
├─ يعمل تلقائياً (Cron Job)
├─ يفحص جميع Schedules
├─ ينشئ Submissions تلقائياً حسب Frequency
└─ يولد Submission Number: SCH-000001

3. Submission المولدة
└─ تتبع نفس تدفق Submission العادي
```

**Command:**
```bash
php artisan app:schedule-sample
```

---

## 👥 رحلات المستخدمين (User Journeys)

### 🎭 Journey 1: Super Admin (مدير النظام الرئيسي)

```
┌─────────────────────────────────────────────────────────────┐
│              SUPER ADMIN USER JOURNEY                        │
└─────────────────────────────────────────────────────────────┘

1. تسجيل الدخول
   URL: admin.limsstage.com
   ↓
2. Dashboard
   ├─ إحصائيات عامة
   ├─ عدد المستأجرين
   ├─ المدفوعات
   └─ الخطط (Schemas)
   ↓
3. إدارة المستأجرين
   ├─ عرض جميع المستأجرين
   ├─ إنشاء مستأجر جديد
   ├─ تعديل بيانات مستأجر
   ├─ عرض تفاصيل مستأجر:
   │  ├─ عدد المستخدمين
   │  ├─ عدد العينات
   │  ├─ عدد النتائج
   │  └─ إحصائيات أخرى
   ├─ تحديث حالة المستأجر (active/inactive)
   ├─ تحديث تاريخ انتهاء الاشتراك
   └─ حذف مستأجر
   ↓
4. إدارة الخطط (Schemas/Plans)
   ├─ إنشاء خطة جديدة
   ├─ تحديد السعر
   ├─ تحديد الميزات
   └─ تعديل الخطط
   ↓
5. إدارة المدفوعات
   ├─ عرض جميع المدفوعات
   ├─ تسجيل دفعة جديدة
   └─ ربط المدفوعات بالمستأجرين
   ↓
6. إعدادات Landing Page
   └─ تخصيص الصفحة الرئيسية
```

---

### 🎭 Journey 2: Tenant Admin (مدير المختبر)

```
┌─────────────────────────────────────────────────────────────┐
│              TENANT ADMIN USER JOURNEY                      │
└─────────────────────────────────────────────────────────────┘

1. تسجيل الدخول
   URL: {tenant_id}.limsstage.com
   Credentials: user_name + password
   ↓
2. Dashboard
   ├─ إحصائيات المختبر
   ├─ العينات المعلقة
   ├─ النتائج المعلقة
   └─ التقديمات الجديدة
   ↓
3. إعداد البيانات الأساسية
   ├─ إدارة Plants (النباتات/المنشآت)
   │  ├─ إنشاء Plant رئيسي
   │  ├─ إنشاء Sub-Plants
   │  └─ ربط Samples بالنباتات
   ├─ إدارة Test Methods
   │  ├─ إنشاء Test Method
   │  ├─ إضافة Components
   │  └─ تحديد Units
   ├─ إدارة Units
   ├─ إدارة Result Types
   ├─ إدارة Toxic Degrees
   └─ إدارة Frequencies
   ↓
4. إدارة العينات (Samples)
   ├─ إنشاء Sample جديد
   │  ├─ اختيار Plant
   │  ├─ اختيار Test Methods
   │  ├─ اختيار Components
   │  └─ تحديد Limits
   ├─ تعديل Sample
   ├─ إضافة Test Methods لـ Sample موجود
   └─ حذف Sample
   ↓
5. إدارة التقديمات (Submissions)
   ├─ إنشاء Submission
   │  ├─ اختيار Sample
   │  ├─ اختيار Test Method Items
   │  ├─ تحديد Priority
   │  └─ تحديد تاريخ ووقت أخذ العينة
   ├─ عرض جميع Submissions
   ├─ تغيير حالة Submission
   ├─ مسح الباركود لتحديث الحالة
   └─ حذف Submission
   ↓
6. إدارة النتائج (Results)
   ├─ عرض النتائج المعلقة
   ├─ إنشاء Result جديد
   │  ├─ اختيار Submission
   │  ├─ إدخال النتائج
   │  └─ تحديد Status لكل Result
   ├─ مراجعة النتائج (Review)
   ├─ تأكيد النتائج (Confirm)
   │  ├─ Approve
   │  └─ Cancel
   └─ عرض النتائج المكتملة
   ↓
7. إدارة الشهادات (Certificates)
   ├─ عرض جميع الشهادات
   ├─ تعديل Certificate
   ├─ مراجعة Certificate
   └─ حذف Certificate
   ↓
8. إدارة المستخدمين
   ├─ إنشاء مستخدم جديد
   ├─ تعديل مستخدم
   ├─ تغيير الأدوار
   └─ حذف مستخدم
   ↓
9. إعدادات COA
   ├─ تصميم قوالب الشهادات
   ├─ إعدادات توليد الشهادات
   └─ تعيين Templates للعينات
```

---

### 🎭 Journey 3: Lab Technician (فني المختبر)

```
┌─────────────────────────────────────────────────────────────┐
│              LAB TECHNICIAN USER JOURNEY                    │
└─────────────────────────────────────────────────────────────┘

1. تسجيل الدخول
   ↓
2. Dashboard
   ├─ التقديمات الجديدة
   └─ النتائج المعلقة
   ↓
3. استلام العينات
   ├─ عرض Submissions في حالة first_step
   ├─ مسح الباركود:
   │  └─ تحديث Status → second_step
   └─ أو تحديث يدوي
   ↓
4. إدخال النتائج
   ├─ اختيار Submission
   ├─ عرض Sample Information
   ├─ إدخال Result لكل Component:
   │  ├─ القيمة (Value)
   │  ├─ Status (in_range/warning/action_required)
   │  └─ Comments
   └─ حفظ النتائج
   ↓
5. مراجعة النتائج
   ├─ عرض النتائج المدخلة
   ├─ مقارنة مع النتائج السابقة
   └─ التأكد من صحة القيم
```

---

### 🎭 Journey 4: Lab Manager (مدير المختبر)

```
┌─────────────────────────────────────────────────────────────┐
│              LAB MANAGER USER JOURNEY                       │
└─────────────────────────────────────────────────────────────┘

1. تسجيل الدخول
   ↓
2. Dashboard
   ├─ نظرة عامة على العمل
   ├─ النتائج المعلقة للمراجعة
   └─ الإحصائيات
   ↓
3. مراجعة النتائج
   ├─ عرض Results في حالة pending/result
   ├─ مراجعة كل Test Method
   ├─ مقارنة مع النتائج السابقة
   └─ التحقق من القيم والحدود
   ↓
4. تأكيد النتائج
   ├─ فتح صفحة Confirm Results
   ├─ مراجعة شاملة
   ├─ خيارات:
   │  ├─ Approve All (الموافقة على الكل)
   │  ├─ Approve by Test Method
   │  ├─ Cancel All
   │  └─ Cancel by Test Method
   └─ عند الموافقة:
      ✓ يتم إنشاء Certificate تلقائياً
      ✓ تحديث Status → completed
   ↓
5. إدارة الشهادات
   ├─ مراجعة Certificates
   ├─ تعديل Certificates
   └─ إصدار الشهادات
   ↓
6. التقارير
   ├─ تقارير النتائج
   ├─ تقارير الإنتاجية
   └─ إحصائيات مفصلة
```

---

## 🔄 التدفق الكامل من البداية للنهاية

```
┌─────────────────────────────────────────────────────────────┐
│         COMPLETE END-TO-END WORKFLOW                        │
└─────────────────────────────────────────────────────────────┘

1. Setup Phase (الإعداد)
   ├─ Super Admin ينشئ Schema
   ├─ Tenant يسجل حساب جديد
   ├─ النظام ينشئ قاعدة بيانات منفصلة
   └─ Tenant Admin يقوم بإعداد:
      ├─ Plants
      ├─ Test Methods
      ├─ Units
      └─ إعدادات أخرى

2. Sample Creation (إنشاء العينات)
   ├─ إنشاء Sample
   ├─ ربط Test Methods
   ├─ تحديد Components
   └─ تحديد Limits

3. Submission (التقديم)
   ├─ إنشاء Submission
   ├─ اختيار Sample و Test Method Items
   ├─ تحديد Priority
   └─ Status: first_step

4. Sample Receiving (استلام العينة)
   ├─ مسح الباركود أو تحديث يدوي
   └─ Status: second_step

5. Testing (الاختبار)
   ├─ فني المختبر يبدأ الاختبار
   └─ Status: third_step (اختياري)

6. Result Entry (إدخال النتائج)
   ├─ فني المختبر يدخل النتائج
   ├─ تحديد Status لكل Result
   └─ Status: fourth_step → fifth_step

7. Review (المراجعة)
   ├─ Lab Manager يراجع النتائج
   └─ التحقق من صحة القيم

8. Confirmation (التأكيد)
   ├─ Lab Manager يوافق على النتائج
   ├─ إنشاء Certificate تلقائياً
   └─ Status: completed

9. Certificate Issuance (إصدار الشهادة)
   ├─ Certificate جاهز
   ├─ Status: issued
   └─ يمكن طباعته أو إرساله للعميل
```

---

## 📊 حالات النظام (Status States)

### Submission Statuses:
- `first_step`: تم الإنشاء
- `second_step`: تم استلام العينة
- `third_step`: قيد المعالجة
- `fourth_step`: تم إدخال النتائج
- `fifth_step`: اكتملت جميع النتائج

### Result Statuses:
- `pending`: قيد الانتظار
- `result`: تم إدخال النتائج
- `approve`: تم الموافقة
- `cancel`: تم الإلغاء
- `completed`: مكتمل

### Certificate Statuses:
- `in_progress`: قيد الإنشاء
- `issued`: تم الإصدار

### Tenant Statuses:
- `active`: نشط
- `inactive`: غير نشط

---

## 🔐 الصلاحيات (Permissions)

النظام يستخدم نظام صلاحيات متقدم:
- `sample_management`: إدارة العينات
- `create_sample`: إنشاء عينة
- `edit_sample`: تعديل عينة
- `submission_management`: إدارة التقديمات
- `create_submission`: إنشاء تقديم
- `user_management`: إدارة المستخدمين
- وغيرها...

---

## 🎯 نقاط التحكم المهمة

1. **Multi-Tenancy**: كل مستأجر له قاعدة بيانات منفصلة
2. **Status Management**: تتبع دقيق لحالة كل عملية
3. **Barcode Integration**: مسح الباركود لتحديث الحالة
4. **Automatic Certificate Generation**: إنشاء تلقائي للشهادات
5. **Routine Scheduling**: جدولة تلقائية للعينات
6. **Result Validation**: التحقق من النتائج مقابل Limits
7. **Approval Workflow**: سير عمل للموافقة على النتائج

---

## 📝 ملاحظات مهمة

1. **Database Isolation**: كل مستأجر له قاعدة بيانات معزولة تماماً
2. **Event-Driven**: استخدام Events و Listeners للعمليات المعقدة
3. **Transaction Safety**: استخدام Database Transactions للأمان
4. **Status Progression**: الحالات تتقدم بشكل منطقي
5. **Automatic Updates**: تحديثات تلقائية للحالات عند استيفاء الشروط

---

تم إنشاء هذا المستند بناءً على تحليل الكود الكامل للنظام.
