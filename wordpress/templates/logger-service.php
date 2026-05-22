<?php
/**
 * Template for a Logger Service.
 *
 * A simple, PSR-3 compliant logger service that can be used for structured logging.
 *
 * @package WordPress
 */

/**
 * A simple logger service class.
 */
class Logger_Service {

    /**
     * Log a message.
     *
     * @param string $level   The logging level (e.g., 'info', 'warning', 'error').
     * @param string $message The message to log.
     * @param array  $context Additional context to include in the log.
     */
    public function log( $level, $message, $context = array() ) {
        $log_entry = array(
            'timestamp' => current_time( 'c', true ),
            'level'     => $level,
            'message'   => $message,
            'context'   => $context,
        );

        // Use error_log to write the JSON-encoded log entry.
        error_log( wp_json_encode( $log_entry ) );
    }

    /**
     * Log an informational message.
     *
     * @param string $message The message to log.
     * @param array  $context Additional context to include in the log.
     */
    public function info( $message, $context = array() ) {
        $this->log( 'info', $message, $context );
    }

    /**
     * Log a warning message.
     *
     * @param string $message The message to log.
     * @param array  $context Additional context to include in the log.
     */
    public function warning( $message, $context = array() ) {
        $this->log( 'warning', $message, $context );
    }

    /**
     * Log an error message.
     *
     * @param string $message The message to log.
     * @param array  $context Additional context to include in the log.
     */
    public function error( $message, $context = array() ) {
        $this->log( 'error', $message, $context );
    }
}
