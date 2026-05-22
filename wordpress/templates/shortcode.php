<?php

declare(strict_types=1);

if (! defined('ABSPATH')) {
    exit;
}

/**
 * Example shortcode renderer.
 */
final class ExampleShortcode
{
    public const TAG = 'enterprise_example';

    /**
     * Registers shortcode.
     *
     * @return void
     */
    public static function register(): void
    {
        add_shortcode(self::TAG, [self::class, 'render']);
    }

    /**
     * Renders shortcode.
     *
     * @param array<string, mixed> $attributes
     *
     * @return string
     */
    public static function render(array $attributes = []): string
    {
        $attributes = shortcode_atts([
            'title' => '',
        ], $attributes);

        $title = sanitize_text_field($attributes['title']);

        ob_start();
        ?>

        <div class="enterprise-shortcode">
            <h2>
                <?php echo esc_html($title); ?>
            </h2>
        </div>

        <?php

        return (string) ob_get_clean();
    }
}

ExampleShortcode::register();
