import 'package:devfolio/const/colors_const.dart' show ColorsConst;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String _websiteUrl = 'https://nodirbekrasuljonov.github.io/devfolio/';
const String _resumePath = 'assets/assets/cv/cv.pdf';

// ignore: non_constant_identifier_names
Scaffold ResumePage() {
  return Scaffold(
    backgroundColor: Colors.transparent,
    appBar: AppBar(
      backgroundColor: Colors.transparent,
      centerTitle: false,
      actionsPadding: EdgeInsets.only(right: 16.0),

      title: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "RES",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28.0,
                fontWeight: FontWeight.w700,
              ),
            ), 
            TextSpan(
              text: "UME",
              style: TextStyle(
                color: ColorsConst.kCircleColor.withOpacity(0.9),
                fontSize: 28.0,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
      actions: [
        Builder(
          builder: (context) {
            return GestureDetector(
              onTap: () async {
                // The CV is a file on the website. The mobile app has no web
                // address of its own, so it needs the full link.
                final resumeUri = kIsWeb
                    ? Uri.base.resolve(_resumePath)
                    : Uri.parse('$_websiteUrl$_resumePath');
                if (await canLaunchUrl(resumeUri)) {
                  // Use the browser app, which can show or download a PDF.
                  await launchUrl(
                    resumeUri,
                    mode: LaunchMode.externalApplication,
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Unable to download resume. Please try again.'),
                    ),
                  );
                }
              },
              child: CircleAvatar(
                radius: 25.0,
                backgroundColor: ColorsConst.kCircleColor,
                child: Icon(
                  Icons.file_download_outlined,
                  color: Colors.white,
                  size: 28.0,
                ),
              ),
            );
          },
        ),
      ],
    ),
    body: SingleChildScrollView(
      child: Padding(
        padding: EdgeInsetsGeometry.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Work History",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  "Experience",
                  style: TextStyle(
                    color: ColorsConst.kWhiteColor.withOpacity(0.9),
                    fontSize: 18.0,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.0),
            exp(
              title: "Intern Flutter Developer",
              comp: "MyGo (Remote)",
              duration: "Oct 2022 – Mar 2023",
              desc:
                  "Developed a regional taxi app for the Uzbek market, similar to Uber and Yandex Taxi. Implemented Bloc and Cubit for state management across the app. Collaborated with UI/UX and backend teams in an agile environment.\n\nStack: Flutter, Dart, Bloc, Cubit, REST API, Git",
            ),
            SizedBox(height: 20.0),
            exp(
              title: "Intern Flutter Developer",
              comp: "Hilol-Nashr (On-site)",
              duration: "Jun 2022 – Jul 2022",
              desc:
                  "Built the company's mobile app for the Uzbek Islamic content market. Implemented Provider as the state management solution. Worked with UI/UX and backend teams to deliver features on schedule.\n\nStack: Flutter, Dart, Provider, Firebase, Git",
            ),
            SizedBox(height: 20.0),
            Text(
              "Education",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24.0,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.left,
            ),
            SizedBox(height: 20.0),
            edu(
              title: "Bachelor's Degree in Computer Engineering",
              uni: "Vistula University, Warsaw, Poland",
              duration: "2024 – 2027 (in progress)",
            )
          ],
        ),
      ),
    ),
  );
}

Container edu({
  required String title,
  required String uni,
  required String duration,
}) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: ColorsConst.kCircleColor.withOpacity(0.1),
      borderRadius: BorderRadius.circular(20.0),
    ),
    padding: EdgeInsets.all(20.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          duration,
          style: TextStyle(
            color: ColorsConst.kCircleColor.withOpacity(0.9),
            fontSize: 16.0,
          ),
        ),
        SizedBox(height: 12.0),
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 22.0,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 8.0),
        Text(
          uni,
          style: TextStyle(
            color: ColorsConst.kWhiteColor.withOpacity(0.9),
            fontSize: 16.0,
          ),
        ),
      ],
    ),
  );
}

Container exp({
  required String title,
  required String comp,
  required String duration,
  required String desc,
}) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: ColorsConst.kCircleColor.withOpacity(0.1),
      borderRadius: BorderRadius.circular(20.0),
    ),
    padding: EdgeInsets.all(20.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          duration,
          style: TextStyle(
            color: ColorsConst.kCircleColor.withOpacity(0.9),
            fontSize: 16.0,
          ),
        ),
        SizedBox(height: 12.0),
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 22.0,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 8.0),
        Text(
          comp,
          style: TextStyle(
            color: ColorsConst.kWhiteColor.withOpacity(0.9),
            fontSize: 18.0,
          ),
        ),
        SizedBox(height: 16.0),
        Text(
          desc,
          style: TextStyle(
            color: ColorsConst.kWhiteColor.withOpacity(0.9),
            fontSize: 16.0,
          ),
        ),
      ],
    ),
  );
}
