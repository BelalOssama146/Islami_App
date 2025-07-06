import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart ';
import 'package:http/http.dart' as http;
import 'package:islami_app/ui/model/radio_response.dart';
import 'package:islami_app/ui/model/radio_sheets.dart';
import 'package:islami_app/ui/utils/app_assets.dart';
import 'package:islami_app/ui/widets/radio_item.dart';
import '../../../utils/app_colors.dart';

class AppRadio extends StatefulWidget {
  const AppRadio({super.key});

  @override
  State<AppRadio> createState() => _AppRadioState();
}

class _AppRadioState extends State<AppRadio> {
  AudioPlayer audioPlayer = AudioPlayer();
  List<Radios> radios = [];
  int currentIndex = 0;

  void playCurrentRadio() {
    final currentRadio = radios[currentIndex ];
    audioPlayer.play(UrlSource(currentRadio.url ?? ""));
  }

  void nextRadio() {
    //radios.length-1
    if (currentIndex < radios.length - 1) {
      currentIndex++;
      setState(() {});
    }
    playCurrentRadio();
  }

  void onPrevious() {
    if (currentIndex > 0) {
      currentIndex--;
      setState(() {});
    }
    playCurrentRadio();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: getRadios(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryColor,),);
          }
          else if (snapshot.hasError) {
            return Center(child: Text("something went wrong"),);
          }
          List<Radios> radios = snapshot.data as List<Radios>;
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Image.asset(AppAssets.radioLogo)),
              Expanded(
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: PageScrollPhysics(),
                  itemCount: radios.length,
                  itemBuilder: (context, index) =>
                      SizedBox(
                        width: MediaQuery
                            .of(context)
                            .size
                            .width,
                        child: RadioItem(
                          radioItems: radios[index],
                          audioPlayer: AudioPlayer(),
                          onNext: nextRadio,
                          onPrevious: onPrevious,
                        ),
                      ),),
              ),
            ],
          );
        }
    );
  }
}

Future<List<Radios>> getRadios() async {
  try {
    Uri uri = Uri.parse("https://mp3quran.net/api/v3/radios");
    http.Response response = await http.get(uri);
    var json = jsonDecode(response.body);
    RadioResponse radioResponse = RadioResponse.fromJson(json);
    return radioResponse.radios ?? [];
  } catch (e) {
    print(e.toString());
  }
  return [];
}

