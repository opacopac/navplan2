<?php declare(strict_types=1);

namespace Navplan\User\Domain\Service;

use Exception;
use InvalidArgumentException;
use Navplan\User\Domain\Model\TokenCredentials;
use ReallySimpleJWT\Token;


class TokenService implements ITokenService {
    const JWT_SHORT_EXP_TIME_DAYS = 1;
    const JWT_LONG_EXP_TIME_DAYS = 90;
    const JWT_LINK_EXP_TIME_MINUTES = 60;
    const JWT_USER_ID_KEY = "user_id";
    const JWT_PURPOSE_KEY = "purpose";


    public function __construct(private readonly TokenCredentials $tokenCredentials) {
    }


    public function createToken(string $email, bool $rememberMe, string $purpose = self::PURPOSE_SESSION): string {
        if (!$this->tokenCredentials->jwt_secret || !$this->tokenCredentials->jwt_issuer) {
            throw new InvalidArgumentException('jwt_secret, jwt_issuer missing');
        }

        if ($purpose === self::PURPOSE_SESSION) {
            $validSeconds = ($rememberMe ? self::JWT_LONG_EXP_TIME_DAYS : self::JWT_SHORT_EXP_TIME_DAYS) * 24 * 3600;
        } else {
            $validSeconds = self::JWT_LINK_EXP_TIME_MINUTES * 60;
        }

        return Token::customPayload([
            self::JWT_USER_ID_KEY => $email,
            self::JWT_PURPOSE_KEY => $purpose,
            'exp' => time() + $validSeconds,
            'iss' => $this->tokenCredentials->jwt_issuer,
        ], $this->tokenCredentials->jwt_secret);
    }


    public function validateToken(string $token): bool {
        try {
            if (!Token::validate($token, $this->tokenCredentials->jwt_secret)
                || !Token::validateExpiration($token)
            ) {
                return FALSE;
            }

            $payload = Token::getPayload($token);
            return ($payload['iss'] ?? NULL) === $this->tokenCredentials->jwt_issuer;
        } catch(Exception $ex) {
            return FALSE;
        }
    }


    public function getEmailFromToken(string $token, string $purpose = self::PURPOSE_SESSION): ?string {
        if (!$token || !self::validateToken($token)) {
            return NULL;
        }

        $payload = Token::getPayload($token);

        // tokens issued before the purpose claim existed are session tokens
        $tokenPurpose = $payload[self::JWT_PURPOSE_KEY] ?? self::PURPOSE_SESSION;
        if ($tokenPurpose !== $purpose) {
            return NULL;
        }

        return $payload[self::JWT_USER_ID_KEY] ?? NULL;
    }
}
