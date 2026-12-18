import 'package:flutter/material.dart';

import '../models/event.dart';
import '../services/event_service.dart';

class CategoryEventsPage extends StatefulWidget {
  final String? category;
  final EventService? eventService;

  const CategoryEventsPage({
    super.key,
    this.category,
    this.eventService,
  });

  @override
  State<CategoryEventsPage> createState() => _CategoryEventsPageState();
}

class _CategoryEventsPageState extends State<CategoryEventsPage> {
  late final EventService eventService = widget.eventService ?? EventService();

  late Future<List<Event>> eventsFuture;

  @override
  void initState() {
    super.initState();
    eventsFuture = eventService.getEvents(widget.category);
  }

  Future<void> _reloadEvents() async {
    final future = eventService.getEvents(widget.category);
    setState(() {
      eventsFuture = future;
    });
    try {
      await future;
    } catch (_) {
      // FutureBuilder displays the retry state.
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.category == null || widget.category!.isEmpty
        ? 'All Events'
        : '${widget.category} Events';

    return Scaffold(
      backgroundColor: const Color(0xFF100E20),
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF100E20),
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<Event>>(
        future: eventsFuture,
        builder: (context, snapshot) {
          // Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Error
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Failed to load events',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Check your connection and try again.',
                      style: TextStyle(color: Colors.white70),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _reloadEvents,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          final events = snapshot.data ?? [];

          // No events
          if (events.isEmpty) {
            return RefreshIndicator(
              onRefresh: _reloadEvents,
              child: ListView(
                children: const [
                  SizedBox(height: 200),
                  Center(
                    child: Text(
                      'No events found',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            );
          }

          // Display events
          return RefreshIndicator(
            onRefresh: _reloadEvents,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: events.length,
              itemBuilder: (context, index) {
                final event = events[index];

                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 16),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(
                        event.imageUrl,
                        width: double.infinity,
                        height: 180,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const SizedBox(
                            height: 180,
                            child: Center(child: Icon(Icons.broken_image)),
                          );
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              event.name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(event.shortDescription),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 18,
                                ),
                                const SizedBox(width: 4),
                                Expanded(child: Text(event.venue)),
                                Text(
                                  '₹${event.price}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
