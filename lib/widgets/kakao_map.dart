import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:ui_web' as ui_web;
import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

// --- JS Interop Extensions ---

@JS('kakao.maps.LatLng')
extension type LatLng._(JSObject _) {
  external LatLng(double lat, double lng);
}

@JS('kakao.maps.Map')
extension type Map._(JSObject _) {
  external Map(web.HTMLDivElement container, MapOptions options);
}

@JS('kakao.maps.load')
external void loadKakaoMaps(JSFunction callback);

@JS()
@anonymous
extension type MapOptions._(JSObject _) {
  external factory MapOptions({
    LatLng center,
    int level,
    bool draggable,
  });
}

Future<void> loadKakaoMapsAsync() {
  final completer = Completer<void>();
  loadKakaoMaps(() {
    completer.complete();
  }.toJS);
  return completer.future;
}

@JS('kakao.maps.Marker')
extension type Marker._(JSObject _) {
  external Marker(MarkerOptions options);
}

@JS()
@anonymous
extension type MarkerOptions._(JSObject _) {
  external factory MarkerOptions({
    LatLng position,
    Map map,
  });
}

// --- KakaoMap Widget ---

class KakaoMap extends StatefulWidget {
  const KakaoMap({super.key});

  @override
  State<KakaoMap> createState() => _KakaoMapState();
}

class _KakaoMapState extends State<KakaoMap> {
  bool _viewFactoryRegistered = false;

  @override
  void initState() {
    super.initState();

    if (!_viewFactoryRegistered) {
      ui_web.platformViewRegistry.registerViewFactory(
        'kakao-map-view',
        (int viewId) {
          final div = web.document.createElement('div') as web.HTMLDivElement;
          div.id = 'map';
          div.style.width = '100%';
          div.style.height = '100%';
          return div;
        },
      );
      _viewFactoryRegistered = true;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadKakaoMapScript();
    });
  }

  void _loadKakaoMapScript() {
    const apiKey = String.fromEnvironment('KAKAO_MAPS_API_KEY');
    const scriptId = 'kakao-map-sdk';

    if (web.document.getElementById(scriptId) != null) {
      _waitForMapElementAndInit(); // 이미 로드된 경우
      return;
    }

    final script =
        web.document.createElement('script') as web.HTMLScriptElement;
    script.id = scriptId;
    script.src =
        '//dapi.kakao.com/v2/maps/sdk.js?appkey=$apiKey&autoload=false';
    script.type = 'text/javascript';

    script.onLoad.listen((_) async {
      await _waitForMapElementAndInit();
    });

    web.document.head!.appendChild(script);
  }

  Future<void> _waitForMapElementAndInit() async {
    // retry loop for checking DOM readiness
    const maxRetry = 30;
    const retryDelay = Duration(milliseconds: 100);
    int retryCount = 0;

    while (retryCount < maxRetry) {
      final container =
          web.document.getElementById('map') as web.HTMLDivElement?;
      if (container != null) {
        await _initKakaoMap(container);
        return;
      }

      retryCount++;
      await Future.delayed(retryDelay);
    }

    print('❌ map div 로드를 기다리는 중 실패 (최대 재시도 초과)');
  }

  Future<void> _initKakaoMap(web.HTMLDivElement container) async {
    final kakao = globalContext['kakao'] as JSObject?;
    if (kakao == null) {
      print('⚠️ Kakao 객체 로드 실패');
      return;
    }

    final maps = kakao['maps'] as JSObject?;
    if (maps == null) {
      print('⚠️ Kakao Maps SDK 로드 실패');
      return;
    }

    await loadKakaoMapsAsync();

    final center = LatLng(37.5528042865018, 126.922691072426);
    final options = MapOptions(center: center, level: 3, draggable: false);
    final map = Map(container, options);

    final marker = Marker(
      MarkerOptions(
        position: center,
        map: map,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const HtmlElementView(viewType: 'kakao-map-view');
  }
}
