<?php declare(strict_types=1);

namespace Navplan\User\Domain\Service;


interface ITokenService {
    const PURPOSE_SESSION = 'session';
    const PURPOSE_REGISTER = 'register';
    const PURPOSE_RESET_PW = 'reset_pw';

    function createToken(string $email, bool $rememberMe, string $purpose = self::PURPOSE_SESSION): string;

    function validateToken(string $token): bool;

    function getEmailFromToken(string $token, string $purpose = self::PURPOSE_SESSION): ?string;
}
