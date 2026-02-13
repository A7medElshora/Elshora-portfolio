# 📘 Portfolio API Documentation

## Base URL

```
https://qmnyqhorbbhptswuopeh.supabase.co/functions/v1/portfolio-api
```

---

## 🔑 Headers (مطلوبة لجميع الطلبات)

```dart
final headers = {
  'Content-Type': 'application/json',
};
```

> ⚠️ لا تحتاج إلى مفتاح API أو توكن مصادقة — جميع الـ Endpoints عامة (Public).

---

## 📡 Endpoints

### 1. `GET /projects` — جلب المشاريع

**الوصف:** يرجع قائمة بجميع المشاريع المنشورة (`published = true`)، مرتبة حسب `sort_order`.

**الرابط الكامل:**
```
GET https://qmnyqhorbbhptswuopeh.supabase.co/functions/v1/portfolio-api/projects
```

**مثال الاستجابة:**
```json
[
  {
    "id": "uuid",
    "name": "اسم المشروع",
    "short_description_en": "Short description in English",
    "short_description_ar": "وصف قصير بالعربي",
    "long_description_en": "Detailed description in English",
    "long_description_ar": "وصف تفصيلي بالعربي",
    "images": ["https://...image1.png", "https://...image2.png"],
    "app_store_link": "https://apps.apple.com/...",
    "play_store_link": "https://play.google.com/...",
    "featured": true,
    "published": true,
    "sort_order": 1,
    "created_at": "2026-02-11T10:00:00Z",
    "updated_at": "2026-02-11T10:00:00Z"
  }
]
```

**استخدامه في Flutter:**
```dart
final response = await http.get(
  Uri.parse('$baseUrl/projects'),
);
final List<dynamic> projects = jsonDecode(response.body);
```

---

### 2. `GET /skills` — جلب المهارات

**الوصف:** يرجع جميع المهارات مرتبة حسب `category` ثم `sort_order`.

**الرابط الكامل:**
```
GET https://qmnyqhorbbhptswuopeh.supabase.co/functions/v1/portfolio-api/skills
```

**مثال الاستجابة:**
```json
[
  {
    "id": "uuid",
    "name": "Flutter",
    "category": "Mobile",
    "proficiency": 90,
    "icon": "smartphone",
    "sort_order": 1,
    "created_at": "2026-02-11T10:00:00Z"
  }
]
```

**استخدامه في Flutter:**
```dart
final response = await http.get(
  Uri.parse('$baseUrl/skills'),
);
final List<dynamic> skills = jsonDecode(response.body);
```

---

### 3. `GET /stats` — جلب الإحصائيات

**الوصف:** يرجع جميع الإحصائيات مرتبة حسب `sort_order`.

**الرابط الكامل:**
```
GET https://qmnyqhorbbhptswuopeh.supabase.co/functions/v1/portfolio-api/stats
```

**مثال الاستجابة:**
```json
[
  {
    "id": "uuid",
    "label_en": "Projects Completed",
    "label_ar": "مشاريع مكتملة",
    "value": 13,
    "suffix": "+",
    "icon": "briefcase",
    "sort_order": 1,
    "created_at": "2026-02-11T10:00:00Z"
  }
]
```

**استخدامه في Flutter:**
```dart
final response = await http.get(
  Uri.parse('$baseUrl/stats'),
);
final List<dynamic> stats = jsonDecode(response.body);
```

---

### 4. `GET /experience` — جلب الخبرات العملية

**الوصف:** يرجع جميع سجلات الخبرة مرتبة حسب `sort_order`.

**الرابط الكامل:**
```
GET https://qmnyqhorbbhptswuopeh.supabase.co/functions/v1/portfolio-api/experience
```

**مثال الاستجابة:**
```json
[
  {
    "id": "uuid",
    "job_title": "Flutter Developer",
    "company": "شركة ABC",
    "period_start": "2023",
    "period_end": "2025",
    "responsibilities": [
      "تطوير تطبيقات الموبايل",
      "إدارة قواعد البيانات"
    ],
    "sort_order": 1,
    "created_at": "2026-02-11T10:00:00Z"
  }
]
```

**استخدامه في Flutter:**
```dart
final response = await http.get(
  Uri.parse('$baseUrl/experience'),
);
final List<dynamic> experience = jsonDecode(response.body);
```

---

### 5. `GET /personal-info` — جلب المعلومات الشخصية

**الوصف:** يرجع سجل واحد يحتوي على المعلومات الشخصية.

**الرابط الكامل:**
```
GET https://qmnyqhorbbhptswuopeh.supabase.co/functions/v1/portfolio-api/personal-info
```

**مثال الاستجابة:**
```json
{
  "id": "uuid",
  "bio_en": "I'm a Flutter developer...",
  "bio_ar": "أنا مطور فلاتر...",
  "email": "me@example.com",
  "phone": "+966...",
  "location": "Riyadh, Saudi Arabia",
  "education": "Bachelor in Computer Science",
  "updated_at": "2026-02-11T10:00:00Z"
}
```

**استخدامه في Flutter:**
```dart
final response = await http.get(
  Uri.parse('$baseUrl/personal-info'),
);
final Map<String, dynamic> info = jsonDecode(response.body);
```

---

## 🚀 مثال كامل في Flutter (ApiService)

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
      'https://qmnyqhorbbhptswuopeh.supabase.co/functions/v1/portfolio-api';

  static Future<List<dynamic>> getProjects() async {
    final response = await http.get(Uri.parse('$baseUrl/projects'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to load projects');
  }

  static Future<List<dynamic>> getSkills() async {
    final response = await http.get(Uri.parse('$baseUrl/skills'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to load skills');
  }

  static Future<List<dynamic>> getStats() async {
    final response = await http.get(Uri.parse('$baseUrl/stats'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to load stats');
  }

  static Future<List<dynamic>> getExperience() async {
    final response = await http.get(Uri.parse('$baseUrl/experience'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to load experience');
  }

  static Future<Map<String, dynamic>> getPersonalInfo() async {
    final response = await http.get(Uri.parse('$baseUrl/personal-info'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Failed to load personal info');
  }
}
```

---

## 📝 ملاحظات مهمة

| النقطة | التفاصيل |
|--------|----------|
| **المصادقة** | غير مطلوبة — جميع الـ Endpoints عامة |
| **HTTP Method** | جميعها `GET` فقط |
| **صيغة البيانات** | `JSON` |
| **الترتيب** | البيانات مرتبة تلقائياً حسب `sort_order` |
| **اللغات** | الحقول تدعم الإنجليزية والعربية (`_en` / `_ar`) |
| **الصور** | روابط مباشرة لملفات مخزنة في Storage |
