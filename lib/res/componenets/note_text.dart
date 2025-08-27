

import 'package:flutter/material.dart';

import '../style/style_color.dart';

class NoteText{

 static TextSpan highlightSearchText(String text, String searchTerm) {

    if (searchTerm.isEmpty) {
      return TextSpan(text: text);
    }

    final RegExp regex = RegExp('(${RegExp.escape(searchTerm)})', caseSensitive: false);

    final List<String> matches = regex.allMatches(text).map((Match match) => match.group(0)!).toList();

    if (matches.isNotEmpty) {

      final List<TextSpan> children = [];

      for (var i = 0; i < matches.length; i++) {
        final match = matches[i];
        final isLastMatch = i == matches.length - 1;
        final beforeMatch = text.substring(0, text.indexOf(match));
        final matchText = text.substring(text.indexOf(match), text.indexOf(match) + match.length);
        text = text.replaceFirst(match, '');

        if (beforeMatch.isNotEmpty) {
          children.add(TextSpan(text: beforeMatch,));
        }

        children.add(
          TextSpan(
            text: matchText,
            style: TextStyle(
              color: StyleColor.orange, // You can use a different color here
            ),
          ),
        );

        if (isLastMatch && text.isNotEmpty) {
          children.add(TextSpan(text: text,));
        }
      }

      return TextSpan(children: children);
    }

    return TextSpan(text: text);
  }
}