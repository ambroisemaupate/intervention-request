<?php

declare(strict_types=1);

namespace AM\InterventionRequest\Tests\Functional;

/**
 * The same InterventionRequest instance can serve many requests (worker mode):
 * each request starts from the default quality and progressive mode.
 */
class RequestDefaultsFunctionalTest extends InterventionRequestTestCase
{
    public function testEachRequestStartsFromDefaults(): void
    {
        $first = $this->interventionRequest->handleRequest(
            $this->generateRequest('http://localhost/assets/w20-q10-p1/rhino.jpg')
        );
        $this->assertEquals('10', $first->headers->get('X-IR-Quality'));
        $this->assertEquals('1', $first->headers->get('X-IR-Progressive'));

        $second = $this->interventionRequest->handleRequest(
            $this->generateRequest('http://localhost/assets/w21/rhino.jpg')
        );
        $this->assertEquals('80', $second->headers->get('X-IR-Quality'));
        $this->assertEquals('', $second->headers->get('X-IR-Progressive'));

        // Same image as an explicit default quality, non-progressive request.
        $this->setUp();
        $reference = $this->interventionRequest->handleRequest(
            $this->generateRequest('http://localhost/assets/w21-q80-p0/rhino.jpg')
        );
        $this->assertEquals($this->getResponseFileMd5($reference), $this->getResponseFileMd5($second));
    }

    public function testNoProcessRequestDoesNotChangeDefaults(): void
    {
        $this->interventionRequest->handleRequest(
            $this->generateRequest('http://localhost/assets/n1/rhino.jpg')
        );

        $second = $this->interventionRequest->handleRequest(
            $this->generateRequest('http://localhost/assets/w21/rhino.jpg')
        );
        $this->assertEquals('80', $second->headers->get('X-IR-Quality'));
    }
}
