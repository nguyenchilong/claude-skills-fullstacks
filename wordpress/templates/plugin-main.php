<?php

/**
 * Plugin Name: Enterprise Plugin
 * Plugin URI: https://example.com
 * Description: Enterprise WordPress plugin template.
 * Version: 1.0.0
 * Author: Company
 * Text Domain: enterprise-plugin
 */

declare(strict_types=1);

if (! defined('ABSPATH')) {
    exit;
}

// ----------------------------------------------------------
// Constants
// ----------------------------------------------------------

final class PluginConfig
{
    public const VERSION = '1.0.0';
    public const TEXT_DOMAIN = 'enterprise-plugin';
}

// ----------------------------------------------------------
// Bootstrap
// ----------------------------------------------------------

/**
 * Initializes plugin.
 *
 * @return void
 */
function enterprise_plugin_bootstrap(): void
{
    load_plugin_textdomain(
        PluginConfig::TEXT_DOMAIN,
        false,
        dirname(plugin_basename(__FILE__)) . '/languages'
    );
}

add_action('plugins_loaded', 'enterprise_plugin_bootstrap');

// ----------------------------------------------------------
// Activation Hook
// ----------------------------------------------------------

/**
 * Runs on plugin activation.
 *
 * @return void
 */
function enterprise_plugin_activate(): void
{
    flush_rewrite_rules();
}

register_activation_hook(__FILE__, 'enterprise_plugin_activate');

// ----------------------------------------------------------
// Deactivation Hook
// ----------------------------------------------------------

/**
 * Runs on plugin deactivation.
 *
 * @return void
 */
function enterprise_plugin_deactivate(): void
{
    flush_rewrite_rules();
}

register_deactivation_hook(__FILE__, 'enterprise_plugin_deactivate');
