import 'dart:ui';
import 'package:inview_notifier_list/inview_notifier_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yousube7/models.dart';
import 'package:video_player/video_player.dart';
import 'package:yousube7/pages/MainScreen.dart';
import 'dart:async';
import 'package:yousube7/widgets/ItemVideo2.dart';
import 'package:yousube7/pages/FullVideoScreen.dart';


class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key, required this.video , required this.videos});
  final Video video;
  final List<Video> videos;
  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late VideoPlayerController? _controller1;
  bool _initialized = false;
  Timer? _stopTimer;
  bool tap = false;
  void initState(){
    super.initState();
    _controller1 = VideoPlayerController.networkUrl(Uri.parse(widget.video.file))
    ..initialize().then((_){
      if(mounted)setState(() => _initialized = true);
    });
    _controller1!.play();
  }
  void _tapped(){
    _stopTimer?.cancel();
    setState(() => tap = true);
    _stopTimer = Timer(Duration(seconds: 5), (){
      setState(() => tap = false);
    });
  }
  void tensecondBack ()async{
    final currentPosition = await _controller1!.position;
    if(currentPosition != 0){
      final duration = Duration(seconds: 10);
      var newPosition = currentPosition! - duration;
      if(newPosition < Duration.zero){
        newPosition = Duration.zero;
      }
      _controller1!.seekTo(newPosition);
      setState(() => (
        tap = false
      ));
    }
  }
  void tensecondGo ()async{
    final currentPosition = await _controller1!.position;
    if(currentPosition != 0){
      final duration = Duration(seconds: 10);
      var newPosition = currentPosition! + duration;
      if(newPosition > _controller1!.value.duration){
        newPosition = _controller1!.value.duration;
      }
      _controller1!.seekTo(newPosition);
      setState(() => (
        tap = false
      ));
    }
  }
  String formatDuration (Duration duration){
    String twoDigits(int n) => n.toString().padLeft(2,'0');
    final twoDigitMinutes = duration.inMinutes.remainder(60);
    final twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    if(duration.inHours > 0){
      return '${duration.inHours}:${twoDigitMinutes}:${twoDigitSeconds}';
    }
    return '${twoDigitMinutes}:${twoDigitSeconds}';
  }
  void dispose(){
    _stopTimer?.cancel();
    _controller1!.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1.4,
              child: _initialized
                ? InkWell(
                  onTap: _tapped,
                  child: AspectRatio(
                      aspectRatio: 1.4,
                      child: Stack(
                        children: [
                          VideoPlayer(_controller1!),
                          GestureDetector(
                            onDoubleTap: tensecondBack,
                            child: Container(
                              width: double.infinity,
                              height: double.infinity,
                              margin: EdgeInsets.only(top: 5.h , bottom: 5.h , left: 0.w , right: MediaQuery.of(context).size.width * 0.60),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.transparent
                                )
                              ),
                            ),
                          ),
                          GestureDetector(
                            onDoubleTap: tensecondGo,
                            child: Container(
                              width: double.infinity,
                              height: double.infinity,
                              margin: EdgeInsets.only(top: 5.h , bottom: 5.h , right: 0.w , left: MediaQuery.of(context).size.width * 0.60),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: Colors.transparent
                                  )
                              ),
                            ),
                          ),
                          if(tap)Align(
                            alignment: Alignment.topLeft,
                            child: Padding(
                              padding: EdgeInsets.only(left: 5.w , top: 5.h),
                              child: InkWell(
                                onTap: (){
                                  Navigator.push(context, MaterialPageRoute(builder:(context) => MainScreen()));
                                },
                                child: Icon(
                                  Icons.keyboard_arrow_down_outlined,
                                  color: Colors.white,
                                  size: 30.sp,
                                ),
                              ),
                            ),
                          ),
                          if(tap)Align(
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    borderRadius: BorderRadius.circular(20.r)
                                  ),
                                  child: InkWell(
                                    onTap: tensecondBack,
                                    child: Icon(
                                      Icons.skip_previous,
                                      color: Colors.white,
                                      size: 22.sp,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 25.w,),
                                Container(
                                  padding: EdgeInsets.all(13),
                                  decoration: BoxDecoration(
                                      color: Colors.black54,
                                      borderRadius: BorderRadius.circular(35.r)
                                  ),
                                  child: InkWell(
                                    onTap: (){
                                      setState(() {
                                        _controller1!.value.isPlaying
                                            ? _controller1!.pause()
                                            : _controller1!.play();

                                      });
                                    },
                                    child: Icon(
                                      _controller1!.value.isPlaying ? Icons.pause : Icons.play_arrow,
                                      color: Colors.white,
                                      size: 35.sp,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 25.w,),
                                Container(
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                      color: Colors.black54,
                                      borderRadius: BorderRadius.circular(20.r)
                                  ),
                                  child: InkWell(
                                    onTap: tensecondGo,
                                    child: Icon(
                                      Icons.skip_next,
                                      color: Colors.white,
                                      size: 22.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if(tap)Align(
                            alignment: Alignment.bottomLeft,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(bottom: 10.h, left: 10.w),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 5.w , vertical: 3.h),
                                    decoration: BoxDecoration(
                                        color: Colors.black54,
                                        borderRadius: BorderRadius.circular(10.r)
                                    ),
                                    child: Row(
                                      children: [
                                        ValueListenableBuilder<VideoPlayerValue>(
                                            valueListenable: _controller1!,
                                            builder: (context , value , child){
                                              return Text(
                                                formatDuration(_controller1!.value.position), style: TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 11.sp,
                                              ),
                                              );
                                            }),
                                        Text(
                                          ' / ' + formatDuration(_controller1!.value.duration) , style: TextStyle(
                                          color: Colors.white60,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 11.sp,
                                        ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(child: SizedBox()),
                                Padding(
                                  padding: EdgeInsets.only(right: 10.w , bottom: 5.h),
                                  child: InkWell(
                                    onTap: () async{
                                      _stopTimer!.cancel();
                                      await Navigator.of(context).push(
                                        MaterialPageRoute(builder: (context) => FullVideoScreen(
                                          controller : _controller1,
                                          video : widget.video,
                                        ))
                                      );
                                    },
                                    child: Icon(
                                      Icons.fit_screen_outlined,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if(tap)Align(
                            alignment: Alignment.bottomLeft,
                            child: VideoProgressIndicator(
                              _controller1!,
                              allowScrubbing: true,
                              colors: VideoProgressColors(
                                backgroundColor: Color(0xFF3C3A3A),
                                bufferedColor: Colors.grey,
                                playedColor: Colors.red,
                              ),
                            ),
                          ),
                        ],
                      ),
                  ),
                )
                : Center(child: CircularProgressIndicator())
            ),
            SizedBox(height: 7.h,),
            Padding(
              padding: EdgeInsets.only(left: 15.w , right: 15.w),
              child: Text(
                '${widget.video.title}', style: TextStyle(
                  color: Colors.white,
                  fontSize: 17.sp,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
                textAlign: TextAlign.start,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(height: 5.h,),
            Padding(
              padding: EdgeInsets.only(left: 15.w , right: 20.w),
              child: Row(
                children: [
                  Text('${widget.video.views} görenler  Goýulan senesi: ${widget.video.upload_at.substring(0, widget.video.upload_at.length -17)}  ' , style: TextStyle(
                    color: Colors.white60,
                    fontSize: 11.sp,
                  ),),
                  Text('Ýene' , style: TextStyle(
                    color: Colors.white,
                    fontSize: 11.sp,
                  ),)
                ],
              ),
            ),
            SizedBox(height: 5.h,),
            Padding(
              padding: EdgeInsets.only(left: 15.w, right: 15.w ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(widget.video.thumbnail),
                    radius: 20.r,
                  ),
                  SizedBox(width: 15.w,),
                  Text('${widget.video.user}' , style: TextStyle(
                    color: Colors.white,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                  ),),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15.r)
                    ),
                    child: Text(
                      'Ýazylmak', style: TextStyle(
                        color: Colors.black,
                    ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.h,),
            Expanded(
              child: InViewNotifierList(
                isInViewPortCondition:(double deltaTop , double deltaBottom , double viewPortDimension){
                  return deltaTop < (0.5 * viewPortDimension) && deltaBottom > (0.5 * viewPortDimension);
                },
                itemCount: widget.videos.length,
                builder: (BuildContext context , int index){
                  final video = widget.videos[index];
                  if(video.id != widget.video.id)return InViewNotifierWidget(
                      id: '$index',
                      builder: (BuildContext context , bool isInView , Widget? child){
                        return ItemVideo2(
                          video : video,
                          play : isInView,
                          videos : widget.videos,
                        );
                      }
                  );
                  else return SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}