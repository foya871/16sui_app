import 'dart:async';

/// 一个用于管理和操作多个定时器的工具类。
/// 使用单例模式，确保整个应用中只有一个定时器管理器实例。
class TimerUtils {
  static TimerUtils? _instance; // 私有静态实例
  final Map<String, Timer> _timers; // 存储所有定时器的映射

  // 私有构造函数
  TimerUtils._internal() : _timers = {};

  /// 获取单例实例的公共静态方法。
  static TimerUtils get instance {
    _instance ??= TimerUtils._internal();
    return _instance!;
  }

  /// 开始一个定时器，提供定时任务的标识符、间隔时间、总时间、计时器回调和完成回调。
  ///
  /// [taskId]：定时任务的唯一标识符。
  /// [intervalSeconds]：定时器触发的间隔时间（秒），如果未提供 [intervalDuration]，则使用此参数。
  /// [intervalDuration]：定时器触发的间隔时间（以 Duration 表示），优先级高于 [intervalSeconds]。
  /// [totalSeconds]：定时器总运行时间（秒），如果为空则持续运行。
  /// [onTimerTick]：定时器每次触发时的回调函数，接收当前时间（正计时为已过时间，倒计时为剩余时间）。
  /// [onTimerFinish]：定时器完成或取消时的回调函数。
  /// [startImmediately]：是否立即触发第一次回调。
  /// [isCountdown]：如果为 true，则返回倒计时（剩余时间），否则返回正计时（已过时间）。
  /// [resetIfExists]：如果定时器ID已存在，是否重置定时器（即停止当前定时器并重新创建）。
  ///
  /// 注意：
  /// - 必须提供 [intervalSeconds] 或 [intervalDuration] 之一，且间隔时间必须为正值。
  /// - 如果同时提供 [intervalSeconds] 和 [intervalDuration]，则优先使用 [intervalDuration]。
  /// - [totalSeconds] 必须为正值（如果提供）。
  Timer? startTimer({
    required String taskId,
    int? intervalSeconds,
    Duration? intervalDuration,
    int? totalSeconds,
    Function(int elapsedOrRemainingSeconds)? onTimerTick,
    Function()? onTimerFinish,
    bool startImmediately = false,
    bool isCountdown = false,
    bool resetIfExists = false,
  }) {
    // 验证输入参数
    if (intervalDuration == null && intervalSeconds == null) {
      throw ArgumentError('必须提供 intervalSeconds 或 intervalDuration 之一。');
    }
    if (intervalSeconds != null && intervalSeconds <= 0) {
      throw ArgumentError('intervalSeconds 必须为正整数。');
    }
    if (intervalDuration != null && intervalDuration <= Duration.zero) {
      throw ArgumentError('intervalDuration 必须为正时间间隔。');
    }
    if (totalSeconds != null && totalSeconds <= 0) {
      throw ArgumentError('totalSeconds 必须为正整数。');
    }

    // 如果已存在同ID的定时器，根据 resetIfExists 处理
    if (_timers.containsKey(taskId)) {
      if (!resetIfExists) {
        throw TimerAlreadyExistsException(taskId);
      } else {
        cancelTimer(taskId);
      }
    }

    // 确定定时器间隔，优先使用 intervalDuration
    final Duration effectiveInterval =
        intervalDuration ?? Duration(seconds: intervalSeconds!);

    // 将 totalSeconds 转换为 Duration，便于倒计时逻辑
    final Duration? totalDuration =
        totalSeconds != null ? Duration(seconds: totalSeconds) : null;

    int elapsedSeconds = 0; // 正计时：已过时间
    Duration remainingDuration = totalDuration ?? Duration.zero; // 倒计时：剩余时间

    // 如果 startImmediately 为 true，立即执行一次回调
    if (startImmediately) {
      if (isCountdown) {
        onTimerTick?.call(totalSeconds ?? 0); // 返回初始剩余时间
      } else {
        onTimerTick?.call(elapsedSeconds); // 返回初始已过时间
      }
    }

    // 创建并存储定时器
    _timers[taskId] = Timer.periodic(effectiveInterval, (Timer timer) {
      if (isCountdown) {
        // 倒计时模式
        remainingDuration -= effectiveInterval;
        remainingDuration = remainingDuration < Duration.zero
            ? Duration.zero
            : remainingDuration;
        final remainingSeconds = remainingDuration.inSeconds;
        onTimerTick?.call(remainingSeconds); // 返回剩余时间（秒）

        // 如果倒计时结束
        if (remainingDuration <= Duration.zero) {
          cancelTimer(taskId);
          onTimerFinish?.call();
        }
      } else {
        // 正计时模式
        elapsedSeconds += effectiveInterval.inSeconds;
        onTimerTick?.call(elapsedSeconds); // 返回已过时间（秒）

        // 如果达到总时间
        if (totalDuration != null &&
            Duration(seconds: elapsedSeconds) >= totalDuration) {
          cancelTimer(taskId);
          onTimerFinish?.call();
        }
      }
    });

    return _timers[taskId]; // 返回创建的定时器
  }

  /// 取消特定ID的定时器。
  void cancelTimer(String taskId) {
    _timers[taskId]?.cancel();
    _timers.remove(taskId);
  }

  /// 取消所有正在运行的定时器。
  void cancelAllTimers() {
    _timers.values.forEach((timer) => timer.cancel());
    _timers.clear();
  }
}

/// 自定义异常，用于处理定时器已存在的情况。
class TimerAlreadyExistsException implements Exception {
  final String taskId;

  TimerAlreadyExistsException(this.taskId);

  @override
  String toString() => 'ID为 $taskId 的定时器已存在。';
}
