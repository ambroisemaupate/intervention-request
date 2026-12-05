<?php

declare(strict_types=1);

namespace AM\InterventionRequest\Tests;

use AM\InterventionRequest\Configuration;
use AM\InterventionRequest\InterventionRequest;
use AM\InterventionRequest\LocalFileResolver;
use AM\InterventionRequest\ShortUrlExpander;
use PHPUnit\Framework\TestCase;
use Symfony\Component\Filesystem\Filesystem;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;

/**
 * The same InterventionRequest instance can serve many requests (worker mode):
 * each request starts from the default quality.
 */
class RequestDefaultsTest extends TestCase
{
    private string $cachePath;

    protected function setUp(): void
    {
        $this->cachePath = __DIR__ . '/temp/request-defaults';
        (new Filesystem())->mkdir($this->cachePath);
    }

    protected function tearDown(): void
    {
        (new Filesystem())->remove($this->cachePath);
    }

    private function createInterventionRequest(): InterventionRequest
    {
        $conf = new Configuration();
        $conf->setJpegoptimPath(null);
        $conf->setPngquantPath(null);
        $conf->setGcProbability(0);
        $conf->setTtl(0);
        $conf->setResponseTtl(0);
        $conf->setCachePath($this->cachePath);
        $conf->setUsePassThroughCache(false);
        $conf->setImagesPath(dirname(__DIR__) . '/web/images');
        $conf->setUseFileChecksum(false);
        $conf->setDriver('gd');
        $conf->setDefaultQuality(80);

        return new InterventionRequest($conf, new LocalFileResolver($conf->getImagesPath()));
    }

    private function handle(InterventionRequest $interventionRequest, string $url): Response
    {
        $request = Request::create($url);
        $expander = new ShortUrlExpander($request);
        $expander->setIgnorePath('/assets');
        $params = $expander->parsePathInfo();
        if (null !== $params) {
            $expander->injectParamsToRequest($params['queryString'], $params['filename']);
        }
        $interventionRequest->handleRequest($request);

        return $interventionRequest->getResponse($request);
    }

    public function testEachRequestStartsFromDefaultQuality(): void
    {
        $interventionRequest = $this->createInterventionRequest();

        $first = $this->handle($interventionRequest, 'http://localhost/assets/w20-q10/rhino.jpg');
        $this->assertEquals('10', $first->headers->get('X-IR-Quality'));

        $second = $this->handle($interventionRequest, 'http://localhost/assets/w21/rhino.jpg');
        $this->assertEquals('80', $second->headers->get('X-IR-Quality'));

        // Same image as an explicit default quality request.
        $reference = $this->handle($this->createInterventionRequest(), 'http://localhost/assets/w21-q80/rhino.jpg');
        $this->assertEquals(md5((string) $reference->getContent()), md5((string) $second->getContent()));
    }

    public function testNoProcessRequestDoesNotChangeDefaultQuality(): void
    {
        $interventionRequest = $this->createInterventionRequest();

        $this->handle($interventionRequest, 'http://localhost/assets/n1/rhino.jpg');

        $second = $this->handle($interventionRequest, 'http://localhost/assets/w21/rhino.jpg');
        $this->assertEquals('80', $second->headers->get('X-IR-Quality'));
    }
}
