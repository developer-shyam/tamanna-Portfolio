import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const Portfolio());
class Portfolio extends StatefulWidget {
  const Portfolio({super.key});
  @override State<Portfolio> createState()=>_PortfolioState();
}
class _PortfolioState extends State<Portfolio>{
 bool dark=true;
 final sections=List.generate(5, (_) => GlobalKey());
 final projects = const [
 ['01 / ENTERPRISE RETAIL','Love In Store – V2','AI-enabled field force and retail execution platform serving 10,000+ users, 95+ brands and 650+ cities. Integrated face and object detection for attendance and shelf audits, with offline-first synchronization for remote locations. Resume-reported impact: 80% reduction in manual attendance errors.','Kotlin • TensorFlow Lite • YOLOv8 • Offline sync','https://play.google.com/store/apps/details?id=lisv2.loveinstore.com'],
 ['02 / SMART COMMUNICATION','Geniechat','Custom Android keyboard for AI-powered replies, scheduled messages and recurring or snoozable reminders across Messenger, Instagram and text messaging. Designed to make everyday communication more convenient.','Android • Custom keyboard • AI replies','https://play.google.com/store/apps/details?id=com.app.geniechat'],
 ['03 / SOCIAL PLATFORM','Ellitefishin','Community-focused mobile experience for fishing enthusiasts to discover fishing locations, publish catches and share sport-related content.','Android • Social experience • Content sharing','https://play.google.com/store/apps/details?id=com.app.elitefishin'],
 ['04 / SERVICE BOOKING','Avorra','Mobile appointment booking application for an online salon business, designed around a convenient digital booking experience.','Android • Appointment booking','']
 ];
 void go(int i){final c=sections[i].currentContext;if(c!=null) Scrollable.ensureVisible(c,duration:const Duration(milliseconds:550),curve:Curves.easeInOut);}
 @override Widget build(BuildContext context)=>MaterialApp(debugShowCheckedModeBanner:false,title:'Tamanna Dhingra | Android Engineer',theme:ThemeData(useMaterial3:true,colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xff7965e8),brightness:dark?Brightness.dark:Brightness.light)),home:Builder(builder:(context){
 final colors=Theme.of(context).colorScheme;
 return Scaffold(appBar:AppBar(title:const Text('TD.  /  PORTFOLIO',style:TextStyle(fontWeight:FontWeight.w800,letterSpacing:1)),actions:[if(MediaQuery.sizeOf(context).width>720) for(final e in ['Home','Projects','Experience','Skills','Contact'].asMap().entries) TextButton(onPressed:()=>go(e.key),child:Text(e.value)),IconButton(tooltip:'Toggle theme',onPressed:()=>setState(()=>dark=!dark),icon:Icon(dark?Icons.light_mode:Icons.dark_mode))]),body:SingleChildScrollView(child:Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:1120),child:Padding(padding:const EdgeInsets.symmetric(horizontal:24,vertical:32),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Container(key:sections[0],width:double.infinity,padding:const EdgeInsets.all(32),decoration:BoxDecoration(borderRadius:BorderRadius.circular(28),gradient:LinearGradient(colors:[colors.primaryContainer,colors.surfaceContainerHigh])),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Text('ANDROID DEVELOPER  /  MOBILE ENGINEER',style:TextStyle(color:colors.primary,fontWeight:FontWeight.bold,letterSpacing:2)),
 const SizedBox(height:24),Text('Hi, I’m Tamanna Dhingra.',style:TextStyle(fontSize:MediaQuery.sizeOf(context).width>720?64:38,fontWeight:FontWeight.w800,height:1.05)),
 const SizedBox(height:20),const Text('Building intelligent, reliable mobile experiences with Kotlin, Jetpack Compose and on-device AI.',style:TextStyle(fontSize:22,height:1.5)),
 const SizedBox(height:20),const Text('Android engineer with 4+ years of experience in enterprise applications, clean architecture, offline-first systems and cross-functional product delivery.'),
 const SizedBox(height:24),Wrap(spacing:12,runSpacing:12,children:[FilledButton(onPressed:()=>go(1),child:const Text('Explore projects')),OutlinedButton(onPressed:()=>go(4),child:const Text('Get in touch'))]) ])),
 const SizedBox(height:24),Wrap(spacing:12,runSpacing:12,children:[for(final s in ['4+ years of experience','4 featured projects','10K+ LIS users','95+ LIS brands']) Chip(label:Text(s))]),
 heading(sections[1],'01 / SELECTED WORK','Featured projects'),
 LayoutBuilder(builder:(context,c)=>Wrap(spacing:16,runSpacing:16,children:[for(final p in projects) SizedBox(width:c.maxWidth>700?(c.maxWidth-16)/2:c.maxWidth,child:Card(child:Padding(padding:const EdgeInsets.all(24),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(p[0],style:TextStyle(color:colors.primary,fontWeight:FontWeight.bold)),const SizedBox(height:16),Text(p[1],style:const TextStyle(fontSize:28,fontWeight:FontWeight.bold)),const SizedBox(height:12),Text(p[2],style:const TextStyle(height:1.6)),const SizedBox(height:16),Text(p[3],style:TextStyle(color:colors.primary)),if(p[4].isNotEmpty) ...[const SizedBox(height:16),OutlinedButton(onPressed:()=>launchUrl(Uri.parse(p[4])),child:const Text('View on Google Play'))]]))))])),
 heading(sections[2],'02 / CAREER','Professional experience'),
 experience('BYLD Group · Gurugram','Android Developer | Nov 2023 – Present (as listed in resume)','Migrated XML screens to Jetpack Compose, integrated Firebase Crashlytics and YOLOv8 via TensorFlow Lite, collaborated with product and QA teams, and mentored junior developers.'),
 experience('Techangouts · Mohali','Android Developer | Apr 2022 – Oct 2023','Delivered production Android applications, integrated Firebase, notifications, subscriptions and maps, and supported releases and team training.'),
 experience('smartData Enterprises · Mohali','Android Developer Intern | Jun 2021 – Jan 2022','Built native Android applications and tested fixes before final review.'),
 heading(sections[3],'03 / TOOLKIT','Technical expertise'),
 for(final s in const [['Languages','Kotlin, Java, Coroutines, Flow, StateFlow'],['UI & architecture','Jetpack Compose, Material 3, MVVM, Clean Architecture, ViewModel'],['Data & networking','Room, DataStore, Retrofit, OkHttp, REST APIs, WebSockets'],['AI & reliability','ML Kit, TensorFlow Lite, YOLOv8, Firebase Crashlytics, FCM'],['Engineering','Android Keystore, GitHub, Jira, Agile, debugging']]) experience(s[0],'',s[1]),
 const SizedBox(height:24),const Text('Education',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold)),experience('MCA · Punjabi University, Patiala','2018 – 2020','Computer Applications'),experience('BCA · DAV College, Abohar','2015 – 2018','Computer Applications'),
 const SizedBox(height:24),const Text('Certifications',style:TextStyle(fontSize:26,fontWeight:FontWeight.bold)),const Text('Android Development (Udemy) · Art of Communication · Social Work · Scholarship (Mahindra Tech)'),
 heading(sections[4],'04 / CONTACT','Let’s build something meaningful.'),
 const Text('Based in Abohar, Punjab, India. Open to conversations about Android engineering and mobile product development.'),
 const SizedBox(height:48),const Text('© Tamanna Dhingra · Built with Flutter Web'),const SizedBox(height:32)
 ]))))));})); 
 Widget heading(Key key,String label,String title)=>Padding(key:key,padding:const EdgeInsets.only(top:56,bottom:24),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(label,style:const TextStyle(letterSpacing:2,fontWeight:FontWeight.w600)),const SizedBox(height:8),Text(title,style:const TextStyle(fontSize:36,fontWeight:FontWeight.w800))]));
 Widget experience(String title,String subtitle,String body)=>Card(child:Padding(padding:const EdgeInsets.all(22),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontSize:22,fontWeight:FontWeight.bold)),if(subtitle.isNotEmpty) Text(subtitle),const SizedBox(height:8),Text(body,style:const TextStyle(height:1.6))])));
}
