class ProjectModel {
  final String? id;
  final String? name;
  final String? shortDescriptionEn;
  final String? shortDescriptionAr;
  final String? longDescriptionEn;
  final String? longDescriptionAr;
  final List<String>? images;
  final String? appStoreLink;
  final String? playStoreLink;
  final bool? featured;
  final bool? published;
  final int? sortOrder;
  final String? createdAt;
  final String? updatedAt;

  ProjectModel({
    this.id,
    this.name,
    this.shortDescriptionEn,
    this.shortDescriptionAr,
    this.longDescriptionEn,
    this.longDescriptionAr,
    this.images,
    this.appStoreLink,
    this.playStoreLink,
    this.featured,
    this.published,
    this.sortOrder,
    this.createdAt,
    this.updatedAt,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'],
      name: json['name'],
      shortDescriptionEn: json['short_description_en'],
      shortDescriptionAr: json['short_description_ar'],
      longDescriptionEn: json['long_description_en'],
      longDescriptionAr: json['long_description_ar'],
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      appStoreLink: json['app_store_link'],
      playStoreLink: json['play_store_link'],
      featured: json['featured'],
      published: json['published'],
      sortOrder: json['sort_order'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class SkillModel {
  final String? id;
  final String? name;
  final String? category;
  final int? proficiency;
  final String? icon;
  final int? sortOrder;

  SkillModel({
    this.id,
    this.name,
    this.category,
    this.proficiency,
    this.icon,
    this.sortOrder,
  });

  factory SkillModel.fromJson(Map<String, dynamic> json) {
    return SkillModel(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      proficiency: json['proficiency'],
      icon: json['icon'],
      sortOrder: json['sort_order'],
    );
  }
}

class StatModel {
  final String? id;
  final String? labelEn;
  final String? labelAr;
  final dynamic value;
  final String? suffix;
  final String? icon;
  final int? sortOrder;

  StatModel({
    this.id,
    this.labelEn,
    this.labelAr,
    this.value,
    this.suffix,
    this.icon,
    this.sortOrder,
  });

  factory StatModel.fromJson(Map<String, dynamic> json) {
    return StatModel(
      id: json['id'],
      labelEn: json['label_en'],
      labelAr: json['label_ar'],
      value: json['value'],
      suffix: json['suffix'],
      icon: json['icon'],
      sortOrder: json['sort_order'],
    );
  }
}

class ExperienceModel {
  final String? id;
  final String? jobTitle;
  final String? company;
  final String? periodStart;
  final String? periodEnd;
  final List<String>? responsibilities;
  final int? sortOrder;

  ExperienceModel({
    this.id,
    this.jobTitle,
    this.company,
    this.periodStart,
    this.periodEnd,
    this.responsibilities,
    this.sortOrder,
  });

  factory ExperienceModel.fromJson(Map<String, dynamic> json) {
    return ExperienceModel(
      id: json['id'],
      jobTitle: json['job_title'],
      company: json['company'],
      periodStart: json['period_start'],
      periodEnd: json['period_end'],
      responsibilities: json['responsibilities'] != null
          ? List<String>.from(json['responsibilities'])
          : null,
      sortOrder: json['sort_order'],
    );
  }
}

class PersonalInfoModel {
  final String? id;
  final String? bioEn;
  final String? bioAr;
  final String? email;
  final String? phone;
  final String? location;
  final String? education;

  PersonalInfoModel({
    this.id,
    this.bioEn,
    this.bioAr,
    this.email,
    this.phone,
    this.location,
    this.education,
  });

  factory PersonalInfoModel.fromJson(Map<String, dynamic> json) {
    return PersonalInfoModel(
      id: json['id'],
      bioEn: json['bio_en'],
      bioAr: json['bio_ar'],
      email: json['email'],
      phone: json['phone'],
      location: json['location'],
      education: json['education'],
    );
  }
}
