import 'package:flutter/material.dart';
import 'quest_model.dart';
import 'quest_widget.dart';

class QuestListWidget extends StatelessWidget {
  final List<QuestModel> quests; 

  const QuestListWidget({
    super.key,
    required this.quests,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: quests.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        return QuestWidget(quest: quests[index]); 
      },
    );
  }
}