# WordPress Observability Guide

Observability in WordPress is about gaining deep insights into your application's performance and health. It relies on three pillars: logs, metrics, and traces. This guide provides standards for implementing robust observability.

## 1. Structured Logging

**Goal:** Ensure all logs are in a machine-readable format (JSON) for easier parsing, searching, and analysis.

**Standard:**
- All log entries MUST be in JSON format.
- Each log entry SHOULD include a `timestamp`, `level` (e.g., `info`, `warning`, `error`), `message`, and relevant `context`.
- NEVER log raw Personally Identifiable Information (PII). See the `STRICT PII SECURITY STANDARD` in the main `SKILL.md`.

**Implementation:**
Use a centralized logging function or a dedicated logging library that supports JSON output.

```php
<?php
function enterprise_log(string $level, string $message, array $context = []): void {
    // Basic context
    $log_entry = [
        'timestamp' => current_time('c', true),
        'level'     => $level,
        'message'   => $message,
        'source'    => 'wordpress',
    ];

    // Add extra context, sanitizing as needed
    $log_entry = array_merge($log_entry, $context);

    // Write to error_log as a JSON string
    error_log(wp_json_encode($log_entry));
}

// Example Usage:
enterprise_log('info', 'User logged in', ['user_id' => get_current_user_id()]);
enterprise_log('error', 'API call failed', ['error_code' => '500', 'endpoint' => '/wp-json/my-plugin/v1/data']);
```

## 2. Distributed Tracing

**Goal:** Trace the full lifecycle of a request as it moves through different parts of your WordPress application and external services.

**Standard:**
- Implement OpenTelemetry for distributed tracing.
- Ensure trace context is propagated across service boundaries (e.g., from a frontend request to a backend API call).
- Each span in a trace SHOULD have a descriptive name and relevant attributes.

**Implementation:**
Use an OpenTelemetry library for PHP to create and manage traces.

```php
<?php
// This is a conceptual example. Actual implementation depends on the chosen library.

// At the start of a request (e.g., in a mu-plugin)
$tracer = My_OpenTelemetry_Provider::get_tracer();
$rootSpan = $tracer->spanBuilder('http.request')->startSpan();
$rootScope = $rootSpan->activate();

// In a function you want to trace
$span = $tracer->spanBuilder('my_custom_function')->startSpan();
try {
    // ... function logic ...
    $span->setAttribute('result', 'success');
} catch (Exception $e) {
    $span->recordException($e);
    throw $e;
} finally {
    $span->end();
}

// At the end of the request
$rootSpan->end();
$rootScope->close();
```

## 3. Metrics

**Goal:** Expose key performance indicators (KPIs) and application health metrics for monitoring and alerting.

**Standard:**
- Expose metrics in a format compatible with Prometheus.
- Key metrics to track include:
  - `http_requests_total`: Total number of HTTP requests.
  - `http_requests_duration_seconds`: Latency of HTTP requests.
  - `php_memory_usage_bytes`: PHP memory usage.
  - `database_queries_total`: Total number of database queries.
  - `database_queries_duration_seconds`: Latency of database queries.

**Implementation:**
Create a custom endpoint to expose metrics.

```php
<?php
// Add a custom endpoint for Prometheus to scrape
add_action('rest_api_init', function () {
    register_rest_route('my-plugin/v1', '/metrics', [
        'methods' => 'GET',
        'callback' => 'my_plugin_expose_metrics',
        'permission_callback' => function () {
            // Secure this endpoint!
            return current_user_can('manage_options');
        },
    ]);
});

function my_plugin_expose_metrics(): WP_REST_Response {
    $metrics = [];

    // Example metric
    $metrics[] = '# HELP http_requests_total Total number of HTTP requests.';
    $metrics[] = '# TYPE http_requests_total counter';
    $metrics[] = 'http_requests_total ' . get_transient('http_requests_total');

    $response = new WP_REST_Response(implode("\n", $metrics));
    $response->header('Content-Type', 'text/plain');

    return $response;
}

// Increment a metric
function my_plugin_increment_request_counter(): void {
    $count = get_transient('http_requests_total');
    set_transient('http_requests_total', ($count ? $count + 1 : 1));
}
add_action('init', 'my_plugin_increment_request_counter');
```
