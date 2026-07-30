// Copyright 2021 Sarbagya Dhaubanjar. All rights reserved.
// Use of this source code is governed by a BSD-3-Clause license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

void main() {
  group('YoutubeNavigationRequest.tryParse', () {
    test('classifies related video links and exposes the target id', () {
      final request = YoutubeNavigationRequest.tryParse(
        Uri.parse(
          'https://www.youtube.com/watch?v=abcdefghijk'
          '&feature=emb_rel_pause',
        ),
      );

      expect(request?.action, YoutubeNavigationAction.relatedVideo);
      expect(request?.videoId, 'abcdefghijk');
    });

    test('classifies title, logo, social, and watch-later actions', () {
      final cases = <Uri, YoutubeNavigationAction>{
        Uri.parse(
          'https://www.youtube.com/watch?v=abcdefghijk&feature=emb_title',
        ): YoutubeNavigationAction.title,
        Uri.parse('https://www.youtube.com/?feature=emb_logo'):
            YoutubeNavigationAction.logo,
        Uri.parse('https://twitter.com/intent/tweet'):
            YoutubeNavigationAction.social,
        Uri.parse('https://www.youtube.com/playlist?feature=wl_button'):
            YoutubeNavigationAction.watchLater,
      };

      for (final entry in cases.entries) {
        expect(
          YoutubeNavigationRequest.tryParse(entry.key)?.action,
          entry.value,
        );
      }
    });

    test('classifies a plain watch URL as video info', () {
      final request = YoutubeNavigationRequest.tryParse(
        Uri.parse('https://www.youtube.com/watch?v=abcdefghijk'),
      );

      expect(request?.action, YoutubeNavigationAction.videoInfo);
    });

    test('does not surface internal or unknown navigation', () {
      expect(
        YoutubeNavigationRequest.tryParse(
          Uri.parse('https://www.youtube.com/iframe_api'),
        ),
        isNull,
      );
      expect(
        YoutubeNavigationRequest.tryParse(
          Uri.parse('https://wooang.kr/assets/player.html'),
        ),
        isNull,
      );
      expect(
        YoutubeNavigationRequest.tryParse(
          Uri.parse('https://www.youtube.com/?feature=unknown'),
        ),
        isNull,
      );
    });
  });
}
