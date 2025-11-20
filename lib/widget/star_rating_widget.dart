import 'package:flutter/material.dart';

class StarRating extends StatelessWidget {
  final double rating;
  final double starSize;
  final Color color;

  const StarRating({
    Key? key,
    required this.rating,
    this.starSize = 15.0,
    this.color = Colors.orange,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        // Calculate how much of the star should be filled
        double fill = 0.0;
        if (rating >= index + 1) {
          fill = 1.0; // Fully filled star
        } else if (rating > index) {
          fill = rating - index; // Partially filled star
        }

        return Stack(
          children: [
            // Background star (empty)
            Icon(
              Icons.star_border,
              color: color,
              size: starSize,
            ),

             ClipRect(
              clipper: _StarClipper(fill),
              child: Icon(
                Icons.star,
                color: color,
                size: starSize,
              ),
            ),

          ],
        );
      })

    );
  }
}

class _StarClipper extends CustomClipper<Rect> {
  final double fill;

  _StarClipper(this.fill);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(0, 0, size.width * fill, size.height);
  }

  @override
  bool shouldReclip(covariant CustomClipper<Rect> oldClipper) {
    return true;
  }
}
