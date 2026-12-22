import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../domain/standby_models.dart';

class WeatherCard extends StatelessWidget {
  const WeatherCard({
    super.key,
    required this.snapshot,
    required this.settings,
    required this.isLive,
    this.loading = false,
    this.error,
    this.onRefresh,
    this.availableHeight,
  });
  final WeatherSnapshot snapshot;
  final StandbySettings settings;
  final bool isLive, loading;
  final String? error;
  final Future<void> Function()? onRefresh;
  final double? availableHeight;
  @override
  Widget build(BuildContext context) {
    final enabled = settings.weatherEnabled;
    final unit = settings.temperatureUnit;
    final matching = snapshot.city == settings.weatherCity;
    final hasData = enabled && matching && isLive;
    return LayoutBuilder(
      builder: (context, constraints) {
        final budget =
            availableHeight ??
            (constraints.hasBoundedHeight ? constraints.maxHeight : null);
        final compact = budget != null && budget < 340;
        final tight = budget != null && budget < 210;
        final headerGap = tight ? 4.0 : (compact ? 8.0 : 16.0);
        final cityGap = tight ? 4.0 : (compact ? 6.0 : 12.0);
        final citySize = tight ? 20.0 : (compact ? 23.0 : 26.0);
        final tempSize = tight ? 36.0 : (compact ? 52.0 : 80.0);
        final conditionSize = tight ? 15.0 : (compact ? 17.0 : 18.0);

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Label(
              icon: Icons.cloud_outlined,
              text: 'Weather',
              accent: settings.theme.accentColor,
            ),
            SizedBox(height: headerGap),
            if (tight && hasData) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    unit.format(snapshot.temperatureCelsius),
                    style: TextStyle(
                      color: settings.theme.foregroundColor,
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          settings.weatherCity,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            height: 1.15,
                          ),
                        ),
                        Text(
                          snapshot.condition,
                          style: const TextStyle(fontSize: 13, height: 1.15),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (snapshot.highCelsius != null && snapshot.lowCelsius != null)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    'High ${unit.format(snapshot.highCelsius!)} · Low ${unit.format(snapshot.lowCelsius!)}',
                    style: const TextStyle(
                      color: Color(0xFFB1BBCB),
                      fontSize: 11,
                      height: 1.2,
                    ),
                  ),
                ),
              const SizedBox(height: 6),
              Text(
                'Updated ${DateFormat('d MMM, HH:mm').format(snapshot.updatedAt.toLocal())}',
                style: const TextStyle(color: Color(0xFFB1BBCB), fontSize: 12),
              ),
            ] else ...[
              Text(
                enabled ? settings.weatherCity : 'A little outlook.',
                style: TextStyle(
                  fontSize: citySize,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: cityGap),
              if (!enabled)
                const Text(
                  'Weather is off. Enable requests and choose a city in Settings. No location permission needed.',
                  style: TextStyle(color: Color(0xFFB1BBCB), height: 1.5),
                )
              else if (hasData) ...[
                Text(
                  unit.format(snapshot.temperatureCelsius),
                  style: TextStyle(
                    color: settings.theme.foregroundColor,
                    fontSize: tempSize,
                    fontWeight: FontWeight.w700,
                    height: compact ? 1.05 : 1.1,
                  ),
                ),
                Text(
                  snapshot.condition,
                  style: TextStyle(fontSize: conditionSize),
                ),
                if (snapshot.highCelsius != null && snapshot.lowCelsius != null)
                  Text(
                    'High ${unit.format(snapshot.highCelsius!)} · Low ${unit.format(snapshot.lowCelsius!)}',
                    style: const TextStyle(color: Color(0xFFB1BBCB)),
                  ),
                SizedBox(height: compact ? 6 : 12),
                Text(
                  'Updated ${DateFormat('d MMM, HH:mm').format(snapshot.updatedAt.toLocal())}',
                  style: const TextStyle(
                    color: Color(0xFFB1BBCB),
                    fontSize: 12,
                  ),
                ),
              ] else if (loading)
                const Text(
                  'Fetching current conditions…',
                  style: TextStyle(color: Color(0xFFB1BBCB)),
                )
              else
                const Text(
                  'Weather unavailable. Connect to the internet, then try again.',
                  style: TextStyle(color: Color(0xFFB1BBCB), height: 1.5),
                ),
            ],
            if (enabled && error != null)
              Padding(
                padding: EdgeInsets.only(top: compact ? 6 : 12),
                child: Text(
                  error!,
                  style: const TextStyle(color: Color(0xFFFFB4AB), height: 1.5),
                ),
              ),
            if (enabled) ...[
              SizedBox(height: compact ? 4 : 8),
              TextButton.icon(
                onPressed: loading ? null : onRefresh,
                icon: const Icon(Icons.refresh),
                label: Text(loading ? 'Refreshing…' : 'Refresh weather'),
              ),
              Text(
                'Open-Meteo · CC BY 4.0\n${unit.label} · City selection, not GPS',
                style: const TextStyle(
                  color: Color(0xFFB1BBCB),
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class CalendarCard extends StatelessWidget {
  const CalendarCard({
    super.key,
    required this.snapshot,
    required this.settings,
    required this.now,
  });
  final CalendarSnapshot snapshot;
  final StandbySettings settings;
  final DateTime now;
  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Label(
        icon: Icons.calendar_month_outlined,
        text: 'Sample calendar',
        accent: settings.theme.accentColor,
      ),
      const SizedBox(height: 16),
      Text(
        DateFormat('EEE, d MMM').format(now),
        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 16),
      for (final event in snapshot.events.take(2))
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.circle, size: 10, color: Color(0xFF7DD3FC)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${event.title}\n${DateFormat('HH:mm').format(event.startsAt)}–${DateFormat('HH:mm').format(event.endsAt)}',
                  style: const TextStyle(height: 1.5),
                ),
              ),
            ],
          ),
        ),
      const Text(
        'Examples only. Device calendar is not connected and no events are read.',
        style: TextStyle(color: Color(0xFFB1BBCB), fontSize: 12, height: 1.5),
      ),
    ],
  );
}

class MusicCard extends StatelessWidget {
  const MusicCard({
    super.key,
    required this.snapshot,
    required this.settings,
    required this.onCommand,
  });
  final NowPlayingSnapshot snapshot;
  final StandbySettings settings;
  final Future<bool> Function(String command) onCommand;
  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Label(
        icon: Icons.headphones_outlined,
        text: 'Audio status',
        accent: settings.theme.accentColor,
      ),
      const SizedBox(height: 20),
      const Text(
        'A moment of quiet.',
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 12),
      const Text(
        'Media metadata is not connected. Use your music app or system media controls for playback.',
        style: TextStyle(color: Color(0xFFB1BBCB), height: 1.6),
      ),
      const SizedBox(height: 16),
      const Text(
        'No playback is started by Standby Pro.',
        style: TextStyle(color: Color(0xFFB1BBCB), fontSize: 12),
      ),
    ],
  );
}

class _Label extends StatelessWidget {
  const _Label({required this.icon, required this.text, required this.accent});
  final IconData icon;
  final String text;
  final Color accent;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, size: 20, color: accent),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          text,
          style: TextStyle(color: accent, fontWeight: FontWeight.w600),
        ),
      ),
    ],
  );
}
