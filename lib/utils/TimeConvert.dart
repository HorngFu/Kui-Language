import 'package:flutter/cupertino.dart';
import '../res/constant/String Constant.dart';
import '../res/style/text_style.dart';

class TimeConvert{
  String date;
  String startTime;
  String endTime;
  String schDate = '';
  DateTime dateTimeStart = DateTime.now();
  DateTime dateTimeEnd = DateTime.now();

  TimeConvert(this.date,this.startTime,this.endTime){
    schDate = date.replaceFirstMapped('00:00:00.000', (match) => '');
    dateTimeStart = DateTime.parse('$schDate$startTime');
    dateTimeEnd = DateTime.parse('$schDate$endTime');
  }

  List<String> getDateString(){
    return date.split(' ');
  }

  getDateTimeStart(){
    return dateTimeStart ;
  }

  getDateTimeEnd(){
    return dateTimeEnd ;
  }

  String scheduleDate(){
    String value = '${dateTimeStart.day} ${AppString.monthName[dateTimeStart.month]}';
    return value;
  }

  Widget status(){

    final duration = dateTimeStart.difference(DateTime.now()) ;
    final durationEnd = dateTimeEnd.difference(dateTimeStart) ;

      if( duration.inMinutes > 0 && duration.inMinutes <= 15 ){
        return Text('ជិតប្រជុំ',style: StyleText.statusTrue,);
      }else if(duration.inMinutes < - durationEnd.inMinutes){
        return Text('ប្រជុំរួច',style: StyleText.statusComplete,);
      }else if(duration.inMinutes <= 0 ){
        return Text('កំពុងប្រជុំ',style: StyleText.statusTrue,);
      }else if(duration.inMinutes > 0){
        return Text('មិនទាន់ប្រជុំ',style: StyleText.statusFalse,);
      }


    return Text('',style: StyleText.statusFalse,);


  }

  String scheduleStartTime(){
    String value = "${(dateTimeStart.hour > 12 ? dateTimeStart.hour - 12 : dateTimeStart.hour).abs()}:${dateTimeStart.minute} ${dateTimeStart.hour >= 12 ? "រសៀល" : "ព្រឹក"}";
    return value;
  }

  String scheduleEndTime(){
    String value = "${(dateTimeEnd.hour > 12 ? dateTimeEnd.hour - 12 : dateTimeEnd.hour).abs()}:${dateTimeEnd.minute} ${dateTimeEnd.hour >= 12 ? "រសៀល" : "ព្រឹក"}";
    return value;
  }

}