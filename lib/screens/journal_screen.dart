import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../theme/app_theme.dart';
import '../providers/journal_provider.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});
  @override Widget build(BuildContext context) {
    final p = context.watch<JournalProvider>();
    return SafeArea(child:Column(children:[
      Padding(padding:const EdgeInsets.fromLTRB(20,16,20,0),
        child:Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children:[
          Text('Mi diario', style:Theme.of(context).textTheme.headlineLarge),
          IconButton(onPressed:()=>_write(context),
              icon:const Icon(Icons.edit, color:AppTheme.primary, size:26)),
        ]),
      ),
      const SizedBox(height:12),
      Expanded(child:p.entries.isEmpty
        ? Center(child:Column(mainAxisAlignment:MainAxisAlignment.center, children:[
            const Icon(Icons.menu_book_outlined, size:64, color:AppTheme.textMuted),
            const SizedBox(height:12),
            Text('Escribe tu primera entrada', style:Theme.of(context).textTheme.titleMedium),
          ]))
        : ListView.builder(
            padding:const EdgeInsets.symmetric(horizontal:20),
            itemCount:p.entries.length,
            itemBuilder:(_,i){ final e=p.entries[i]; return _EntryCard(entry:e,onDelete:()=>p.deleteEntry(e.id));})
      ),
    ]));
  }
  void _write(BuildContext context) {
    final ctrl = TextEditingController();
    String mood = 'ðŸ˜Š';
    const moods = ['ðŸ˜Š','ðŸ˜”','ðŸ˜¤','ðŸ˜Œ','ðŸ¤©','ðŸ˜´','ðŸ˜°','ðŸ¥°'];
    showModalBottomSheet(context:context, backgroundColor:AppTheme.card, isScrollControlled:true,
      shape:const RoundedRectangleBorder(borderRadius:BorderRadius.vertical(top:Radius.circular(20))),
      builder:(ctx)=>StatefulBuilder(builder:(ctx,set)=>Padding(
        padding:EdgeInsets.only(bottom:MediaQuery.of(ctx).viewInsets.bottom+20,left:20,right:20,top:20),
        child:Column(mainAxisSize:MainAxisSize.min, crossAxisAlignment:CrossAxisAlignment.start, children:[
          Text('Nueva entrada', style:Theme.of(ctx).textTheme.titleLarge),
          const SizedBox(height:14),
          Wrap(spacing:8, children:moods.map((m)=>GestureDetector(
            onTap:()=>set(()=>mood=m),
            child:Container(padding:const EdgeInsets.all(8),
              decoration:BoxDecoration(
                color:mood==m ? AppTheme.primary.withValues(alpha: 0.2) : AppTheme.surface,
                borderRadius:BorderRadius.circular(8),
                border:Border.all(color:mood==m ? AppTheme.primary : Colors.transparent)),
              child:Text(m, style:const TextStyle(fontSize:22))),
          )).toList()),
          const SizedBox(height:14),
          TextField(controller:ctrl, maxLines:5, autofocus:true,
              decoration:const InputDecoration(labelText:'¿Cómo fue tu día?', alignLabelWithHint:true)),
          const SizedBox(height:14),
          SizedBox(width:double.infinity,
            child:ElevatedButton(
              onPressed:(){if(ctrl.text.trim().isNotEmpty){
                context.read<JournalProvider>().addEntry(ctrl.text.trim(),mood,[]);
                Navigator.pop(ctx);}},
              child:const Text('Guardar'),
            )),
        ]),
      )),
    );
  }
}
class _EntryCard extends StatelessWidget {
  final dynamic entry; final VoidCallback onDelete;
  const _EntryCard({required this.entry, required this.onDelete});
  @override Widget build(BuildContext context) => Container(
    margin:const EdgeInsets.only(bottom:12),
    padding:const EdgeInsets.all(16),
    decoration:BoxDecoration(color:AppTheme.card, borderRadius:BorderRadius.circular(16),
        border:Border.all(color:const Color(0xFF2D2D4E))),
    child:Column(crossAxisAlignment:CrossAxisAlignment.start, children:[
      Row(mainAxisAlignment:MainAxisAlignment.spaceBetween, children:[
        Row(children:[
          Text(entry.mood, style:const TextStyle(fontSize:20)),
          const SizedBox(width:8),
          Text(DateFormat('d MMM, HH:mm').format(entry.date),
              style:Theme.of(context).textTheme.bodySmall),
        ]),
        IconButton(icon:const Icon(Icons.delete_outline, size:18, color:AppTheme.textMuted),
            onPressed:onDelete, padding:EdgeInsets.zero, constraints:const BoxConstraints()),
      ]),
      const SizedBox(height:8),
      Text(entry.content, style:Theme.of(context).textTheme.bodyLarge, maxLines:4, overflow:TextOverflow.ellipsis),
    ]),
  );
}



