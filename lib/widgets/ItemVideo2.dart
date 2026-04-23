import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yousube7/api_service.dart';
import 'package:yousube7/models.dart';
import 'package:video_player/video_player.dart';
import 'dart:async';
import 'package:yousube7/pages/VideoScreen.dart';

class ItemVideo2 extends StatefulWidget {
  const ItemVideo2({super.key ,required this.video ,required this.play , required this.videos});
  final Video video;
  final bool play;
  final List<Video> videos;
  @override
  State<ItemVideo2> createState() => _ItemVideo2State();
}

class _ItemVideo2State extends State<ItemVideo2> {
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
            child:AspectRatio(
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