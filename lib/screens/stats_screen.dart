import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../models/task.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('我的进步'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Consumer<TaskProvider>(
          builder: (context, provider, child) {
            final tasks = provider.tasks;
            final totalMinutes = tasks.fold<int>(
                0, (sum, task) => sum + task.totalMinutes);
            final totalSessions = tasks.fold<int>(
                0, (sum, task) => sum + task.completedSessions);
            final completedTasks =
                tasks.where((task) => task.isCompleted).length;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 总体统计卡片
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          const Text(
                            '累计成就',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildStatColumn(
                                '⏱️',
                                totalMinutes.toString(),
                                '总分钟',
                              ),
                              Container(
                                height: 60,
                                width: 1,
                                color: Colors.grey.withValues(alpha: 0.3),
                              ),
                              _buildStatColumn(
                                '🔥',
                                totalSessions.toString(),
                                '专注次数',
                              ),
                              Container(
                                height: 60,
                                width: 1,
                                color: Colors.grey.withValues(alpha: 0.3),
                              ),
                              _buildStatColumn(
                                '✅',
                                completedTasks.toString(),
                                '已完成',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // 鼓励消息
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Theme.of(context).colorScheme.primaryContainer,
                          Theme.of(context).colorScheme.secondaryContainer,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          '🎉',
                          style: TextStyle(fontSize: 48),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _getEncouragementMessage(totalMinutes),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // 任务列表
                  const Text(
                    '所有任务',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (tasks.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Text(
                          '还没有任务记录',
                          style: TextStyle(
                            color: Colors.black.withValues(alpha: 0.4),
                          ),
                        ),
                      ),
                    )
                  else
                    ...tasks.map((task) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: Text(
                              task.category.emoji,
                              style: const TextStyle(fontSize: 32),
                            ),
                            title: Text(
                              task.title,
                              style: TextStyle(
                                decoration: task.isCompleted
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            subtitle: Text(
                              '${task.totalMinutes} 分钟 · ${task.completedSessions} 次专注',
                            ),
                            trailing: task.isCompleted
                                ? const Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                  )
                                : null,
                          ),
                        )),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatColumn(String emoji, String value, String label) {
    return Column(
      children: [
        Text(
          emoji,
          style: const TextStyle(fontSize: 32),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.black.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }

  String _getEncouragementMessage(int minutes) {
    if (minutes == 0) {
      return '开始你的第一次专注吧！\n每一步都是进步';
    } else if (minutes < 30) {
      return '很好的开始！\n继续保持这个节奏';
    } else if (minutes < 100) {
      return '你已经专注了这么久！\n你比想象中更有毅力';
    } else if (minutes < 300) {
      return '你正在创造属于自己的奇迹！\n坚持就是最大的成功';
    } else {
      return '你已经是专注大师了！\n你的努力不会被辜负';
    }
  }
}
