import 'package:devfolio/const/colors_const.dart' show ColorsConst;
import 'package:devfolio/const/projects_const.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// ignore: non_constant_identifier_names
Scaffold Projects(){
  return Scaffold(
    backgroundColor: Colors.transparent,
    appBar: AppBar(
      backgroundColor: Colors.transparent,
      centerTitle: false,

      title: RichText(text: TextSpan(
        children: [
          TextSpan(
            text: "PRO",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28.0,
              fontWeight: FontWeight.w700,
            ),
          ),
          TextSpan(
            text: "JECTS",
            style: TextStyle(
              color: ColorsConst.kCircleColor.withValues(alpha: 0.9),
              fontSize: 28.0,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      )),
    ),
    body: ListView.separated(
      padding: EdgeInsets.all(16.0),
      itemCount: projectList.length,
      separatorBuilder: (context, index) => SizedBox(height: 20.0),
      itemBuilder: (context, index) => projectCard(context, projectList[index]),
    ),
  );
}

Widget projectCard(BuildContext context, Project project) {
  return Material(
    color: ColorsConst.kCircleColor.withValues(alpha: 0.1),
    borderRadius: BorderRadius.circular(20.0),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: () => openProject(context, project),
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    project.title,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22.0,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Icon(Icons.arrow_outward_outlined, color: Colors.white),
              ],
            ),
            SizedBox(height: 12.0),
            Text(
              project.desc,
              style: TextStyle(
                color: ColorsConst.kWhiteColor.withValues(alpha: 0.9),
                fontSize: 16.0,
              ),
            ),
            SizedBox(height: 16.0),
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: [for (final tool in project.tools) toolLabel(tool)],
            ),
          ],
        ),
      ),
    ),
  );
}

Widget toolLabel(String tool) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
    decoration: BoxDecoration(
      color: ColorsConst.kCircleColor.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(12.0),
    ),
    child: Text(
      tool,
      style: TextStyle(
        color: ColorsConst.kCircleColor.withValues(alpha: 0.9),
        fontSize: 14.0,
      ),
    ),
  );
}

Future<void> openProject(BuildContext context, Project project) async {
  final messenger = ScaffoldMessenger.of(context);
  bool opened = false;
  try {
    opened = await launchUrl(project.url);
  } catch (e) {
    debugPrint("Could not open ${project.url}: $e");
  }
  if (!opened) {
    messenger.showSnackBar(
      SnackBar(content: Text("Unable to open this project. Please try again.")),
    );
  }
}
