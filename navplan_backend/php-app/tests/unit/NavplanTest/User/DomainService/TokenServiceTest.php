<?php declare(strict_types=1);

namespace NavplanTest\User\DomainService;

use Navplan\User\Domain\Model\TokenCredentials;
use Navplan\User\Domain\Service\TokenService;
use PHPUnit\Framework\TestCase;
use ReallySimpleJWT\Token;


class TokenServiceTest extends TestCase {
    private const SECRET = "Test-Secret!1234abcd";
    private const ISSUER = "navplan.ch";

    private TokenService $tokenService;


    protected function setUp(): void {
        $this->tokenService = new TokenService(new TokenCredentials(self::SECRET, self::ISSUER));
    }


    public function test_createToken() {
        $email = "test@navplan.ch";
        $token1 = $this->tokenService->createToken($email, FALSE);
        $token2 = $this->tokenService->createToken($email, TRUE);
        $emailFromToken1 = $this->tokenService->getEmailFromToken($token1);
        $emailFromToken2 = $this->tokenService->getEmailFromToken($token2);

        $this->assertEquals($email, $emailFromToken1);
        $this->assertEquals($email, $emailFromToken2);
        // TODO: check validity duration
    }


    public function test_validateToken() {
        $email = "test@navplan.ch";
        $token1 = $this->tokenService->createToken($email, FALSE);
        $token2 = "xxx" . $token1;
        $token3 = "";

        $this->assertTrue($this->tokenService->validateToken($token1));
        $this->assertFalse($this->tokenService->validateToken($token2));
        $this->assertFalse($this->tokenService->validateToken($token3));
    }


    public function test_getEmailFromToken() {
        $email = "test@navplan.ch";
        $token1 = $this->tokenService->createToken($email, FALSE);
        $token2 = "xxx.yyy.zzz";
        $token3 = "";

        $this->assertEquals($email, $this->tokenService->getEmailFromToken($token1));
        $this->assertEquals(NULL, $this->tokenService->getEmailFromToken($token2));
        $this->assertEquals(NULL, $this->tokenService->getEmailFromToken($token3));
    }


    public function test_validateToken_rejects_expired_token() {
        $token = Token::customPayload([
            TokenService::JWT_USER_ID_KEY => "test@navplan.ch",
            'exp' => time() - 60,
            'iss' => self::ISSUER,
        ], self::SECRET);

        $this->assertFalse($this->tokenService->validateToken($token));
        $this->assertNull($this->tokenService->getEmailFromToken($token));
    }


    public function test_validateToken_rejects_token_without_exp() {
        $token = Token::customPayload([
            TokenService::JWT_USER_ID_KEY => "test@navplan.ch",
            'iss' => self::ISSUER,
        ], self::SECRET);

        $this->assertFalse($this->tokenService->validateToken($token));
    }


    public function test_validateToken_rejects_wrong_issuer() {
        $token = Token::customPayload([
            TokenService::JWT_USER_ID_KEY => "test@navplan.ch",
            'exp' => time() + 3600,
            'iss' => "evil.example",
        ], self::SECRET);

        $this->assertFalse($this->tokenService->validateToken($token));
    }
}
