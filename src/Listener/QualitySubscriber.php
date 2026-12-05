<?php

declare(strict_types=1);

namespace AM\InterventionRequest\Listener;

use AM\InterventionRequest\Event\RequestEvent;
use Symfony\Component\EventDispatcher\EventSubscriberInterface;

/**
 * Each request starts from the configured default quality: the effective
 * quality only lives on the RequestEvent, never on this shared instance.
 */
final class QualitySubscriber implements EventSubscriberInterface
{
    private int $quality;

    /**
     * @param int $quality
     */
    public function __construct(int $quality)
    {
        $this->setQuality($quality);
    }

    /**
     * @inheritDoc
     */
    public static function getSubscribedEvents(): array
    {
        return [
            RequestEvent::class => [
                ['onRequest', 100],
                // After every response producer
                ['onRequestHandled', -1000],
            ],
        ];
    }

    /**
     * Sets the default quality.
     *
     * @param int $quality
     * @return QualitySubscriber
     */
    public function setQuality(int $quality): QualitySubscriber
    {
        $this->quality = self::validate($quality);
        return $this;
    }

    private static function validate(int $quality): int
    {
        if ($quality > 100 || $quality <= 0) {
            throw new \InvalidArgumentException('Quality must be between 1 and 100');
        }
        return $quality;
    }

    /**
     * @param RequestEvent $requestEvent
     * @return void
     */
    public function onRequest(RequestEvent $requestEvent): void
    {
        if ($requestEvent->getRequest()->query->has('no_process')) {
            // Do not alter quality at image file save. but allow to post-process optimizer to use quality info.
            $requestEvent->setQuality(100);
            return;
        }

        $quality = $requestEvent->getRequest()->get('quality', $this->quality);
        $requestEvent->setQuality(
            \is_numeric($quality) ? self::validate(intval($quality)) : $this->quality
        );
    }

    /**
     * @param RequestEvent $requestEvent
     * @return void
     */
    public function onRequestHandled(RequestEvent $requestEvent): void
    {
        $requestEvent->getResponse()?->headers->set('X-IR-Quality', (string) $requestEvent->getQuality());
    }
}
