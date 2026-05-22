<?php

declare(strict_types=1);

/**
 * Theme bootstrap functions.
 *
 * @package EnterpriseTheme
 */

if (! defined('ABSPATH')) {
    exit;
}

// ----------------------------------------------------------
// Constants
// ----------------------------------------------------------

if (! defined('ENTERPRISE_THEME_VERSION')) {
    define('ENTERPRISE_THEME_VERSION', '1.0.0');
}

if (! defined('ENTERPRISE_THEME_TEXT_DOMAIN')) {
    define('ENTERPRISE_THEME_TEXT_DOMAIN', 'enterprise-theme');
}

// ----------------------------------------------------------
// Theme Setup
// ----------------------------------------------------------

/**
 * Registers theme supports.
 *
 * @return void
 */
function enterprise_theme_setup(): void
{
    load_theme_textdomain(
        ENTERPRISE_THEME_TEXT_DOMAIN,
        get_template_directory() . '/languages'
    );

    add_theme_support('title-tag');
    add_theme_support('post-thumbnails');
    add_theme_support('html5');

    register_nav_menus([
        'primary' => esc_html__('Primary Menu', ENTERPRISE_THEME_TEXT_DOMAIN),
    ]);
}

add_action('after_setup_theme', 'enterprise_theme_setup');

// ----------------------------------------------------------
// Assets
// ----------------------------------------------------------

/**
 * Registers theme assets.
 *
 * @return void
 */
function enterprise_register_assets(): void
{
    wp_enqueue_style(
        'enterprise-theme-style',
        get_template_directory_uri() . '/assets/css/app.css',
        [],
        ENTERPRISE_THEME_VERSION
    );

    wp_enqueue_script(
        'enterprise-theme-app',
        get_template_directory_uri() . '/assets/js/app.js',
        [],
        ENTERPRISE_THEME_VERSION,
        true
    );
}

add_action('wp_enqueue_scripts', 'enterprise_register_assets');

// ----------------------------------------------------------
// Security
// ----------------------------------------------------------

/**
 * Removes WordPress version.
 *
 * @return string
 */
function enterprise_remove_wp_version(): string
{
    return '';
}

add_filter('the_generator', 'enterprise_remove_wp_version');
