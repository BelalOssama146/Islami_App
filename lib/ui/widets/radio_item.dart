import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/ui/model/radio_sheets.dart';
import 'package:islami_app/ui/providers/theme_provider.dart';
import 'package:provider/provider.dart';
import '../utils/app_colors.dart';

class RadioItem extends StatefulWidget {
  final Radios radioItems;
  final AudioPlayer audioPlayer;
  final VoidCallback onNext;
  final VoidCallback onPrevious;

  const RadioItem({
    super.key,
    required this.radioItems,
    required this.audioPlayer,
    required this.onNext,
    required this.onPrevious,
  });
  @override
  State<RadioItem> createState() => _RadioItemState();
}
class _RadioItemState extends State<RadioItem> {
  late bool isClicked = false;
  late ThemeProvider themeProvider;
  @override
  Widget build(BuildContext context) {
    themeProvider = Provider.of(context);
    return Column(
      children: [
        SizedBox(height: 70),
        Text(
          widget.radioItems.name ?? "",
          style: Theme.of(context).textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                widget.onPrevious();
              },
              icon: Icon(Icons.skip_previous, color: themeProvider.colorIcons),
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
              icon: Icon(
                !isClicked ? Icons.play_arrow : Icons.pause,
                color: themeProvider.colorIcons,
              ),
              color: AppColors.primaryColor,
              iconSize: 45,
            ),

            IconButton(
              onPressed: () {
                widget.onNext();
              },
              icon: Icon(Icons.skip_next, color: themeProvider.colorIcons),
              color: AppColors.primaryColor,
              iconSize: 30,
            ),
          ],
        ),
      ],
    );
  }
}
