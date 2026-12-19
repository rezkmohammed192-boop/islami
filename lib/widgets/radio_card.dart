import 'package:flutter/material.dart';

class RadioCard extends StatefulWidget {
  const RadioCard({super.key, required this.title});
  final String title;

  @override
  State<RadioCard> createState() => _RadioCardState();
}

class _RadioCardState extends State<RadioCard> {
  bool isPlaying = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: Color(0xffE2BE7F),
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(
            isPlaying
                ? "assets/images/soundWave 1.png"
                : "assets/images/mosque2.png",
          ),
        ),
      ),
      child: Column(
        children: [
          Text(
            widget.title,
            textAlign: .center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: .w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: .center,
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    isPlaying = !isPlaying;
                  });
                },
                icon: Icon(
                  isPlaying ? Icons.pause : Icons.play_arrow,
                  size: 40,
                  color: Colors.black,
                ),
              ),
              SizedBox(width: 20),
              Icon(
                isPlaying ? Icons.volume_off : Icons.volume_up,
                size: 30,
                color: Colors.black,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
