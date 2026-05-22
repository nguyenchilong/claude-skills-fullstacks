<?php

declare(strict_types=1);

namespace EnterprisePlugin\Tests;

use PHPUnit\Framework\TestCase;

/**
 * Example PHPUnit test.
 */
final class ExampleServiceTest extends TestCase
{
    /**
     * Tests value equality.
     *
     * @return void
     */
    public function testExampleAssertion(): void
    {
        $expected = 'enterprise';
        $actual   = 'enterprise';

        self::assertSame($expected, $actual);
    }

    /**
     * Tests array structure.
     *
     * @return void
     */
    public function testArrayStructure(): void
    {
        $response = [
            'success' => true,
            'data'    => [],
        ];

        self::assertArrayHasKey('success', $response);
        self::assertArrayHasKey('data', $response);
    }

    /**
     * Tests validation behavior.
     *
     * @return void
     */
    public function testValidation(): void
    {
        $value = sanitize_text_field('<script>alert(1)</script>');

        self::assertStringNotContainsString('<script>', $value);
    }
}
