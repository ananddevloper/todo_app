import 'package:flutter/material.dart';

class Todo extends StatefulWidget {
final String title;
final String dcs; 
    
  const Todo({
    super.key,required this.title,required this.dcs, 
    
    });

  @override
  State<Todo> createState() => _TodoState();
}

class _TodoState extends State<Todo> {

  MaterialColor Color = Colors.red;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: InkWell(
        onTap: () {
          if (Color == Colors.red){
            Color = Colors.green;
          }else{
            Color = Colors.red;
          }
          setState(() {
            
          });
        },
        child: Container(
          width: double.maxFinite,
          decoration: BoxDecoration(color: Color,
          borderRadius: BorderRadius.circular(10),
          
          
          
          ),
          
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.title,style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                Text(widget.dcs),
              ],
            ),
          ),
        ),
      ),
    );
  }
}






