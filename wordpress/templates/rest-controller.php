<?php

declare(strict_types=1);

namespace EnterprisePlugin\Rest;

use WP_Error;
use WP_REST_Request;
use WP_REST_Response;

if (! defined('ABSPATH')) {
    exit;
}

/**
 * Enterprise REST controller.
 */
final class RestController
{
    public const API_NAMESPACE = 'enterprise/v1';

    public const ROUTE_ITEMS = '/items';

    /**
     * Registers routes.
     *
     * @return void
     */
    public static function registerRoutes(): void
    {
        register_rest_route(
            self::API_NAMESPACE,
            self::ROUTE_ITEMS,
            [
                [
                    'methods'             => 'GET',
                    'callback'            => [self::class, 'getItems'],
                    'permission_callback' => [self::class, 'permissions'],
                    'args'                => [
                        'cursor' => [
                            'required'          => false,
                            'sanitize_callback' => 'sanitize_text_field',
                        ],
                        'limit' => [
                            'required'          => false,
                            'sanitize_callback' => 'absint',
                        ],
                    ],
                ],
            ]
        );
    }

    /**
     * Validates permissions.
     *
     * @return bool
     */
    public static function permissions(): bool
    {
        return current_user_can('read');
    }

    /**
     * Returns paginated items.
     *
     * @param WP_REST_Request $request
     *
     * @return WP_REST_Response|WP_Error
     */
    public static function getItems(WP_REST_Request $request)
    {
        $cursor = sanitize_text_field(
            (string) $request->get_param('cursor')
        );

        $limit = absint(
            (int) $request->get_param('limit')
        );

        if ($limit <= 0) {
            $limit = 20;
        }

        $items = [
            [
                'id'    => 1,
                'title' => 'Example Item',
            ],
        ];

        return new WP_REST_Response([
            'success' => true,
            'data'    => [
                'items'       => $items,
                'next_cursor' => $cursor,
            ],
        ]);
    }
}

add_action(
    'rest_api_init',
    [RestController::class, 'registerRoutes']
);
