# 🧪 خطة الاختبار الشاملة - نظام LIMS
## Test Plan & Test Report for Laboratory Information Management System

---

## 📋 معلومات المشروع

**اسم المشروع:** MainLims - Laboratory Information Management System  
**نوع الاختبار:** System Testing, Integration Testing, User Acceptance Testing  
**تاريخ الإعداد:** 2024  
**البيئة:** Development/Staging Environment  
**المختبر:** معمل اختبارات جودة الأغذية (Food Quality Testing Lab)

---

## 🎯 أهداف الاختبار

1. **التحقق من صحة التدفقات الكاملة** من إنشاء العينة حتى إصدار الشهادة
2. **التحقق من Multi-Tenancy** وعزل البيانات
3. **التحقق من صحة الحسابات والنتائج**
4. **التحقق من الأمان والصلاحيات**
5. **التحقق من الأداء والاستجابة**
6. **التحقق من تجربة المستخدم**

---

## 📊 بيانات الاختبار (Test Data)

### بيانات المعمل (Lab Data)

```
اسم المعمل: معمل جودة الأغذية المتقدم
Tenant ID: lab001
Domain: lab001.limsstage.com
Email: lab001@test.com
Phone: +966501234567
```

### بيانات النباتات (Plants)

```
Plant 1:
- Name: مصنع الألبان الرئيسي
- Type: Main Plant
- Location: الرياض

Sub-Plant 1.1:
- Name: خط إنتاج الحليب
- Parent: مصنع الألبان الرئيسي

Sub-Plant 1.2:
- Name: خط إنتاج الجبن
- Parent: مصنع الألبان الرئيسي

Plant 2:
- Name: مصنع العصائر
- Type: Main Plant
- Location: جدة
```

### بيانات العينات (Plant Samples)

```
Sample 1:
- Name: عينة حليب كامل الدسم
- Plant: مصنع الألبان الرئيسي
- Sub-Plant: خط إنتاج الحليب

Sample 2:
- Name: عينة جبن أبيض
- Plant: مصنع الألبان الرئيسي
- Sub-Plant: خط إنتاج الجبن

Sample 3:
- Name: عينة عصير برتقال
- Plant: مصنع العصائر
```

### بيانات طرق الاختبار (Test Methods)

```
Test Method 1: اختبار الجودة الكيميائية
Components:
  1. البروتين (Protein)
     - Unit: %
     - Result Type: Numeric
     - Precision: 2
     - Lower Range: 0.0
     - Upper Range: 100.0
     - Warning Limit: 2.5 - 3.5
     - Action Limit: < 2.0 or > 4.0
  
  2. الدهون (Fat)
     - Unit: %
     - Result Type: Numeric
     - Precision: 2
     - Lower Range: 0.0
     - Upper Range: 100.0
     - Warning Limit: 3.0 - 4.0
     - Action Limit: < 2.5 or > 4.5
  
  3. اللاكتوز (Lactose)
     - Unit: %
     - Result Type: Numeric
     - Precision: 2
     - Lower Range: 0.0
     - Upper Range: 100.0
     - Warning Limit: 4.5 - 5.5
     - Action Limit: < 4.0 or > 6.0

Test Method 2: اختبار الميكروبيولوجي
Components:
  1. البكتيريا الكلية (Total Bacteria)
     - Unit: CFU/ml
     - Result Type: Numeric
     - Precision: 0
     - Lower Range: 0
     - Upper Range: 1000000
     - Warning Limit: 10000 - 50000
     - Action Limit: > 100000
  
  2. الإشريكية القولونية (E. Coli)
     - Unit: CFU/ml
     - Result Type: Numeric
     - Precision: 0
     - Lower Range: 0
     - Upper Range: 10000
     - Warning Limit: 0 - 10
     - Action Limit: > 100
  
  3. السالمونيلا (Salmonella)
     - Unit: Present/Absent
     - Result Type: Text
     - Precision: N/A
     - Lower Range: N/A
     - Upper Range: N/A
     - Warning Limit: Absent
     - Action Limit: Present
```

---

## ✅ قائمة الاختبارات (Test Checklist)

### المرحلة 1: إعداد النظام (System Setup)

#### TC-001: إنشاء Schema (خطة اشتراك)
- [ ] **الخطوات:**
  1. تسجيل الدخول كـ Super Admin
  2. الانتقال إلى Plans Management
  3. إنشاء Schema جديد
  4. ملء البيانات:
     - Name: "خطة أساسية"
     - Price: 1000 SAR
     - Currency: SAR
  5. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم إنشاء Schema بنجاح
  - يظهر في قائمة Plans
  - يمكن تعديله وحذفه

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-002: إنشاء Tenant جديد
- [ ] **الخطوات:**
  1. الانتقال إلى Tenant Management
  2. إنشاء Tenant جديد
  3. ملء البيانات:
     - Name: "معمل جودة الأغذية المتقدم"
     - Tenant ID: "lab001"
     - User Name: "admin"
     - Password: "Admin@123"
     - Email: "lab001@test.com"
     - Phone: "+966501234567"
     - Schema: "خطة أساسية"
  4. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم إنشاء Tenant
  - يتم إنشاء قاعدة بيانات: `lims_1` (أو lims_{id})
  - يتم إنشاء مستخدم admin
  - يتم نسخ البيانات الأساسية
  - يتم إعادة التوجيه لصفحة الدفع

- [ ] **التحقق:**
  - [ ] التحقق من وجود Tenant في قاعدة البيانات الرئيسية
  - [ ] التحقق من إنشاء قاعدة بيانات المستأجر
  - [ ] التحقق من وجود مستخدم admin في قاعدة بيانات المستأجر
  - [ ] التحقق من نسخ roles, permissions, settings

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-003: تسجيل الدخول كـ Tenant Admin
- [ ] **الخطوات:**
  1. فتح: `lab001.limsstage.com` (أو localhost)
  2. إدخال:
     - User Name: "admin"
     - Password: "Admin@123"
  3. تسجيل الدخول

- [ ] **النتيجة المتوقعة:**
  - تسجيل دخول ناجح
  - إعادة التوجيه للـ Dashboard
  - عرض بيانات المستأجر

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

### المرحلة 2: إعداد البيانات الأساسية (Master Data Setup)

#### TC-004: إنشاء Plant رئيسي
- [ ] **الخطوات:**
  1. تسجيل الدخول كـ Tenant Admin
  2. الانتقال إلى Plant Management
  3. إنشاء Plant جديد:
     - Name: "مصنع الألبان الرئيسي"
     - Location: "الرياض"
  4. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم إنشاء Plant بنجاح
  - يظهر في قائمة Plants
  - يمكن إضافة Sub-Plants له

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-005: إنشاء Sub-Plant
- [ ] **الخطوات:**
  1. من Plant Management
  2. إنشاء Sub-Plant:
     - Name: "خط إنتاج الحليب"
     - Parent Plant: "مصنع الألبان الرئيسي"
  3. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم إنشاء Sub-Plant
  - يظهر مرتبطاً بالـ Plant الرئيسي
  - يمكن استخدامه في Samples

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-006: إنشاء Unit (وحدة قياس)
- [ ] **الخطوات:**
  1. الانتقال إلى Unit Management
  2. إنشاء Units:
     - Unit 1: "%" (نسبة مئوية)
     - Unit 2: "CFU/ml" (مستعمرة/مل)
     - Unit 3: "mg/L" (مليجرام/لتر)
  3. حفظ كل واحد

- [ ] **النتيجة المتوقعة:**
  - يتم إنشاء Units بنجاح
  - يمكن استخدامها في Test Method Items

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-007: إنشاء Test Method
- [ ] **الخطوات:**
  1. الانتقال إلى Test Method Management
  2. إنشاء Test Method:
     - Name: "اختبار الجودة الكيميائية"
     - Description: "اختبار المكونات الكيميائية الأساسية"
  3. إضافة Components:
     - Component 1: "البروتين"
       - Unit: "%"
       - Result Type: "Numeric"
       - Precision: "2"
       - Lower Range: "0.0"
       - Upper Range: "100.0"
     - Component 2: "الدهون"
       - Unit: "%"
       - Result Type: "Numeric"
       - Precision: "2"
       - Lower Range: "0.0"
       - Upper Range: "100.0"
     - Component 3: "اللاكتوز"
       - Unit: "%"
       - Result Type: "Numeric"
       - Precision: "2"
       - Lower Range: "0.0"
       - Upper Range: "100.0"
  4. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم إنشاء Test Method
  - يتم حفظ جميع Components
  - يتم حفظ Precision, Lower Range, Upper Range لكل Component
  - يمكن استخدامه في Samples

- [ ] **التحقق:**
  - [ ] التحقق من حفظ Precision لكل Component
  - [ ] التحقق من حفظ Lower Range لكل Component
  - [ ] التحقق من حفظ Upper Range لكل Component
  - [ ] التحقق من عرض الحقول في صفحة التعديل

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-007A: التحقق من الحقول المطلوبة في Test Method Component
- [ ] **الخطوات:**
  1. الانتقال إلى Test Method Management
  2. إنشاء Test Method جديد
  3. محاولة إضافة Component بدون ملء Precision
  4. محاولة إضافة Component بدون ملء Lower Range
  5. محاولة إضافة Component بدون ملء Upper Range
  6. محاولة حفظ

- [ ] **النتيجة المتوقعة:**
  - تظهر رسائل خطأ للحقول المطلوبة
  - لا يتم حفظ Component بدون الحقول المطلوبة
  - رسائل الخطأ واضحة ومفهومة

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-007B: التحقق من صحة قيم Precision
- [ ] **الخطوات:**
  1. إنشاء Test Method Component
  2. إدخال قيم مختلفة لـ Precision:
     - Precision: "0" (أعداد صحيحة)
     - Precision: "1" (منزلة عشرية واحدة)
     - Precision: "2" (منزلتين عشريتين)
     - Precision: "3" (ثلاث منازل عشرية)
  3. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم حفظ Precision بشكل صحيح
  - عند إدخال النتائج، يتم تقريب القيم حسب Precision
  - القيم تظهر بالدقة المحددة

- [ ] **التحقق:**
  - [ ] التحقق من حفظ Precision في قاعدة البيانات
  - [ ] التحقق من تطبيق Precision عند عرض النتائج
  - [ ] التحقق من تقريب القيم بشكل صحيح

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-007C: التحقق من صحة Lower Range و Upper Range
- [ ] **الخطوات:**
  1. إنشاء Test Method Component:
     - Name: "البروتين"
     - Unit: "%"
     - Result Type: "Numeric"
     - Precision: "2"
     - Lower Range: "0.0"
     - Upper Range: "100.0"
  2. حفظ
  3. إنشاء Sample باستخدام هذا Component
  4. إنشاء Submission
  5. إدخال نتائج:
     - Result 1: "50.5" (ضمن النطاق)
     - Result 2: "-5.0" (أقل من Lower Range)
     - Result 3: "150.0" (أعلى من Upper Range)

- [ ] **النتيجة المتوقعة:**
  - يتم التحقق من النطاق عند إدخال النتائج
  - القيم خارج النطاق يتم رفضها أو تحذير المستخدم
  - رسائل خطأ واضحة للقيم خارج النطاق

- [ ] **التحقق:**
  - [ ] التحقق من حفظ Lower Range و Upper Range
  - [ ] التحقق من التحقق من النطاق عند إدخال النتائج
  - [ ] التحقق من رسائل الخطأ للقيم خارج النطاق

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-007D: تعديل Precision, Lower Range, Upper Range
- [ ] **الخطوات:**
  1. فتح Test Method موجود
  2. تعديل Component:
     - تغيير Precision من "2" إلى "3"
     - تغيير Lower Range من "0.0" إلى "1.0"
     - تغيير Upper Range من "100.0" إلى "99.0"
  3. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم حفظ التعديلات بنجاح
  - التعديلات تظهر في Component Details
  - التعديلات تؤثر على النتائج الجديدة فقط (لا تؤثر على النتائج القديمة)

- [ ] **التحقق:**
  - [ ] التحقق من حفظ التعديلات في قاعدة البيانات
  - [ ] التحقق من تطبيق التعديلات على النتائج الجديدة
  - [ ] التحقق من عدم تأثر النتائج القديمة

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-008: إنشاء Plant Sample
- [ ] **الخطوات:**
  1. الانتقال إلى Plant Management
  2. اختيار Plant: "مصنع الألبان الرئيسي"
  3. إضافة Sample:
     - Name: "عينة حليب كامل الدسم"
  4. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم إنشاء Plant Sample
  - يظهر مرتبطاً بالـ Plant
  - يمكن استخدامه في Sample Creation

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

### المرحلة 3: إدارة العينات (Sample Management)

#### TC-009: إنشاء Sample جديد
- [ ] **الخطوات:**
  1. الانتقال إلى Sample Management
  2. إنشاء Sample جديد
  3. ملء البيانات:
     - Main Plant: "مصنع الألبان الرئيسي"
     - Sub-Plant: "خط إنتاج الحليب"
     - Sample Name: "عينة حليب كامل الدسم"
     - Test Method: "اختبار الجودة الكيميائية"
     - Components: اختيار جميع Components
  4. التحقق من عرض Precision, Lower Range, Upper Range لكل Component
  5. تحديد Limits لكل Component:
     - البروتين:
       - Warning Limit: 2.5 - 3.5
       - Action Limit: < 2.0 or > 4.0
     - الدهون:
       - Warning Limit: 3.0 - 4.0
       - Action Limit: < 2.5 or > 4.5
     - اللاكتوز:
       - Warning Limit: 4.5 - 5.5
       - Action Limit: < 4.0 or > 6.0
  6. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم إنشاء Sample بنجاح
  - يتم حفظ Test Methods و Components
  - يتم حفظ Precision, Lower Range, Upper Range لكل Component
  - يتم حفظ Limits
  - يظهر في قائمة Samples

- [ ] **التحقق:**
  - [ ] التحقق من حفظ Sample في قاعدة البيانات
  - [ ] التحقق من حفظ Test Methods المرتبطة
  - [ ] التحقق من حفظ Components و Limits
  - [ ] التحقق من حفظ Precision, Lower Range, Upper Range

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-009A: التحقق من الحقول المطلوبة في صفحة إنشاء Sample
- [ ] **الخطوات:**
  1. الانتقال إلى Sample Management
  2. النقر على "Create Sample"
  3. محاولة حفظ بدون ملء الحقول المطلوبة:
     - بدون Plant Name
     - بدون Sample Name
     - بدون Test Method
     - بدون Components
  4. التحقق من رسائل الخطأ

- [ ] **النتيجة المتوقعة:**
  - تظهر رسائل خطأ واضحة للحقول المطلوبة
  - لا يتم حفظ Sample بدون البيانات المطلوبة
  - رسائل الخطأ بالعربية والإنجليزية

- [ ] **التحقق:**
  - [ ] رسالة خطأ لـ Plant Name المطلوب
  - [ ] رسالة خطأ لـ Sample Name المطلوب
  - [ ] رسالة خطأ لـ Test Method المطلوب
  - [ ] رسالة خطأ لـ Components المطلوبة

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-009B: التحقق من اختيار Plant و Sub-Plant
- [ ] **الخطوات:**
  1. فتح صفحة إنشاء Sample
  2. اختيار Plant: "مصنع الألبان الرئيسي"
  3. التحقق من تحميل Sub-Plants تلقائياً
  4. اختيار Sub-Plant: "خط إنتاج الحليب"
  5. التحقق من تحميل Sample Points تلقائياً

- [ ] **النتيجة المتوقعة:**
  - عند اختيار Plant، يتم تحميل Sub-Plants تلقائياً
  - عند اختيار Sub-Plant، يتم تحميل Sample Points تلقائياً
  - القوائم المنسدلة تعمل بشكل صحيح

- [ ] **التحقق:**
  - [ ] Sub-Plants تظهر بعد اختيار Plant
  - [ ] Sample Points تظهر بعد اختيار Sub-Plant
  - [ ] لا توجد أخطاء في Console

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-009C: التحقق من اختيار Test Method و Components
- [ ] **الخطوات:**
  1. في صفحة إنشاء Sample
  2. اختيار Test Method: "اختبار الجودة الكيميائية"
  3. التحقق من تحميل Components تلقائياً
  4. النقر على "Select All Components"
  5. التحقق من تحديد جميع Components

- [ ] **النتيجة المتوقعة:**
  - عند اختيار Test Method، يتم تحميل Components تلقائياً
  - "Select All Components" يحدد جميع Components
  - Components تظهر مع معلوماتها (Unit, Precision, Lower Range, Upper Range)

- [ ] **التحقق:**
  - [ ] Components تظهر بعد اختيار Test Method
  - [ ] "Select All Components" يعمل بشكل صحيح
  - [ ] معلومات Component (Unit, Precision, Ranges) تظهر بشكل صحيح

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-009D: التحقق من إدخال Warning Limit و Action Limit
- [ ] **الخطوات:**
  1. في صفحة إنشاء Sample
  2. اختيار Test Method و Components
  3. إدخال Limits للبروتين:
     - Warning Limit: 2.5
     - Warning Limit End: 3.5
     - Action Limit: 2.0
     - Action Limit End: 4.0
  4. اختيار Warning Limit Type: "between"
  5. اختيار Action Limit Type: "outside"
  6. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم حفظ Warning Limit و Action Limit بشكل صحيح
  - يتم حفظ Warning Limit Type و Action Limit Type
  - القيم تظهر في Sample Details بعد الحفظ

- [ ] **التحقق:**
  - [ ] التحقق من حفظ Warning Limit في قاعدة البيانات
  - [ ] التحقق من حفظ Action Limit في قاعدة البيانات
  - [ ] التحقق من حفظ Limit Types
  - [ ] التحقق من عرض القيم في صفحة التعديل

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-009E: التحقق من Warning Limit Type و Action Limit Type
- [ ] **الخطوات:**
  1. في صفحة إنشاء Sample
  2. اختيار Component: "البروتين"
  3. اختبار أنواع مختلفة من Warning Limit Type:
     - "greater_than" (>)
     - "less_than" (<)
     - "between" (بين)
     - "equal" (=)
  4. اختبار أنواع مختلفة من Action Limit Type:
     - "greater_than" (>)
     - "less_than" (<)
     - "between" (بين)
     - "equal" (=)
  5. التحقق من تغيير الحقول بناءً على النوع المختار

- [ ] **النتيجة المتوقعة:**
  - عند اختيار "between"، يظهر حقلان (Limit و Limit End)
  - عند اختيار "greater_than" أو "less_than"، يظهر حقل واحد فقط
  - عند اختيار "equal"، يظهر حقل واحد فقط
  - الحقول تتغير ديناميكياً حسب النوع المختار

- [ ] **التحقق:**
  - [ ] الحقول تتغير بناءً على Limit Type
  - [ ] القيم يتم حفظها بشكل صحيح
  - [ ] التحقق من القيم يعمل حسب النوع المختار

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-009F: التحقق من Toxic Sample Point
- [ ] **الخطوات:**
  1. في صفحة إنشاء Sample
  2. تفعيل "Toxic Sample Point ☠"
  3. ملء باقي البيانات
  4. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم حفظ Toxic Sample Point
  - يظهر في Sample Details
  - يتم تمييز Sample كـ Toxic في القوائم

- [ ] **التحقق:**
  - [ ] التحقق من حفظ Toxic في قاعدة البيانات
  - [ ] التحقق من عرض Toxic في Sample Details
  - [ ] التحقق من تمييز Sample في القوائم

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-009G: التحقق من Coa (Certificate of Analysis)
- [ ] **الخطوات:**
  1. في صفحة إنشاء Sample
  2. تفعيل "Coa"
  3. ملء باقي البيانات
  4. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم حفظ Coa
  - يظهر في Sample Details
  - يتم إنشاء Certificate عند الموافقة على النتائج

- [ ] **التحقق:**
  - [ ] التحقق من حفظ Coa في قاعدة البيانات
  - [ ] التحقق من عرض Coa في Sample Details
  - [ ] التحقق من إنشاء Certificate عند الموافقة

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-009H: إضافة Test Method متعدد لـ Sample
- [ ] **الخطوات:**
  1. في صفحة إنشاء Sample
  2. إضافة Test Method الأول: "اختبار الجودة الكيميائية"
  3. اختيار Components و Limits
  4. إضافة Test Method الثاني: "اختبار الميكروبيولوجي"
  5. اختيار Components و Limits
  6. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم حفظ جميع Test Methods
  - كل Test Method له Components و Limits الخاصة به
  - جميع Test Methods تظهر في Sample Details

- [ ] **التحقق:**
  - [ ] التحقق من حفظ جميع Test Methods
  - [ ] التحقق من حفظ Components لكل Test Method
  - [ ] التحقق من حفظ Limits لكل Component

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-009I: التحقق من صحة قيم Limits
- [ ] **الخطوات:**
  1. في صفحة إنشاء Sample
  2. اختيار Component: "البروتين"
  3. محاولة إدخال قيم غير صحيحة:
     - Warning Limit أكبر من Upper Range
     - Action Limit أقل من Lower Range
     - Warning Limit End أقل من Warning Limit
     - Action Limit End أقل من Action Limit
  4. محاولة حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم رفض القيم غير الصحيحة
  - تظهر رسائل خطأ واضحة
  - لا يتم حفظ Sample بالقيم غير الصحيحة

- [ ] **التحقق:**
  - [ ] التحقق من رسائل الخطأ للقيم غير الصحيحة
  - [ ] التحقق من عدم حفظ القيم غير الصحيحة

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-009J: التحقق من عرض معلومات Component (Unit, Precision, Ranges)
- [ ] **الخطوات:**
  1. في صفحة إنشاء Sample
  2. اختيار Test Method: "اختبار الجودة الكيميائية"
  3. التحقق من عرض معلومات كل Component:
     - Unit: "%"
     - Precision: "2"
     - Lower Range: "0.0"
     - Upper Range: "100.0"

- [ ] **النتيجة المتوقعة:**
  - معلومات Component تظهر بشكل واضح
  - Unit يظهر بجانب اسم Component
  - Precision, Lower Range, Upper Range تظهر (إن كانت متاحة)

- [ ] **التحقق:**
  - [ ] Unit يظهر بشكل صحيح
  - [ ] معلومات Component واضحة ومقروءة

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-010: إضافة Test Method إضافي لـ Sample موجود
- [ ] **الخطوات:**
  1. فتح Sample موجود
  2. النقر على "Add Test Method"
  3. اختيار Test Method جديد: "اختبار الميكروبيولوجي"
  4. اختيار Components
  5. تحديد Limits
  6. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم إضافة Test Method بنجاح
  - يظهر في Sample Details
  - يمكن استخدامه في Submissions

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-011: تعديل Sample
- [ ] **الخطوات:**
  1. فتح Sample موجود
  2. تعديل Limits لأحد Components
  3. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم حفظ التعديلات
  - تظهر التعديلات في Sample Details

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

### المرحلة 4: إدارة التقديمات (Submission Management)

#### TC-012: إنشاء Submission جديد
- [ ] **الخطوات:**
  1. الانتقال إلى Submission Management
  2. إنشاء Submission جديد
  3. ملء البيانات:
     - Plant: "مصنع الألبان الرئيسي"
     - Sub-Plant: "خط إنتاج الحليب"
     - Sample: "عينة حليب كامل الدسم"
     - Test Method Items: اختيار جميع Components
     - Priority: "normal"
     - Sampling Date & Time: "2024-01-15 10:00"
     - Comment: "عينة روتينية"
  4. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم إنشاء Submission بنجاح
  - يتم توليد Submission Number: "SUB-000001"
  - Status: "first_step"
  - يتم إنشاء Barcode

- [ ] **التحقق:**
  - [ ] التحقق من حفظ Submission
  - [ ] التحقق من توليد Submission Number
  - [ ] التحقق من Status
  - [ ] التحقق من إنشاء Barcode

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-013: تحديث Status باستخدام Barcode
- [ ] **الخطوات:**
  1. فتح صفحة Scan Barcode
  2. مسح Barcode: "SUB-000001"
  3. إرسال

- [ ] **النتيجة المتوقعة:**
  - يتم تحديث Status إلى "second_step"
  - تظهر رسالة نجاح
  - يتم تحديث Submission في القائمة

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-014: تحديث Status يدوياً
- [ ] **الخطوات:**
  1. فتح Submission
  2. النقر على "Change Status"
  3. اختيار Status: "second_step"
  4. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم تحديث Status
  - يظهر في Submission Details

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

### المرحلة 5: إدارة النتائج (Result Management)

#### TC-015: إنشاء Result جديد
- [ ] **الخطوات:**
  1. الانتقال إلى Results Management
  2. اختيار Submission: "SUB-000001"
  3. النقر على "Create Result"
  4. إدخال النتائج:
     - البروتين: 3.2
       - Status: "in_range"
     - الدهون: 3.5
       - Status: "in_range"
     - اللاكتوز: 5.0
       - Status: "in_range"
  5. إضافة Comments (اختياري)
  6. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم إنشاء Result بنجاح
  - Status: "pending"
  - يتم تحديث Submission Status إلى "fourth_step"
  - إذا اكتملت جميع النتائج → "fifth_step"

- [ ] **التحقق:**
  - [ ] التحقق من حفظ Result
  - [ ] التحقق من حفظ جميع Result Items
  - [ ] التحقق من تحديث Submission Status
  - [ ] التحقق من حساب Status الصحيح (in_range/warning/action_required)

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-016: إدخال نتائج خارج النطاق (Out of Range)
- [ ] **الخطوات:**
  1. إنشاء Result جديد
  2. إدخال نتائج خارج النطاق:
     - البروتين: 1.8 (أقل من Action Limit)
       - Status: "action_required"
     - الدهون: 4.8 (أعلى من Action Limit)
       - Status: "action_required"
  3. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم حفظ النتائج
  - Status يتم حسابه تلقائياً: "action_required"
  - يتم تمييز النتائج كخارج النطاق

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-016A: التحقق من تطبيق Precision على النتائج
- [ ] **الخطوات:**
  1. إنشاء Result جديد
  2. إدخال نتائج بقيم عشرية:
     - البروتين: 3.256789 (Precision: 2)
     - الدهون: 3.567 (Precision: 2)
     - اللاكتوز: 5.1234 (Precision: 2)
  3. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم تقريب النتائج حسب Precision المحدد
  - البروتين: 3.26 (منزلتين عشريتين)
  - الدهون: 3.57 (منزلتين عشريتين)
  - اللاكتوز: 5.12 (منزلتين عشريتين)
  - القيم المعروضة تطابق Precision المحدد

- [ ] **التحقق:**
  - [ ] التحقق من تقريب القيم بشكل صحيح
  - [ ] التحقق من عرض القيم بالدقة المحددة
  - [ ] التحقق من تطبيق Precision في Certificate

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-016B: التحقق من Lower Range و Upper Range عند إدخال النتائج
- [ ] **الخطوات:**
  1. إنشاء Result جديد
  2. محاولة إدخال نتائج خارج النطاق المحدد:
     - البروتين: "-5.0" (أقل من Lower Range: 0.0)
     - البروتين: "150.0" (أعلى من Upper Range: 100.0)
  3. محاولة حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم رفض القيم خارج النطاق
  - تظهر رسالة خطأ واضحة: "القيمة خارج النطاق المسموح"
  - لا يتم حفظ النتائج غير الصحيحة

- [ ] **التحقق:**
  - [ ] التحقق من التحقق من النطاق قبل الحفظ
  - [ ] التحقق من رسائل الخطأ الواضحة
  - [ ] التحقق من عدم حفظ القيم غير الصحيحة

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-016C: إدخال نتائج ضمن النطاق الصحيح
- [ ] **الخطوات:**
  1. إنشاء Result جديد
  2. إدخال نتائج ضمن النطاق:
     - البروتين: "3.2" (ضمن 0.0 - 100.0)
     - الدهون: "3.5" (ضمن 0.0 - 100.0)
     - اللاكتوز: "5.0" (ضمن 0.0 - 100.0)
  3. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم قبول جميع النتائج
  - يتم حفظ النتائج بنجاح
  - يتم تطبيق Precision على القيم
  - النتائج تظهر بشكل صحيح

- [ ] **التحقق:**
  - [ ] التحقق من قبول القيم ضمن النطاق
  - [ ] التحقق من حفظ النتائج
  - [ ] التحقق من تطبيق Precision

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-017: مراجعة النتائج (Review Results)
- [ ] **الخطوات:**
  1. فتح Result
  2. النقر على "Review"
  3. مراجعة جميع النتائج
  4. مقارنة مع النتائج السابقة (إن وجدت)

- [ ] **النتيجة المتوقعة:**
  - عرض جميع النتائج بوضوح
  - عرض Recent Results للمقارنة
  - عرض Limits لكل Component

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-018: تأكيد النتائج - Approve All
- [ ] **الخطوات:**
  1. فتح Result
  2. النقر على "Confirm Results"
  3. مراجعة جميع Test Methods
  4. النقر على "Approve All"
  5. تأكيد

- [ ] **النتيجة المتوقعة:**
  - يتم تحديث Result Status إلى "approve"
  - يتم إنشاء Certificate تلقائياً
  - Certificate Status: "issued"
  - Result Status: "completed"

- [ ] **التحقق:**
  - [ ] التحقق من تحديث Result Status
  - [ ] التحقق من إنشاء Certificate
  - [ ] التحقق من نسخ جميع النتائج في Certificate
  - [ ] التحقق من توليد COA Number

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-019: تأكيد النتائج - Approve by Test Method
- [ ] **الخطوات:**
  1. فتح Result
  2. النقر على "Confirm Results"
  3. الموافقة على Test Method واحد فقط
  4. النقر على "Approve" للـ Test Method المحدد

- [ ] **النتيجة المتوقعة:**
  - يتم تحديث acceptance_status للـ Test Method المحدد
  - يتم إنشاء Certificate (إن لم يكن موجود)
  - يتم إضافة نتائج الـ Test Method للـ Certificate
  - إذا اكتملت جميع Test Methods → Result Status: "completed"

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-020: إلغاء النتائج (Cancel Results)
- [ ] **الخطوات:**
  1. فتح Result
  2. النقر على "Confirm Results"
  3. النقر على "Cancel All"

- [ ] **النتيجة المتوقعة:**
  - Result Status: "cancel"
  - acceptance_status: "cancel" لجميع Items
  - لا يتم إنشاء Certificate

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

### المرحلة 6: إدارة الشهادات (Certificate Management)

#### TC-021: عرض Certificate
- [ ] **الخطوات:**
  1. الانتقال إلى Certificates Management
  2. عرض قائمة Certificates
  3. فتح Certificate

- [ ] **النتيجة المتوقعة:**
  - عرض جميع Certificates
  - عرض Certificate Details:
    - COA Number
    - جميع النتائج
    - Status
    - تاريخ الإنشاء

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-022: تعديل Certificate
- [ ] **الخطوات:**
  1. فتح Certificate
  2. تعديل بيانات Certificate
  3. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم حفظ التعديلات
  - تظهر في Certificate Details

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

### المرحلة 7: الجدولة الروتينية (Routine Scheduling)

#### TC-023: إنشاء Routine Schedule
- [ ] **الخطوات:**
  1. الانتقال إلى Submission Schedule
  2. إنشاء Schedule جديد
  3. ملء البيانات:
     - Plant: "مصنع الألبان الرئيسي"
     - Sample: "عينة حليب كامل الدسم"
     - Test Method Items: اختيار Components
     - Frequency: "Daily"
     - Priority: "normal"
  4. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم إنشاء Schedule
  - يظهر في قائمة Schedules

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-024: تشغيل Schedule Command
- [ ] **الخطوات:**
  1. فتح Terminal
  2. تشغيل: `php artisan app:schedule-sample`

- [ ] **النتيجة المتوقعة:**
  - يتم إنشاء Submissions تلقائياً
  - Submission Number: "SCH-000001"
  - Status: "first_step"

- [ ] **التحقق:**
  - [ ] التحقق من إنشاء Submissions
  - [ ] التحقق من صحة البيانات
  - [ ] التحقق من Submission Numbers

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

### المرحلة 8: إدارة المستخدمين (User Management)

#### TC-025: إنشاء مستخدم جديد
- [ ] **الخطوات:**
  1. الانتقال إلى User Management
  2. إنشاء مستخدم جديد
  3. ملء البيانات:
     - Name: "أحمد محمد"
     - User Name: "ahmed"
     - Email: "ahmed@test.com"
     - Password: "User@123"
     - Role: "user"
  4. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم إنشاء المستخدم
  - يظهر في قائمة المستخدمين
  - يمكنه تسجيل الدخول

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-026: تغيير Role للمستخدم
- [ ] **الخطوات:**
  1. فتح مستخدم موجود
  2. تغيير Role من "user" إلى "admin"
  3. حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم تحديث Role
  - يكتسب صلاحيات Admin

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

### المرحلة 9: اختبارات الأمان (Security Testing)

#### TC-027: اختبار عزل البيانات (Data Isolation)
- [ ] **الخطوات:**
  1. تسجيل الدخول كـ Tenant 1
  2. إنشاء Sample
  3. تسجيل الخروج
  4. تسجيل الدخول كـ Tenant 2
  5. محاولة الوصول لـ Sample من Tenant 1

- [ ] **النتيجة المتوقعة:**
  - لا يمكن رؤية بيانات Tenant 1 من Tenant 2
  - البيانات معزولة تماماً

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-028: اختبار الصلاحيات (Permissions)
- [ ] **الخطوات:**
  1. تسجيل الدخول كمستخدم عادي (Role: user)
  2. محاولة الوصول لصفحات Admin
  3. محاولة إنشاء Sample
  4. محاولة حذف Sample

- [ ] **النتيجة المتوقعة:**
  - يتم منع الوصول للصفحات المحمية
  - يتم التحقق من الصلاحيات قبل أي عملية

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

### المرحلة 10: اختبارات التحقق (Validation Testing)

#### TC-029: اختبار الحقول المطلوبة (Required Fields)
- [ ] **الخطوات:**
  1. محاولة إنشاء Sample بدون Plant
  2. محاولة إنشاء Submission بدون Sample
  3. محاولة إنشاء Result بدون Submission

- [ ] **النتيجة المتوقعة:**
  - تظهر رسائل خطأ واضحة
  - لا يتم حفظ البيانات غير الصحيحة

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-030: اختبار القيم الفريدة (Unique Values)
- [ ] **الخطوات:**
  1. إنشاء Sample بـ Sample Name: "عينة حليب"
  2. محاولة إنشاء Sample آخر بنفس الاسم

- [ ] **النتيجة المتوقعة:**
  - تظهر رسالة خطأ: "Sample name already exists"
  - لا يتم إنشاء Sample مكرر

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-030A: التحقق من صحة قيم Precision
- [ ] **الخطوات:**
  1. إنشاء Test Method Component
  2. محاولة إدخال قيم غير صحيحة لـ Precision:
     - Precision: "-1" (قيمة سالبة)
     - Precision: "10" (قيمة كبيرة جداً)
     - Precision: "abc" (قيمة نصية)
  3. محاولة حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم رفض القيم غير الصحيحة
  - تظهر رسائل خطأ واضحة
  - Precision يجب أن يكون رقم صحيح موجب (0-9)

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-030B: التحقق من صحة Lower Range و Upper Range
- [ ] **الخطوات:**
  1. إنشاء Test Method Component
  2. محاولة إدخال قيم غير صحيحة:
     - Lower Range: "abc" (قيمة نصية)
     - Upper Range: "xyz" (قيمة نصية)
     - Lower Range أكبر من Upper Range (مثلاً: Lower: 100, Upper: 50)
  3. محاولة حفظ

- [ ] **النتيجة المتوقعة:**
  - يتم رفض القيم غير الصحيحة
  - تظهر رسائل خطأ واضحة
  - Lower Range يجب أن يكون أقل من أو يساوي Upper Range
  - القيم يجب أن تكون أرقام صحيحة

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

#### TC-030C: التحقق من تطبيق Precision في Certificate
- [ ] **الخطوات:**
  1. إنشاء Result بنتائج:
     - البروتين: 3.256 (Precision: 2)
     - الدهون: 3.567 (Precision: 2)
  2. تأكيد النتائج وإنشاء Certificate
  3. عرض Certificate

- [ ] **النتيجة المتوقعة:**
  - النتائج في Certificate تظهر بالدقة المحددة
  - البروتين: 3.26
  - الدهون: 3.57
  - Precision مطبق بشكل صحيح

- [ ] **التحقق:**
  - [ ] التحقق من تطبيق Precision في Certificate
  - [ ] التحقق من صحة عرض القيم

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

### المرحلة 11: اختبار التدفق الكامل (End-to-End Testing)

#### TC-031: التدفق الكامل من البداية للنهاية
- [ ] **الخطوات:**
  1. ✅ إنشاء Tenant جديد
  2. ✅ تسجيل الدخول كـ Tenant Admin
  3. ✅ إنشاء Plant و Test Method
  4. ✅ إنشاء Sample
  5. ✅ إنشاء Submission
  6. ✅ تحديث Status باستخدام Barcode
  7. ✅ إدخال النتائج
  8. ✅ مراجعة النتائج
  9. ✅ تأكيد النتائج
  10. ✅ التحقق من إنشاء Certificate

- [ ] **النتيجة المتوقعة:**
  - جميع الخطوات تعمل بنجاح
  - البيانات متسقة في جميع المراحل
  - الحالات تتقدم بشكل صحيح

- [ ] **التحقق:**
  - [ ] التحقق من جميع البيانات في قاعدة البيانات
  - [ ] التحقق من الحالات في كل مرحلة
  - [ ] التحقق من العلاقات بين الجداول

- [ ] **الحالة:** ☐ Pass ☐ Fail ☐ Blocked
- [ ] **ملاحظات:**

---

## 📈 سيناريوهات الاختبار الواقعية (Real-World Test Scenarios)

### سيناريو 1: يوم عمل عادي في المعمل

```
الوقت: 8:00 صباحاً
1. فني المختبر يستلم 3 عينات جديدة
   - عينة حليب رقم 1
   - عينة حليب رقم 2
   - عينة جبن

2. فني المختبر يمسح Barcode لكل عينة
   - SUB-000001 → Status: second_step
   - SUB-000002 → Status: second_step
   - SUB-000003 → Status: second_step

3. فني المختبر يبدأ الاختبارات
   - عينة 1: اختبار كيميائي
   - عينة 2: اختبار كيميائي + ميكروبيولوجي
   - عينة 3: اختبار كيميائي

4. فني المختبر يدخل النتائج
   - عينة 1: جميع النتائج في النطاق
   - عينة 2: نتيجة واحدة خارج النطاق (E. Coli)
   - عينة 3: جميع النتائج في النطاق

5. مدير المختبر يراجع النتائج
   - عينة 1: موافقة
   - عينة 2: يحتاج مراجعة إضافية
   - عينة 3: موافقة

6. مدير المختبر يوافق على النتائج
   - عينة 1: Certificate صادر
   - عينة 2: معلق
   - عينة 3: Certificate صادر
```

**التحقق:**
- [ ] جميع Submissions تم تحديث Status
- [ ] جميع Results تم حفظها بشكل صحيح
- [ ] Certificates تم إنشاؤها للعينات الموافق عليها
- [ ] البيانات متسقة

---

### سيناريو 2: عينة حرجة (Critical Sample)

```
1. إنشاء Submission بـ Priority: "critical"
2. إدخال نتائج تظهر مشكلة خطيرة
   - E. Coli: Present (يجب أن يكون Absent)
   - Status: action_required

3. مدير المختبر يراجع
4. مدير المختبر يرفض النتائج
5. إعادة الاختبار
6. إدخال نتائج جديدة
7. الموافقة على النتائج
```

**التحقق:**
- [ ] Priority يظهر بشكل واضح
- [ ] النتائج الخطيرة يتم تمييزها
- [ ] يمكن رفض وإعادة الاختبار

---

### سيناريو 3: جدولة روتينية

```
1. إنشاء Routine Schedule:
   - Sample: عينة حليب
   - Frequency: Daily
   - Time: 9:00 AM

2. تشغيل Schedule Command يومياً
3. التحقق من إنشاء Submissions تلقائياً
```

**التحقق:**
- [ ] يتم إنشاء Submissions تلقائياً
- [ ] Submission Numbers صحيحة
- [ ] البيانات صحيحة

---

## 🐛 سجل الأخطاء (Bug Log)

| # | Test Case | الوصف | الأولوية | الحالة | الملاحظات |
|---|-----------|--------|----------|--------|------------|
| 1 | TC-XXX | وصف الخطأ | High/Medium/Low | Open/Fixed/Closed | ملاحظات إضافية |

---

## 📊 تقرير النتائج (Test Results Summary)

### إحصائيات الاختبار

```
إجمالي Test Cases: 52
✅ Passed: ___
❌ Failed: ___
⏸️ Blocked: ___
⏳ Not Executed: ___

نسبة النجاح: ___%
```

### النتائج حسب المرحلة

| المرحلة | إجمالي | Passed | Failed | Blocked | النسبة |
|---------|--------|--------|--------|---------|--------|
| System Setup | 3 | | | | ___% |
| Master Data | 9 | | | | ___% |
| Sample Management | 13 | | | | ___% |
| Submission Management | 3 | | | | ___% |
| Result Management | 9 | | | | ___% |
| Certificate Management | 2 | | | | ___% |
| Routine Scheduling | 2 | | | | ___% |
| User Management | 2 | | | | ___% |
| Security Testing | 2 | | | | ___% |
| Validation Testing | 5 | | | | ___% |
| End-to-End Testing | 1 | | | | ___% |

---

## ✅ قائمة التحقق النهائية (Final Checklist)

### الوظائف الأساسية
- [ ] إنشاء Tenant جديد يعمل بشكل صحيح
- [ ] Multi-Tenancy يعزل البيانات بشكل صحيح
- [ ] إنشاء Sample يعمل
- [ ] إنشاء Submission يعمل
- [ ] إدخال النتائج يعمل
- [ ] تأكيد النتائج يعمل
- [ ] إنشاء Certificate تلقائياً يعمل

### الأمان
- [ ] عزل البيانات بين Tenants
- [ ] نظام الصلاحيات يعمل
- [ ] التحقق من الصلاحيات في جميع الصفحات

### الأداء
- [ ] الصفحات تفتح بسرعة معقولة
- [ ] الاستعلامات تعمل بسرعة
- [ ] لا توجد مشاكل في الذاكرة

### تجربة المستخدم
- [ ] الواجهة سهلة الاستخدام
- [ ] الرسائل واضحة
- [ ] الأخطاء مفهومة

---

## 📝 ملاحظات واقتراحات

### الملاحظات:
1. 
2. 
3. 

### الاقتراحات:
1. 
2. 
3. 

---

## ✅ التوقيع والموافقة

**مختبر الاختبار:** _________________  
**التاريخ:** _________________  
**الحالة:** ☐ Approved ☐ Rejected ☐ Needs Revision

---

**ملاحظة:** هذا التقرير قابل للتحديث والتعديل حسب نتائج الاختبار الفعلية.
