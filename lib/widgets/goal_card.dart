import 'package:flutter/material.dart';
import '../models/goal.dart';
import '../theme/app_theme.dart';

class GoalCard extends StatelessWidget {
  final Goal goal;
  final Function(double)? onUpdateProgress;
  final VoidCallback? onDelete;
  final bool isCompleted;
  const GoalCard({super.key, required this.goal, this.onUpdateProgress, this.onDelete, this.isCompleted=false});
  @override Widget build(BuildContext context) {
    final color = isCompleted ? AppTheme.accent : AppTheme.primary;
    return Container(
      margin:const EdgeInsets.only(bottom:12),
      padding:const EdgeInsets.all(16),
      decoration:BoxDecoration(color:AppTheme.card, borderRadius:BorderRadius.circular(16),
          border:Border.all(color:const Color(0xFF2D2D4E))),
      child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
        Row(children:[
          Container(padding:const EdgeInsets.symmetric(horizontal:8,vertical:3),
            decoration:BoxDecoration(color:color.withValues(alpha: 0.15), borderRadius:BorderRadius.circular(6)),
            child:Text(goal.category, style:TextStyle(color:color, fontSize:11, fontWeight:FontWeight.w600))),
          const Spacer(),
          if(onDelete!=null)
            IconButton(icon:const Icon(Icons.delete_outline, size:16, color:AppTheme.textMuted),
                onPressed:onDelete, padding:EdgeInsets.zero, constraints:const BoxConstraints()),
        ]),
        const SizedBox(height:8),
        Text(goal.title, style:Theme.of(context).textTheme.titleMedium),
        const SizedBox(height:10),
        ClipRRect(borderRadius:BorderRadius.circular(4),
          child:LinearProgressIndicator(value:goal.progress, backgroundColor:const Color(0xFF2D2D4E),
              valueColor:AlwaysStoppedAnimation<Color>(color), minHeight:8)),
        const SizedBox(height:6),
        Text('${(goal.progress*100).toInt()}% completado',
            style:TextStyle(color:color, fontSize:12, fontWeight:FontWeight.w500)),
        if(onUpdateProgress!=null && !isCompleted)...[
          const SizedBox(height:6),
          SliderTheme(data:SliderTheme.of(context).copyWith(
            trackHeight:2, activeTrackColor:AppTheme.primary,
            inactiveTrackColor:const Color(0xFF2D2D4E), thumbColor:AppTheme.primary,
            thumbShape:const RoundSliderThumbShape(enabledThumbRadius:8),
            overlayShape:const RoundSliderOverlayShape(overlayRadius:16)),
            child:Slider(value:goal.progress, onChanged:onUpdateProgress, min:0, max:1, divisions:100)),
        ],
      ]),
    );
  }
}


