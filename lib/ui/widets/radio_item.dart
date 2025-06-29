import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/ui/model/radio_response.dart';
import 'package:islami_app/ui/model/radio_sheets.dart';
import 'package:islami_app/ui/screens/tabs/radio/radio.dart';
import '../utils/app_colors.dart';
import '../utils/app_style.dart';

class RadioItem extends StatefulWidget {
  final Radios radioItems;
  final AudioPlayer audioPlayer;

  RadioItem({super.key, required this.radioItems, required this.audioPlayer});

  @override
  State<RadioItem> createState() => _RadioItemState();
}

class _RadioItemState extends State<RadioItem> {
  late bool isClicked = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 70),
        Text(
          widget.radioItems.name ?? "",
          style: AppStyle.titlesStyle,
          textAlign: TextAlign.center,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.skip_previous),
              color: AppColors.primaryColor,
              iconSize: 30,
            ),

            IconButton(
              onPressed: () {
                !isClicked
                    ? widget.audioPlayer.play(
                        UrlSource(widget.radioItems.url ?? ""),
                      )
                    : widget.audioPlayer.pause();
                isClicked = !isClicked;
                setState(() {});
              },
              icon: Icon(!isClicked ? Icons.play_arrow : Icons.pause),
              color: AppColors.primaryColor,
              iconSize: 45,
            ),

            IconButton(
              onPressed: () {},
              icon: Icon(Icons.skip_next),
              color: AppColors.primaryColor,
              iconSize: 30,
            ),
          ],
        ),
      ],
    );
  }
}
