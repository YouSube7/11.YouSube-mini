import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import 'package:yousube7/models.dart';
import 'dart:async';

class FullVideoScreen extends StatefulWidget {
  const FullVideoScreen({super.key , required this.controller ,required this.video});
  final VideoPlayerController? controller;
  final Video video;

  @override
  State<FullVideoScreen> createState() => _FullVideoScreenState();
}

class _FullVideoScreenState extends State<FullVideoScreen> {
  bool tap= false;
  Timer? _stopTimer;
  void initState(){
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }
  void _exitFullScreen() async{
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp
    ]);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual , overlays: SystemUiOverlay.values);
    await Future.delayed(Duration(milliseconds: 300));
    if(mounted){
      Navigator.of(context).pop();
    }
  }
  void _tapped (){
    _stopTimer?.cancel();
    setState(() => tap = true);
    _stopTimer = Timer(Duration(seconds: 5) , (){
      setState(() => tap = false);
    });
  }
  void tensecondBack() async{
    final currentPosition = await widget.controller!.position;
    if(currentPosition != 0){
      const tenseconds = Duration(seconds: 10);
      var NewPosition = currentPosition! - tenseconds;
      if(NewPosition <= Duration.zero){
        NewPosition = Duration.zero;
      }
      widget.controller!.seekTo(NewPosition);
      setState(() {
        tap = false;
      });
    }
  }
  void tensecondGo() async{
    final currentPosition = await widget.controller!.position;
    if(currentPosition != 0){
      const tenseconds = Duration(seconds: 10);
      var NewPosition = currentPosition! + tenseconds;
      if(NewPosition >= widget.controller!.value.duration){
        NewPosition = widget.controller!.value.duration;
      }
      widget.controller!.seekTo(NewPosition);
      setState(() {
        tap = false;
      });
    }
  }
  String formatDuration (Duration duration){
    String twoDigits (int n) => n.toString().padLeft(2 , '0');
    final twoDigitMinutes = duration.inMinutes.remainder(60);
    final twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    if(duration.inHours > 0){
      return '${duration.inHours}:${twoDigitMinutes}:${twoDigitSeconds}';
    }
    return '${twoDigitMinutes}:${twoDigitSeconds}';
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: _tapped,
        child: Stack(
          children: [
            AspectRatio(
              aspectRatio: MediaQuery.of(context).size.width / MediaQuery.of(context).size.height,
              child: VideoPlayer(widget.controller!),
            ),
            GestureDetector(
              onDoubleTap: tensecondBack,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                margin: EdgeInsets.only(top: 5.h , bottom: 15.h , left: 0 , right: MediaQuery.of(context).size.width * 0.60),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  border: Border.all(
                    color: Colors.transparent,
                  ),
                ),
              ),
            ),
            GestureDetector(
              onDoubleTap: tensecondGo,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                margin: EdgeInsets.only(top: 5.h , bottom: 15.h , right: 0 , left: MediaQuery.of(context).size.width * 0.60),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  border: Border.all(
                    color: Colors.transparent,
                  ),
                ),
              ),
            ),
            if(tap == true)Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: EdgeInsets.only(top: 10.h , left: 15.w , right: 15.w),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(widget.video.title, style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if(tap == true)Align(
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(13),
                    decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(40.r)
                    ),
                    child: InkWell(
                      onTap: tensecondBack,
                      child: Icon(
                        Icons.skip_previous,
                        color: Colors.white,
                        size: 25.sp,
                      ),
                    ),
                  ),
                  SizedBox(width: 25.w,),
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(55.r)
                    ),
                    child: InkWell(
                      onTap: (){
                        setState(() {
                          widget.controller!.value.isPlaying
                              ?  widget.controller!.pause()
                              : widget.controller!.play();

                        });
                      },
                      child: Icon(
                        widget.controller!.value.isPlaying ? Icons.pause : Icons.play_arrow,
                        color: Colors.white,
                        size: 35.sp,
                      ),
                    ),
                  ),
                  SizedBox(width: 25.w,),
                  Container(
                    padding: EdgeInsets.all(13),
                    decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(40.r)
                    ),
                    child: InkWell(
                      onTap: tensecondGo,
                      child: Icon(
                        Icons.skip_next,
                        color: Colors.white,
                        size: 25.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if(tap == true)Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: EdgeInsets.only(bottom: 20.h , left: 5.w , right: 5.w),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 3.h , horizontal: 5.w),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(15.r)
                      ),
                      child: Row(
                        children: [
                          ValueListenableBuilder<VideoPlayerValue>(
                            valueListenable: widget.controller!,
                            builder: (context , value , child) {
                              return Text(
                                formatDuration(value.position), style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                ),
                              );
                            },
                          ),
                          Text(
                            ' / ${formatDuration(widget.controller!.value.duration)}' , style: TextStyle(
                              color: Colors.white60,
                              fontWeight: FontWeight.bold,
                          ),
                          ),
                        ],
                      ),
                    ),
                    Spacer(),
                    InkWell(
                      onTap: _exitFullScreen,
                      child: Icon(
                        Icons.add_to_home_screen_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if(tap == true)Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: VideoProgressIndicator(
                  widget.controller!,
                  allowScrubbing: true,
                  colors: VideoProgressColors(
                    backgroundColor: Color(0xFF3C3A3A),
                    bufferedColor: Colors.grey,
                    playedColor: Colors.red,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
