import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';
import 'package:health/feature/others/presentation/views/other_view.dart';

class AboutCommunity extends StatelessWidget {
  const AboutCommunity({super.key});
  static const String routeName = 'about-community';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: const Text('حول المجتمع'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacementNamed(
              context,
              OtherView.routeName,
            );
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              'سيشل هو تطبيق مبتكر مصمم لتبسيط عملية حجز المواعيد الطبية، مما يوفر للمرضى طريقة سهلة وسريعة لحجز مواعيدهم مع الأطباء والمراكز الطبية في أي وقت ومن أي مكان.\n\n'
              'مميزات التطبيق:\n'
              '✅ حجز سريع وسهل – احجز موعدك بضغطة زر دون الحاجة إلى الانتظار الطويل أو الاتصال الهاتفي.\n'
              '✅ إدارة المواعيد – تابع مواعيدك، قم بتعديلها أو إلغائها بكل سهولة عبر التطبيق.\n'
              '✅ تنبيهات وإشعارات – احصل على تذكيرات تلقائية لمواعيدك لتجنب نسيانها.\n'
              '✅ دعم متعدد العيادات – إمكانية الحجز في العديد من المستشفيات والمراكز الطبية المختلفة.\n'
              '✅ واجهة بسيطة وسلسة – تجربة استخدام مريحة تناسب جميع الفئات.\n\n'
              '💙 سيشل – لأن راحتك تبدأ من حجز موعدك بكل سهولة!',
              style: TextStyle(
                fontSize: 18,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.start,
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
