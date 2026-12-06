<?php

declare(strict_types=1);

namespace AM\InterventionRequest\Tests\Processor;

use AM\InterventionRequest\Processor\RotateProcessor;

final class ImageRotateProcessingTest extends ImageProcessingTestCase
{
    public function test(): void
    {
        // test with testPNG.png with rotate 20 and background transparent
        $this->processedImageHash(
            new RotateProcessor(),
            '/testPNG.png',
            // PHP 8.5 and 8.6 bundled libgd rotate differently
            match (true) {
                \PHP_VERSION_ID >= 80600 => 'a16105834065fb3fc70057932e985142',
                \PHP_VERSION_ID >= 80500 => 'f55197d34c165efa7b1674f32c4bd326',
                default => 'f96b9143c1571fbcde3abfb0a72e5ef3',
            },
            [
                'rotate' => '20',
                'background' => 'transparent',
            ],
        );
    }
}
