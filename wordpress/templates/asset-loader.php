<?php

declare(strict_types=1);

namespace EnterprisePlugin\Assets;

if (! defined('ABSPATH')) {
    exit;
}

/**
 * Asset loader service.
 */
final class AssetLoader
{
    public const VERSION = '1.0.0';

    public const TEXT_DOMAIN = 'enterprise-plugin';

    /**
     * Registers hooks.
     *
     * @return void
     */
    public static function register(): void
    {
        add_action(
            'wp_enqueue_scripts',
            [self::class, 'enqueueFrontendAssets']
        );

        add_action(
            'admin_enqueue_scripts',
            [self::class, 'enqueueAdminAssets']
        );
    }

    /**
     * Enqueues frontend assets.
     *
     * @return void
     */
    public static function enqueueFrontendAssets(): void
    {
        wp_enqueue_style(
            'enterprise-plugin-app',
            plugin_dir_url(__FILE__) . '../assets/css/app.css',
            [],
            self::VERSION
        );

        wp_enqueue_script(
            'enterprise-plugin-app',
            plugin_dir_url(__FILE__) . '../assets/js/app.js',
            ['wp-element'],
            self::VERSION,
            true
        );

        wp_localize_script(
            'enterprise-plugin-app',
            'EnterpriseConfig',
            [
                'apiUrl' => esc_url_raw(rest_url()),
                'nonce'  => wp_create_nonce('wp_rest'),
                'locale' => determine_locale(),
            ]
        );
    }

    /**
     * Enqueues admin assets.
     *
     * @return void
     */
    public static function enqueueAdminAssets(): void
    {
        wp_enqueue_style(
            'enterprise-plugin-admin',
            plugin_dir_url(__FILE__) . '../assets/css/admin.css',
            [],
            self::VERSION
        );
    }
}

AssetLoader::register();
