import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/habits_provider.dart';
import '../widgets/habit_tile.dart';

class HabitsScreen extends StatelessWidget {
  const HabitsScreen({super.key});
  @override Widget build(BuildContext context) {
    final p = context.watch<HabitsProvider>();
    return SafeArea(child:Column(children:[
      Padding(padding:const EdgeInsets.fromLTRB(20,16,20,0),
        child:Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children:[
          Text('Mis hábitos', style:Theme.of(context).textTheme.headlineLarge),
          IconButton(onPressed:()=>_add(context),
              icon:const Icon(Icons.add_circle, color:AppTheme.primary, size:28)),
        ]),
      ),
      Padding(padding:const EdgeInsets.symmetric(horizontal:20,vertical:10),
        child:Row(children:[
          _Chip(label:'Hoy', value:'${p.todayCompleted}/${p.habits.length}', color:AppTheme.accent),
          const SizedBox(width:10),
          _Chip(label:'Racha', value:'${p.totalStreak} días', color:AppTheme.coral),
        ]),
      ),
      Expanded(child:p.habits.isEmpty
        ? Center(child:Column(mainAxisAlignment:MainAxisAlignment.center, children:[
            const Icon(Icons.add_task, size:64, color:AppTheme.textMuted),
            const SizedBox(height:12),
            Text('Agrega tu primer hábito', style:Theme.of(context).textTheme.titleMedium),
          ]))
        : ListView.builder(
            padding:const EdgeInsets.symmetric(horizontal:20),
            itemCount:p.habits.length,
            itemBuilder:(_,i){ final h=p.habits[i]; return HabitTile(
              habit:h, showStreak:true,
              onToggle:()=>p.toggleHabit(h.id),
              onDelete:()=>p.deleteHabit(h.id),
            );}),
      ),
    ]));
  }
  void _add(BuildContext context) {
    final ctrl = TextEditingController();
    showModalBottomSheet(context:context, backgroundColor:AppTheme.card, isScrollControlled:true,
      shape:const RoundedRectangleBorder(borderRadius:BorderRadius.vertical(top:Radius.circular(20))),
      builder:(ctx)=>Padding(
        padding:EdgeInsets.only(bottom:MediaQuery.of(ctx).viewInsets.bottom+20,left:20,right:20,top:20),
        child:Column(mainAxisSize:MainAxisSize.min, children:[
          Text('Nuevo hábito', style:Theme.of(ctx).textTheme.titleLarge),
          const SizedBox(height:14),
          TextField(controller:ctrl, autofocus:true,
              decoration:const InputDecoration(labelText:'Nombre del hábito', prefixIcon:Icon(Icons.edit_outlined))),
          const SizedBox(height:16),
          SizedBox(width:double.infinity,
            child:ElevatedButton(
              onPressed:(){ if(ctrl.text.trim().isNotEmpty){
                context.read<HabitsProvider>().addHabit(ctrl.text.trim(),'âœ“','#7F77DD','General');
                Navigator.pop(ctx); }},
              child:const Text('Agregar'),
            )),
        ]),
      ),
    );
  }
}
class _Chip extends StatelessWidget {
  final String label, value; final Color color;
  const _Chip({required this.label, required this.value, required this.color});
  @override Widget build(BuildContext context) => Container(
    padding:const EdgeInsets.symmetric(horizontal:14,vertical:8),
    decoration:BoxDecoration(color:color.withValues(alpha: 0.12), borderRadius:BorderRadius.circular(20),
        border:Border.all(color:color.withValues(alpha: 0.3))),
    child:Row(children:[
      Text('$label: ', style:TextStyle(color:color.withValues(alpha: 0.8), fontSize:13)),
      Text(value, style:TextStyle(color:color, fontWeight:FontWeight.w600, fontSize:13)),
    ]),
  );
}


