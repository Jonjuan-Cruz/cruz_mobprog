import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_info.dart' as notif;



class NotificationData {
  const NotificationData(
    this.name,
    this.post,
    this.description,
    this.type,
    this.time, {
    this.unread = false,
    this.avatar,
  });

  final String name;
  final String post;
  final String description;
  final notif.NotificationType type;
  final String time;
  final bool unread;
  final String? avatar;
}

const _like = notif.NotificationType.like;
const _comment = notif.NotificationType.comment;
const _share = notif.NotificationType.share;

const List<NotificationData> _notifications = [
  NotificationData('Juan Tamad', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-like ng post mo:', _like, '5 minuto ang nakalipas', unread: true),
  NotificationData('Aling Nena Sari-Sari', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-comment: "Utang mo pa yung suka, iho."', _comment, '12 minuto ang nakalipas', unread: true),
  NotificationData('Pedro Penduko Jr.', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-share ng post mo:', _share, '30 minuto ang nakalipas', unread: true),
  NotificationData('Ate Gigi Chismosa', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-comment: "Sino to? Charot. Kamusta rin!"', _comment, '1 oras ang nakalipas', unread: true),
  NotificationData('Boy Pogi Tricycle', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-like ng post mo:', _like, '2 oras ang nakalipas', unread: true),
  NotificationData('Lola Remedios Online', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-comment: "Apo, sino ka ulit?"', _comment, '3 oras ang nakalipas'),
  NotificationData('Bebang Kape', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-like ng post mo:', _like, '5 oras ang nakalipas'),
  NotificationData('Dok Hugot', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-comment: "Mas mabilis pa sa reply ng crush mo."', _comment, '6 oras ang nakalipas'),
  NotificationData('Mang Kanor Lugawan', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-share ng post mo:', _share, 'Kahapon'),
  NotificationData('Juan Tamad', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-comment: "Mamaya ko na i-like, pagod ako."', _comment, 'Kahapon'),
  NotificationData('Aling Nena Sari-Sari', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-like ng post mo:', _like, 'Kahapon'),
  NotificationData('Pedro Penduko Jr.', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-comment: "Libre mo naman ako ng pamasko."', _comment, '2 araw ang nakalipas'),
  NotificationData('Ate Gigi Chismosa', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-share ng post mo:', _share, '2 araw ang nakalipas'),
  NotificationData('Boy Pogi Tricycle', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-like ng post mo:', _like, '3 araw ang nakalipas'),
  NotificationData('Lola Remedios Online', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-comment: "Mag-ingat ka palagi, apo. Kumain ka na ba?"', _comment, '3 araw ang nakalipas'),
  NotificationData('Bebang Kape', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-share ng post mo:', _share, '4 araw ang nakalipas'),
  NotificationData('Dok Hugot', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-like ng post mo:', _like, '4 araw ang nakalipas'),
  NotificationData('Mang Kanor Lugawan', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-comment: "Kain tayo, libre itlog!"', _comment, '5 araw ang nakalipas'),
  NotificationData('Juan Tamad', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-like ng post mo:', _like, '6 araw ang nakalipas'),
  NotificationData('Aling Nena Sari-Sari', 'Kamusta! Ako lang ba, o ang bilis ng December?', 'ay nag-share ng post mo:', _share, '1 linggo ang nakalipas'),
];

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});


  static final int _firstRead = _notifications.indexWhere((n) => !n.unread);

  Widget _sectionLabel(String text) {
    return Padding(
      padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 6.h),
      child: CustomText(
        text: text,
        fontSize: 17,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
  
    final int total = _notifications.length + 3;
    return Container(
      color: AppColors.white,
      child: ListView.builder(
        itemCount: total,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 0),
              child: const CustomText(
                text: 'Notifications',
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            );
          }
          if (index == 1) return _sectionLabel('Bago');
          if (index < 2 + _firstRead) {
            return _row(_notifications[index - 2]);
          }
          if (index == 2 + _firstRead) return _sectionLabel('Mas Maaga');
          return _row(_notifications[index - 3]);
        },
      ),
    );
  }

  Widget _row(NotificationData item) {
    return notif.Notification(
      name: item.name,
      post: item.post,
      description: item.description,
      type: item.type,
      time: item.time,
      unread: item.unread,
      avatar: item.avatar,
    );
  }
}
