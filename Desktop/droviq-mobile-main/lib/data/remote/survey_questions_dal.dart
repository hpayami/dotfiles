import 'package:drov/models/survey_questions_models.dart';
import 'package:get/get.dart';
import 'package:drov/data/remote/base_dal.dart';
import 'package:drov/models/base_response.dart';


class SurveyQuestionsDal {
  final ApiService _apiService = Get.find<ApiService>();

  Future<APIBaseResponse<List<SurveyQuestionsDto>>> getAllSurveyQuestions() async {
    return _apiService.get<List<SurveyQuestionsDto>>(
      endpoint: '/SurveyQuestions/getall',
      fromJson: (data) => (data as List).map((item) => SurveyQuestionsDto.fromJson(item)).toList(),
    );
  }
  Future<APIBaseResponse> addSurveyQuestions(AddSurveyQuestionsDto body) async {
    return _apiService.post(
      endpoint: '/SurveyQuestions',
      body: body.toJson(),
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse> updateSurveyQuestions(EditSurveyQuestionsDto body) async {
    return _apiService.put(
      endpoint: '/SurveyQuestions',
      body: body.toJson(),
      fromJson: (data) => data,
    );
  }
  Future<APIBaseResponse> deleteSurveyQuestions({required int id}) async {
    return _apiService.deleteWithBody(
      endpoint: '/SurveyQuestions',
      body: {
        'id': id,
      },
      fromJson: (data) => data,
    );
  }
}