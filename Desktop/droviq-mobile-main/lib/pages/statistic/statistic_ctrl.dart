import 'package:drov/data/remote/user_dal.dart';
import 'package:drov/models/user_models.dart';
import 'package:drov/pages/widgets/dialogs.dart';
import 'package:get/get.dart';

class StatisticCtrl extends GetxController {
  final isLoading = false.obs;
  final UserDal _userDal = UserDal();
  final RxList<StatisticDTO> allStatistics = <StatisticDTO>[].obs;
  final RxList<UserFeedBackDTO> allFeedbacks = <UserFeedBackDTO>[].obs;
  final Rx<TimeRange> selectedTimeRange = TimeRange.lastWeek.obs;

  // Getter for total count
  int get totalCount {
    return allStatistics.fold(0, (sum, stat) => sum + (stat.count ?? 0));
  }

  // Getter for average rating
  double get averageRating {
    if (allFeedbacks.isEmpty) return 0.0;
    final sum = allFeedbacks.fold(
      0.0,
      (sum, feedback) => sum + (feedback.rate ?? 0),
    );
    return sum / allFeedbacks.length;
  }

  @override
  void onInit() {
    getStatistics();
    super.onInit();
  }

  Future<void> getStatistics() async {
    try {
      isLoading.value = true;
      final response = await _userDal.getAllStatistics(
        startDate: selectedTimeRange.value.startDate,
        endDate: DateTime.now().toIso8601String(),
      );
      if (response.success) {
        allStatistics.value = [
          ...response.data?.socialMediaStatistics ?? [],
          ...response.data?.generalStatistics ?? [],
        ];
        allFeedbacks.value = response.data?.feedbacks ?? [];
      } else {
        showStickySnackBar(
          context: Get.overlayContext ?? Get.context!,
          type: SnackType.error,
          title: 'Failure'.tr,
          subTitle: response.message,
        );
      }
    } catch (e) {
      showStickySnackBar(
        context: Get.overlayContext ?? Get.context!,
        type: SnackType.error,
        title: 'Failure'.tr,
        subTitle: e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void updateSelectedTimeRange(TimeRange newRange) {
    if (selectedTimeRange.value != newRange) {
      selectedTimeRange.value = newRange;
      getStatistics();
    }
  }
}

enum TimeRange { today, lastWeek, lastMonth, lastSixMonth, lastYear, allTime }

extension TimeRangeExtension on TimeRange {
  String get label {
    switch (this) {
      case TimeRange.today:
        return 'today'.tr;
      case TimeRange.lastWeek:
        return 'lastWeek'.tr;
      case TimeRange.lastMonth:
        return 'lastMonth'.tr;
      case TimeRange.lastSixMonth:
        return 'lastSixMonth'.tr;
      case TimeRange.lastYear:
        return 'lastYear'.tr;
      case TimeRange.allTime:
        return 'allTime'.tr;
    }
  }
}

extension GetSartDateExtension on TimeRange {
  String get startDate {
    switch (this) {
      case TimeRange.today:
        return DateTime.now().toIso8601String();
      case TimeRange.lastWeek:
        return DateTime.now().subtract(Duration(days: 7)).toIso8601String();
      case TimeRange.lastMonth:
        return DateTime(
          DateTime.now().year,
          DateTime.now().month - 1,
          DateTime.now().day,
        ).toIso8601String();
      case TimeRange.lastSixMonth:
        return DateTime(
          DateTime.now().year,
          DateTime.now().month - 6,
          DateTime.now().day,
        ).toIso8601String();
      case TimeRange.lastYear:
        return DateTime(
          DateTime.now().year - 1,
          DateTime.now().month,
          DateTime.now().day,
        ).toIso8601String();
      case TimeRange.allTime:
        return DateTime(
          DateTime.now().year - 10,
          DateTime.now().month,
          DateTime.now().day,
        ).toIso8601String();
    }
  }
}
