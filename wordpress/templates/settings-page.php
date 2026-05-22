<?php

declare(strict_types=1);

if (! defined('ABSPATH')) {
    exit;
}

/**
 * Settings page example.
 */
final class SettingsPage
{
    public const MENU_SLUG = 'enterprise-settings';

    /**
     * Registers hooks.
     *
     * @return void
     */
    public static function register(): void
    {
        add_action('admin_menu', [self::class, 'registerMenu']);
        add_action('admin_init', [self::class, 'registerSettings']);
    }

    /**
     * Registers admin menu.
     *
     * @return void
     */
    public static function registerMenu(): void
    {
        add_menu_page(
            esc_html__('Enterprise Settings', 'enterprise-plugin'),
            esc_html__('Enterprise Settings', 'enterprise-plugin'),
            'manage_options',
            self::MENU_SLUG,
            [self::class, 'renderPage']
        );
    }

    /**
     * Registers settings.
     *
     * @return void
     */
    public static function registerSettings(): void
    {
        register_setting(
            self::MENU_SLUG,
            'enterprise_api_endpoint',
            [
                'type' => 'string',
                'sanitize_callback' => 'esc_url_raw',
                'default' => '',
            ]
        );
    }

    /**
     * Renders settings page.
     *
     * @return void
     */
    public static function renderPage(): void
    {
        if (! current_user_can('manage_options')) {
            return;
        }

        ?>

        <div class="wrap">
            <h1>
                <?php echo esc_html__('Enterprise Settings', 'enterprise-plugin'); ?>
            </h1>

            <form method="post" action="options.php">
                <?php
                settings_fields(self::MENU_SLUG);
                do_settings_sections(self::MENU_SLUG);
                submit_button();
                ?>
            </form>
        </div>

        <?php
    }
}

SettingsPage::register();
