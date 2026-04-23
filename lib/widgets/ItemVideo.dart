import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yousube7/api_service.dart';
import 'package:yousube7/models.dart';
import 'package:video_player/video_player.dart';
import 'dart:async';
import 'package:yousube7/pages/VideoScreen.dart';

class ItemVideo extends StatefulWidget {
  const ItemVideo({super.key,required this.video ,required this.play , required this.videos });
  final Video video;
  final bool play;
  final List<Video> videos;
  @override
  State<ItemVideo> createState() => _ItemVideoState();
}

class _ItemVideoState extends State<ItemVideo> {
  late VideoPlayerController? _controller;
  bool _isInitialized = false;
  Timer? _stopTimer;
  void initState(){
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.video.file))
    ..initialize().then((_){
        if(mounted){
          setState(() => _isInitialized = true);
        }
    });
  }
  void didUpdateWidget (covariant ItemVideo oldWidget){
    super.didUpdateWidget(oldWidget);
    if(widget.play && _isInitialized){
      if(!_controller!.value.isPlaying){
        _controller!.setVolume(0);
        _controller!.play();
        _stopTimer?.cancel();
        _stopTimer = Timer(const Duration(seconds: 15), (){
          if(mounted){
            _controller!.pause();
          }
        });
      }
    }else {
     if(_controller!.value.isPlaying){
       _stopTimer!.cancel();
       _controller!.pause();
     }
    }
  }
  @override
  void dispose() {
    _stopTimer?.cancel();
    _controller!.dispose();
    super.dispose();
  }
  String formatDuration (Duration duration){
    String twoDigits(int n) => n.toString().padLeft(2 , '0');
    final twoDigitMinutes = duration.inMinutes.remainder(60);
    final twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    if(duration.inHours > 0){
      return '${duration.inHours}:${twoDigitMinutes}:${twoDigitSeconds}';
    }
    return '${twoDigitMinutes}:${twoDigitSeconds}';
  }
  int _count = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: (){
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => VideoScreen(
                video: widget.video,
                videos : widget.videos,
              ))
            );
          },
          child: AspectRatio(
            aspectRatio: 16/9,
            child:widget.play && _isInitialized
                ? AspectRatio(
              aspectRatio: 16/9,
              child: Stack(
                children: [
                  VideoPlayer(_controller!),
                  Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: EdgeInsets.only(right: 10.w, top: 7.h),
                      child: InkWell(
                        onTap: (){
                          setState(() {
                            _count ++ ;
                            if(_count %2!=0) {
                              _controller?.setVolume(1);
                            } else _controller?.setVolume(0);
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.all(7),
                          decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(17.r)
                          ),
                          child: Icon(
                            _count%2==0 || _count==0 ? Icons.volume_off_outlined : Icons.volume_up_outlined,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 7.h , right: 10.w),
                      child: Row(
                        children: [
                          Expanded(child: SizedBox()),
                          Container(
                            padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 5.w),
                            decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(7.r)
                            ),
                            child: Text(formatDuration(_controller!.value.duration) , style: TextStyle(
                              color: Colors.white,
                              fontSize: 13.sp,
                            ),),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: VideoProgressIndicator(
                      _controller!,
                      allowScrubbing: false,
                      colors: VideoProgressColors(
                        backgroundColor: Color(0xFF4A4848),
                        bufferedColor: Colors.grey,
                        playedColor: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
            )
                : AspectRatio(
              aspectRatio: 16/9,
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        image: DecorationImage(
                          image: NetworkImage(widget.video.thumbnail),
                          fit: BoxFit.cover,
                        )
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding:  EdgeInsets.only(left: 10.w , right: 10.w , top: 5.h ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 5.h),
                child: CircleAvatar(
                  backgroundImage: NetworkImage(widget.video.thumbnail),
                  radius: 20.r,
                ),
              ),
              SizedBox(width: 10.w,),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.video.description , style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15.sp,
                    ),
                      textAlign: TextAlign.justify,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 5.h,),
                    Text('${widget.video.user} ∙ ${widget.video.views} views ∙ Upload at: ${widget.video.upload_at.substring(0,widget.video.upload_at.length - 8)}' , style: TextStyle(
                      color: Colors.white60,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w700,
                    ),
                      textAlign: TextAlign.justify,
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10.w,),
              Padding(
                padding: EdgeInsets.only(top: 5.h),
                child: Icon(
                  Icons.more_vert,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 20.h,),
      ],
    );
  }
}