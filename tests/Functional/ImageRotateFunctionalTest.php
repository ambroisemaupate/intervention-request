<?php

declare(strict_types=1);

namespace AM\InterventionRequest\Tests\Functional;

/**
 * PHP 8.5 and 8.6 bundled libgd rotate differently: expected hashes depend on PHP version.
 */
class ImageRotateFunctionalTest extends InterventionRequestTestCase
{
    /**
     * @throws \Exception
     */
    public function test(): void
    {
        $expectedMd5 = match (true) {
            \PHP_VERSION_ID >= 80600 => 'd877fa8166e4f5bb1925c4f98fbd2112',
            \PHP_VERSION_ID >= 80500 => 'e122c0c515cb61fb0f1b76e9b61df940',
            default => 'ce3f33e05820b8409a0a6c0e86c4eee7',
        };
        $request = $this->generateRequest('http://localhost/assets/r115/rhino.webp');
        $response = $this->interventionRequest->handleRequest($request);
        $actualMd5 = $this->getResponseFileMd5($response);

        $this->assertEquals($expectedMd5, $actualMd5);
        $this->assertEquals(1, $response->headers->get('X-IR-First-Gen'));
    }

    /**
     * @throws \Exception
     */
    public function testWithTransparent(): void
    {
        $expectedMd5 = match (true) {
            \PHP_VERSION_ID >= 80600 => '412dfdfbcb555c03e504c3f3be72af3c',
            \PHP_VERSION_ID >= 80500 => 'f78c43ce124184844d3686b3f99e0330',
            default => '51b5d67ce0d7bbb2bb442181f6a7f521',
        };
        $request = $this->generateRequest('http://localhost/assets/r115-btransparent/testPNG.png');
        $response = $this->interventionRequest->handleRequest($request);
        $actualMd5 = $this->getResponseFileMd5($response);

        $this->assertEquals($expectedMd5, $actualMd5);
        $this->assertEquals(1, $response->headers->get('X-IR-First-Gen'));
    }

    /**
     * @throws \Exception
     */
    public function testWithBackgroundRed(): void
    {
        $expectedMd5 = match (true) {
            \PHP_VERSION_ID >= 80600 => '1f322713e5f206b0a763d6da67fd7c16',
            \PHP_VERSION_ID >= 80500 => 'f48a51cd60f681d7c2d94e717c67648a',
            default => '4121cc9b35f4149a18e543a542a7915d',
        };
        $request = $this->generateRequest('http://localhost/assets/r115-bff0000/rhino.webp');
        $response = $this->interventionRequest->handleRequest($request);
        $actualMd5 = $this->getResponseFileMd5($response);

        $this->assertEquals($expectedMd5, $actualMd5);
        $this->assertEquals(1, $response->headers->get('X-IR-First-Gen'));
    }
}
