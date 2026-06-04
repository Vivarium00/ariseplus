import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/goals_provider.dart';
import '../widgets/goal_card.dart';

class GoalsScreen extends StatelessWidget {
  const GoalsScreen({super.key});
  @override Widget build(BuildContext context) {
    final p = context.watch<GoalsProvider>();
    return SafeArea(child:Column(children:[
      Padding(padding:const EdgeInsets.fromLTRB(20,16,20,0),
        child:Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children:[
          Text('Mis objetivos', style:Theme.of(context).textTheme.headlineLarge),
          IconButton(onPressed:()=>_add(context),
              icon:const Icon(Icons.add_circle, color:AppTheme.primary, size:28)),
        ]),
      ),
      Expanded(child:ListView(padding:const EdgeInsets.symmetric(horizontal:20), children:[
        const SizedBox(height:8),
        ...p.activeGoals.map((g)=>GoalCard(goal:g,
          onUpdateProgress:(v)=>p.updateProgress(g.id,v),
          onDelete:()=>p.deleteGoal(g.id))),
        if(p.completedGoals.isNotEmpty)...[
          Padding(padding:const EdgeInsets.symmetric(vertical:12),
            child:Text('Completados', style:Theme.of(context).textTheme.titleMedium)),
          ...p.completedGoals.map((g)=>GoalCard(goal:g, isCompleted:true)),
        ],
        const SizedBox(height:80),
      ])),
    ]));
  }
  void _add(BuildContext context) {
    final titleCtrl = TextEditingController();
    showModalBottomSheet(context:context, backgroundColor:AppTheme.card, isScrollControlled:true,
      shape:const RoundedRectangleBorder(borderRadius:BorderRadius.vertical(top:Radius.circular(20))),
      builder:(ctx)=>Padding(
        padding:EdgeInsets.only(bottom:MediaQuery.of(ctx).viewInsets.bottom+20,left:20,right:20,top:20),
        child:Column(mainAxisSize:MainAxisSize.min, children:[
          Text('Nueva meta', style:Theme.of(ctx).textTheme.titleLarge),
          const SizedBox(height:14),
          TextField(controller:titleCtrl, autofocus:true,
              decoration:const InputDecoration(labelText:'Título', prefixIcon:Icon(Icons.flag_outlined))),
          const SizedBox(height:16),
          SizedBox(width:double.infinity,
            child:ElevatedButton(
              onPressed:(){if(titleCtrl.text.trim().isNotEmpty){
                context.read<GoalsProvider>().addGoal(titleCtrl.text.trim(),'','Personal',null);
                Navigator.pop(ctx);}},
              child:const Text('Agregar meta'),
            )),
        ]),
      ),
    );
  }
}


