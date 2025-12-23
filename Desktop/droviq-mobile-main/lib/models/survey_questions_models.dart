class SurveyQuestionsDto {
  int? id;
  int? parentUserId;
  double? rate;
  String? question;
  String? createDate;
  bool? isActive;
  bool? isDeleted;

  SurveyQuestionsDto({
    this.id,
    this.parentUserId,
    this.rate,
    this.question,
    this.createDate,
    this.isActive,
    this.isDeleted,
  });

  factory SurveyQuestionsDto.fromJson(Map<String, dynamic> json) {
    return SurveyQuestionsDto(
      id: json['id'],
      parentUserId: json['parentUserId'],
      rate: json['rate'],
      question: json['question'],
      createDate: json['createDate'],
      isActive: json['isActive'],
      isDeleted: json['isDeleted'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'parentUserId': parentUserId,
      'rate': rate,
      'question': question,
      'createDate': createDate,
      'isActive': isActive,
      'isDeleted': isDeleted,
    };
  }

  SurveyQuestionsDto copyWith({
    int? id,
    int? parentUserId,
    double? rate,
    String? question,
    String? createDate,
    bool? isActive,
    bool? isDeleted,
  }) {
    return SurveyQuestionsDto(
      id: id ?? this.id,
      parentUserId: parentUserId ?? this.parentUserId,
      question: question ?? this.question,
      rate: rate ?? this.rate,
      createDate: createDate ?? this.createDate,
      isActive: isActive ?? this.isActive,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SurveyQuestionsDto &&
        other.id == id &&
        other.parentUserId == parentUserId &&
        other.rate == rate &&
        other.question == question &&
        other.createDate == createDate &&
        other.isActive == isActive &&
        other.isDeleted == isDeleted;
  }

  @override
  int get hashCode {
    return id.hashCode ^
    parentUserId.hashCode ^
    rate.hashCode ^
    question.hashCode ^
    createDate.hashCode ^
    isActive.hashCode ^
    isDeleted.hashCode;
  }
}
class AddSurveyQuestionsDto {
  String? question;

  AddSurveyQuestionsDto({
    this.question,
  });

  factory AddSurveyQuestionsDto.fromJson(Map<String, dynamic> json) {
    return AddSurveyQuestionsDto(
      question: json['question'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question': question,
    };
  }

  AddSurveyQuestionsDto copyWith({
    String? question,
  }) {
    return AddSurveyQuestionsDto(
      question: question ?? this.question,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AddSurveyQuestionsDto &&
        other.question == question ;
  }

  @override
  int get hashCode {
    return question.hashCode;
  }
}
class EditSurveyQuestionsDto {
  int? id;
  String? question;

  EditSurveyQuestionsDto({
    this.question,
    this.id,
  });

  factory EditSurveyQuestionsDto.fromJson(Map<String, dynamic> json) {
    return EditSurveyQuestionsDto(
      question: json['question'],
      id: json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question': question,
      'id': id,
    };
  }

  EditSurveyQuestionsDto copyWith({
    String? question,
    int? id,
  }) {
    return EditSurveyQuestionsDto(
      question: question ?? this.question,
      id: id ?? this.id,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EditSurveyQuestionsDto &&
        other.question == question &&
        other.id == id ;
  }

  @override
  int get hashCode {
    return question.hashCode;
  }
}


