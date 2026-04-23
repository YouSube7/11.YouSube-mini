import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yousube7/api_service.dart';
import 'package:yousube7/models.dart';
import 'package:inview_notifier_list/inview_notifier_list.dart';
import 'package:yousube7/widgets/ItemVideo.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Color(0xFF121212),
        scrolledUnderElevation: 0.0,
        title: Column(
          children: [
            SizedBox(height: 5.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('You' , style: TextStyle(
                  color: Colors.yellowAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 20.sp,
                ),),
                Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(11.r),
                  ),
                  child: Text('Sube' , style: TextStyle(
                    color: Colors.yellowAccent,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),),
                ),
              ],
            ),
            SizedBox(height: 15.h,),
          ],
        ),
        automaticallyImplyLeading: false,
      ),
      body: FutureBuilder<List<Video>>(
        future: ApiService.fetchVideos(),
        builder: (context , snapshot){
          if(snapshot.connectionState == ConnectionState.waiting){
            return const Center(child: CircularProgressIndicator(),);
          }
          else if(snapshot.hasError){
            return Center(child: Text('Error : ${snapshot.error}'),);
          }
          else {
            final data = snapshot.data!;
            return InViewNotifierList(
              isInViewPortCondition: (double deltaTop , double deltaBottom , double viewPortDimension){
                return deltaTop < (0.5 * viewPortDimension)  && deltaTop >= 0;
              },
              itemCount: data.length,
              builder: (BuildContext context , int index){
                final video = data[index];
                return InViewNotifierWidget(
                  id: '$index',
                  builder: (BuildContext context , bool isInView , Widget? child){
                    return ItemVideo(
                      video: video,
                      play: isInView,
                      videos: data,
                    );
                  }
                );
              },
            );
          }
        }
      ),
      bottomNavigationBar: Container(
        width: double.infinity,
        height: 60.h,
        decoration: BoxDecoration(
            color: Color(0xFF121212),
            boxShadow: [
            BoxShadow(
              color: Colors.grey,
              spreadRadius: 1,
              blurRadius: 1.5,
              offset: Offset(0,0)
            )
          ]
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.home,
                    color: Colors.white,
                  ),
                  Text('Esasy' , style: TextStyle(
                    color: Colors.white,
                  ),)
                ],
              ),
            )),
            Expanded(child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.video_collection_outlined,
                    color: Colors.white,
                  ),
                  Text('Shorts' , style: TextStyle(
                    color: Colors.white,
                  ),)
                ],
              ),
            ),),
            Container(
              padding: EdgeInsets.symmetric(vertical: 7.h ,horizontal: 7.w ),
              decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(20.r)
              ),
              child: Icon(Icons.add , color: Colors.white,),
            ),
            Expanded(child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.subscriptions_outlined , color: Colors.white,),
                  Text('Kanallar', style: TextStyle(color: Colors.white),)
                ],
              ),
            )),
            Expanded(child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 5.w , vertical: 1.h),
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10.r)
                    ),
                    child: Text('H' , style: TextStyle(color: Colors.white),),
                  ),
                  Text('Siz' , style: TextStyle(color: Colors.white),)
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
