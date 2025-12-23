import 'package:drov/models/user_models.dart';
import 'package:drov/pages/statistic/statistic_ctrl.dart';
import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:drov/utils/config/extension/font_extension.dart';
import 'package:drov/utils/config/extension/layout_extension.dart';
import 'package:drov/utils/lottie_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';

class StatisticPage extends GetView<StatisticCtrl> {
  const StatisticPage({super.key});

  Future<dynamic> _showFeedbacksModal(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      enableDrag: true,
      showDragHandle: true,
      isDismissible: true,
      isScrollControlled: true,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height - context.h(128),
      ),
      builder: (context) => Padding(
        padding: MediaQuery.of(context).viewInsets,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            top: context.h(12),
            left: context.w(24),
            right: context.w(24),
            bottom: context.h(32),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Feedbacks'.tr,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: context.fs(16),
                  fontFamily: context.inter,
                  fontWeight: FontWeight.w600,
                  height: 1.70,
                ),
              ),
              SizedBox(height: context.h(24)),
              ...List.generate(controller.allFeedbacks.length, (index) {
                var feedback = controller.allFeedbacks[index];
                return Container(
                  margin: EdgeInsets.only(bottom: context.h(12)),
                  padding: EdgeInsets.all(context.w(16)),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F8F8),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${index + 1}.',
                        style: TextStyle(
                          fontSize: context.fs(16),
                          fontWeight: FontWeight.w600,
                          color: context.yellow,
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: context.w(12),
                          ),
                          child: Text(
                            feedback.userFeedback ?? '',
                            style: TextStyle(
                              fontSize: context.fs(15),
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.w(12),
                          vertical: context.h(6),
                        ),
                        decoration: BoxDecoration(
                          color: context.yellow.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          feedback.rate?.toString() ?? '0',
                          style: TextStyle(
                            color: context.yellow,
                            fontSize: context.fs(16),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top,
              bottom: context.h(16),
            ),
            decoration: BoxDecoration(color: context.yellow),
            child: Stack(
              children: [
                Positioned(
                  left: context.w(16),
                  top: context.h(16),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Get.back(),
                  ),
                ),
                Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: context.h(16)),
                    child: Text(
                      'statistic'.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: context.fs(16),
                        fontFamily: context.inter,
                        fontWeight: FontWeight.w500,
                        height: 1.70,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Time Range Filter
          TimeRangeFilterButtons(controller: controller),
          // Content
          Expanded(
            child: Obx(
              () => controller.isLoading.value
                  ? Center(
                      child: CircularProgressIndicator(color: context.yellow),
                    )
                  : controller.allStatistics.isEmpty
                  ? Center(
                      child: Padding(
                        padding: EdgeInsets.all(context.w(32)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            LottieHelper.emptyAnimation(size: 200),
                            SizedBox(height: context.h(32)),
                            Text(
                              'statisticsPageEmptyMessage'.tr,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: context.poppins,
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                                fontSize: context.fs(20),
                              ),
                            ),
                            SizedBox(height: context.h(12)),
                            Text(
                              'statistics.no_data'.tr,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: context.roboto,
                                color: context.textSecondary,
                                fontSize: context.fs(14),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : SingleChildScrollView(
                      padding: EdgeInsets.all(context.w(24)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Summary Card
                          _buildSummaryCard(context, controller),
                          SizedBox(height: context.h(24)),
                          // Bar Chart
                          _buildBarChartCard(context, controller),
                          SizedBox(height: context.h(24)),
                          // Pie Chart
                          _buildPieChartCard(context, controller),
                          SizedBox(height: context.h(24)),
                          // Statistics Cards
                          Text(
                            'statistic'.tr,
                            style: TextStyle(
                              fontFamily: context.poppins,
                              color: Colors.black,
                              fontWeight: FontWeight.w700,
                              fontSize: context.fs(18),
                            ),
                          ),
                          SizedBox(height: context.h(12)),
                          ...controller.allStatistics.map((statistic) {
                            final isRateUs = statistic.title == 'RateUs';
                            return Padding(
                              padding: EdgeInsets.only(bottom: context.h(12)),
                              child: _buildStatisticCard(
                                context,
                                statistic,
                                onTap: isRateUs
                                    ? () => _showFeedbacksModal(context)
                                    : null,
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context, StatisticCtrl controller) {
    final totalCount = controller.totalCount;
    final averageRating = controller.averageRating;
    final feedbackCount = controller.allFeedbacks.length;

    return Container(
      padding: EdgeInsets.all(context.w(20)),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(context.w(12)),
                decoration: BoxDecoration(
                  color: context.yellow.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.bar_chart_rounded,
                  color: context.yellow,
                  size: context.w(28),
                ),
              ),
              SizedBox(width: context.w(12)),
              Text(
                'statistic'.tr,
                style: TextStyle(
                  fontFamily: context.inter,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: context.fs(20),
                ),
              ),
            ],
          ),
          SizedBox(height: context.h(24)),
          Row(
            children: [
              Expanded(
                child: _buildSummaryItem(
                  context,
                  Icons.trending_up_rounded,
                  'statisticPageClickCount'.tr,
                  totalCount.toString(),
                ),
              ),
              Container(
                width: 1,
                height: context.h(50),
                color: Colors.black.withValues(alpha: 0.1),
              ),
              SizedBox(width: context.w(16)),
              Expanded(
                child: _buildSummaryItem(
                  context,
                  Icons.star_rounded,
                  'RateUs'.tr,
                  averageRating.toStringAsFixed(1),
                ),
              ),
              Container(
                width: 1,
                height: context.h(50),
                color: Colors.black.withValues(alpha: 0.1),
              ),
              SizedBox(width: context.w(16)),
              Expanded(
                child: _buildSummaryItem(
                  context,
                  Icons.comment_rounded,
                  'Feedbacks'.tr,
                  feedbackCount.toString(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: context.yellow, size: context.w(24)),
        SizedBox(height: context.h(8)),
        Text(
          value,
          style: TextStyle(
            fontFamily: context.inter,
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: context.fs(24),
          ),
        ),
        SizedBox(height: context.h(4)),
        Text(
          label,
          style: TextStyle(
            fontFamily: context.inter,
            color: context.textSecondary,
            fontWeight: FontWeight.w400,
            fontSize: context.fs(12),
          ),
        ),
      ],
    );
  }

  Widget _buildBarChartCard(BuildContext context, StatisticCtrl controller) {
    final statistics = controller.allStatistics
        .where((s) => s.title != 'RateUs')
        .toList();

    if (statistics.isEmpty) {
      return const SizedBox.shrink();
    }

    final maxCount =
        statistics
            .map((s) => s.count ?? 0)
            .reduce((a, b) => a > b ? a : b)
            .toDouble() *
        1.2;

    return Container(
      padding: EdgeInsets.all(context.w(20)),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.bar_chart_rounded,
                color: context.yellow,
                size: context.w(24),
              ),
              SizedBox(width: context.w(12)),
              Text(
                'statistic'.tr,
                style: TextStyle(
                  fontFamily: context.inter,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: context.fs(18),
                ),
              ),
            ],
          ),
          SizedBox(height: context.h(24)),
          SizedBox(
            height: context.h(250),
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: maxCount,
                barTouchData: BarTouchData(
                  enabled: true,
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (_) => const Color(0xFFF8F8F8),
                    tooltipRoundedRadius: 8,
                    tooltipPadding: EdgeInsets.all(context.w(8)),
                    tooltipMargin: context.w(8),
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      final statistic = statistics[groupIndex];
                      return BarTooltipItem(
                        '${statistic.title?.tr ?? ''}\n${rod.toY.toInt()}',
                        TextStyle(
                          fontFamily: context.inter,
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: context.fs(12),
                        ),
                      );
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index >= 0 && index < statistics.length) {
                          final title = statistics[index].title?.tr ?? '';
                          return Padding(
                            padding: EdgeInsets.only(top: context.h(8)),
                            child: Text(
                              title.length > 10
                                  ? '${title.substring(0, 10)}...'
                                  : title,
                              style: TextStyle(
                                fontFamily: context.inter,
                                color: context.textSecondary,
                                fontSize: context.fs(10),
                                fontWeight: FontWeight.w400,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          );
                        }
                        return const Text('');
                      },
                      reservedSize: context.h(50),
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: context.w(50),
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: TextStyle(
                            fontFamily: context.inter,
                            color: context.textSecondary,
                            fontSize: context.fs(10),
                            fontWeight: FontWeight.w400,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border(
                    bottom: BorderSide(
                      color: context.textSecondary.withValues(alpha: 0.2),
                      width: 1,
                    ),
                    left: BorderSide(
                      color: context.textSecondary.withValues(alpha: 0.2),
                      width: 1,
                    ),
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: maxCount > 0 ? maxCount / 5 : 1,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: context.textSecondary.withValues(alpha: 0.1),
                      strokeWidth: 1,
                    );
                  },
                ),
                barGroups: statistics.asMap().entries.map((entry) {
                  final index = entry.key;
                  final statistic = entry.value;
                  final colors = [
                    context.yellow,
                    context.yellow.withValues(alpha: 0.8),
                    context.yellow.withValues(alpha: 0.6),
                    context.yellow.withValues(alpha: 0.4),
                  ];
                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: (statistic.count ?? 0).toDouble(),
                        color: colors[index % colors.length],
                        width: context.w(20),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPieChartCard(BuildContext context, StatisticCtrl controller) {
    final statistics = controller.allStatistics
        .where((s) => s.title != 'RateUs')
        .toList();

    if (statistics.isEmpty) {
      return const SizedBox.shrink();
    }

    final total = statistics.fold<int>(
      0,
      (sum, stat) => sum + (stat.count ?? 0),
    );

    if (total == 0) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: EdgeInsets.all(context.w(20)),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.pie_chart_rounded,
                color: context.yellow,
                size: context.w(24),
              ),
              SizedBox(width: context.w(12)),
              Text(
                'statistic'.tr,
                style: TextStyle(
                  fontFamily: context.inter,
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: context.fs(18),
                ),
              ),
            ],
          ),
          SizedBox(height: context.h(24)),
          Row(
            children: [
              SizedBox(
                width: context.w(200),
                height: context.h(200),
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: context.w(50),
                    sections: statistics.asMap().entries.map((entry) {
                      final index = entry.key;
                      final statistic = entry.value;
                      final percentage = ((statistic.count ?? 0) / total * 100);
                      final colors = [
                        context.yellow,
                        context.yellow.withValues(alpha: 0.8),
                        context.yellow.withValues(alpha: 0.6),
                        context.yellow.withValues(alpha: 0.4),
                        context.yellow.withValues(alpha: 0.3),
                      ];
                      return PieChartSectionData(
                        value: (statistic.count ?? 0).toDouble(),
                        title: '${percentage.toStringAsFixed(0)}%',
                        color: colors[index % colors.length],
                        radius: context.w(60),
                        titleStyle: TextStyle(
                          fontFamily: context.inter,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: context.fs(12),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              SizedBox(width: context.w(16)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: statistics.asMap().entries.map((entry) {
                    final index = entry.key;
                    final statistic = entry.value;
                    final percentage = ((statistic.count ?? 0) / total * 100);
                    final colors = [
                      context.yellow,
                      context.yellow.withValues(alpha: 0.8),
                      context.yellow.withValues(alpha: 0.6),
                      context.yellow.withValues(alpha: 0.4),
                      context.yellow.withValues(alpha: 0.3),
                    ];
                    return Padding(
                      padding: EdgeInsets.only(bottom: context.h(12)),
                      child: Row(
                        children: [
                          Container(
                            width: context.w(12),
                            height: context.h(12),
                            decoration: BoxDecoration(
                              color: colors[index % colors.length],
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: context.w(8)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  statistic.title?.tr ?? '',
                                  style: TextStyle(
                                    fontFamily: context.inter,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                    fontSize: context.fs(12),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  '${statistic.count ?? 0} (${percentage.toStringAsFixed(1)}%)',
                                  style: TextStyle(
                                    fontFamily: context.inter,
                                    color: context.textSecondary,
                                    fontSize: context.fs(10),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticCard(
    BuildContext context,
    StatisticDTO statistic, {
    VoidCallback? onTap,
  }) {
    final isRateUs = statistic.title == 'RateUs';
    final totalCount = controller.totalCount;
    final percentage = totalCount > 0
        ? ((statistic.count ?? 0) / totalCount * 100)
        : 0.0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(context.w(16)),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F8F8),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isRateUs
                ? context.yellow.withValues(alpha: 0.5)
                : context.yellow.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: context.w(48),
              height: context.w(48),
              decoration: BoxDecoration(
                color: context.yellow.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                isRateUs ? Icons.star_rounded : Icons.analytics_rounded,
                color: context.yellow,
                size: context.w(24),
              ),
            ),
            SizedBox(width: context.w(16)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    statistic.title?.tr ?? 'Unknown'.tr,
                    style: TextStyle(
                      fontFamily: context.inter,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: context.fs(16),
                    ),
                  ),
                  SizedBox(height: context.h(4)),
                  Row(
                    children: [
                      Text(
                        '${statistic.count ?? 0}',
                        style: TextStyle(
                          fontFamily: context.inter,
                          color: context.yellow,
                          fontWeight: FontWeight.w600,
                          fontSize: context.fs(20),
                        ),
                      ),
                      SizedBox(width: context.w(8)),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.w(8),
                          vertical: context.h(4),
                        ),
                        decoration: BoxDecoration(
                          color: context.yellow.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${percentage.toStringAsFixed(1)}%',
                          style: TextStyle(
                            fontFamily: context.inter,
                            color: context.yellow,
                            fontWeight: FontWeight.w600,
                            fontSize: context.fs(11),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (isRateUs)
              Icon(
                Icons.chevron_right,
                color: context.yellow,
                size: context.w(24),
              ),
          ],
        ),
      ),
    );
  }
}

class TimeRangeFilterButtons extends StatelessWidget {
  final StatisticCtrl controller;

  const TimeRangeFilterButtons({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: context.h(70),
        padding: EdgeInsets.symmetric(
          horizontal: context.w(24),
          vertical: context.h(8),
        ),
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: TimeRange.values.map((range) {
            final isActive = controller.selectedTimeRange.value == range;
            return Padding(
              padding: EdgeInsets.only(right: context.w(8)),
              child: GestureDetector(
                onTap: () => controller.updateSelectedTimeRange(range),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.w(16),
                    vertical: context.h(8),
                  ),
                  decoration: BoxDecoration(
                    color: isActive ? context.yellow : const Color(0xFFF8F8F8),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isActive
                          ? context.yellow
                          : context.yellow.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    range.label,
                    style: TextStyle(
                      fontFamily: context.inter,
                      color: isActive ? Colors.white : Colors.black,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                      fontSize: context.fs(14),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
