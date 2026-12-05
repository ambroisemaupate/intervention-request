<?php

declare(strict_types=1);

namespace AM\InterventionRequest\Listener;

use AM\InterventionRequest\Event\RequestEvent;
use Symfony\Component\EventDispatcher\EventSubscriberInterface;

/**
 * Each request starts from the configured default progressive mode: the
 * effective mode only lives on the RequestEvent, never on this shared instance.
 */
final class ProgressiveSubscriber implements EventSubscriberInterface
{
    public function __construct(
        private readonly bool $progressive,
    ) {
    }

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

    public function onRequest(RequestEvent $requestEvent): void
    {
        if ($requestEvent->getRequest()->query->has('no_process')) {
            // Do not alter progressive at image file save. but allow to post-process optimizer to use progressive info.
            $requestEvent->setProgressive(false);

            return;
        }

        $progressive = $requestEvent->getRequest()->get('progressive', $this->progressive);
        if (\is_numeric($progressive)) {
            $progressive = match ((int) $progressive) {
                1 => true,
                0 => false,
                default => throw new \InvalidArgumentException('Progressive must be 1 or 0'),
            };
        }
        $requestEvent->setProgressive(\is_bool($progressive) ? $progressive : $this->progressive);
    }

    public function onRequestHandled(RequestEvent $requestEvent): void
    {
        $requestEvent->getResponse()?->headers->set('X-IR-Progressive', (string) $requestEvent->isProgressive());
    }
}
