import 'dart:math';
import 'package:flutter/material.dart';

class WeatherParticles extends StatefulWidget {
  final String weatherCondition;
  final int particleCount;

  const WeatherParticles({
    super.key,
    required this.weatherCondition,
    this.particleCount = 50,
  });

  @override
  State<WeatherParticles> createState() => _WeatherParticlesState();
}

class _WeatherParticlesState extends State<WeatherParticles>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Particle> _particles = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();

    _initializeParticles();
  }

  void _initializeParticles() {
    _particles.clear();
    for (int i = 0; i < widget.particleCount; i++) {
      _particles.add(Particle(
        x: _random.nextDouble(),
        y: _random.nextDouble(),
        speed: 0.01 + _random.nextDouble() * 0.02,
        size: _random.nextDouble() * 4 + 2,
        opacity: _random.nextDouble() * 0.5 + 0.3,
      ));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final condition = widget.weatherCondition.toLowerCase();
    
    if (!condition.contains('rain') && 
        !condition.contains('snow') && 
        !condition.contains('drizzle')) {
      return const SizedBox.shrink();
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _ParticlePainter(
            particles: _particles,
            progress: _controller.value,
            isSnow: condition.contains('snow'),
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

class Particle {
  double x;
  double y;
  final double speed;
  final double size;
  final double opacity;

  Particle({
    required this.x,
    required this.y,
    required this.speed,
    required this.size,
    required this.opacity,
  });
}

class _ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  final double progress;
  final bool isSnow;

  _ParticlePainter({
    required this.particles,
    required this.progress,
    required this.isSnow,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      // Update particle position
      particle.y = (particle.y + particle.speed) % 1.0;
      
      if (isSnow) {
        // Snow particles drift slightly
        particle.x = (particle.x + sin(progress * 2 * pi + particle.y * 10) * 0.001) % 1.0;
      }

      final paint = Paint()
        ..color = isSnow
            ? Colors.white.withValues(alpha: particle.opacity)
            : Colors.blue.shade200.withValues(alpha: particle.opacity)
        ..style = PaintingStyle.fill;

      final position = Offset(
        particle.x * size.width,
        particle.y * size.height,
      );

      if (isSnow) {
        // Draw snowflakes
        canvas.drawCircle(position, particle.size, paint);
        // Add sparkle effect
        final sparkle = Paint()
          ..color = Colors.white.withValues(alpha: particle.opacity * 0.5)
          ..strokeWidth = 1;
        canvas.drawLine(
          Offset(position.dx - particle.size, position.dy),
          Offset(position.dx + particle.size, position.dy),
          sparkle,
        );
        canvas.drawLine(
          Offset(position.dx, position.dy - particle.size),
          Offset(position.dx, position.dy + particle.size),
          sparkle,
        );
      } else {
        // Draw raindrops
        final path = Path();
        path.moveTo(position.dx, position.dy);
        path.lineTo(position.dx, position.dy + particle.size * 3);
        paint.strokeWidth = particle.size * 0.5;
        paint.style = PaintingStyle.stroke;
        paint.strokeCap = StrokeCap.round;
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter oldDelegate) => true;
}
