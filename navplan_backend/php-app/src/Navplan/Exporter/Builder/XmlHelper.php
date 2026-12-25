<?php declare(strict_types=1);

namespace Navplan\Exporter\Builder;


class XmlHelper {
    public static function escape(?string $value): string {
        return htmlspecialchars($value ?? '', ENT_XML1 | ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    }
}
