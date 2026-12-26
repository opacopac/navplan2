<?php declare(strict_types=1);

namespace NavplanTest\AerodromeChart;

use InvalidArgumentException;
use Navplan\AerodromeChart\Domain\Command\IAirportChartCreateCommand;
use Navplan\AerodromeChart\Domain\Command\IAirportChartDeleteCommand;
use Navplan\AerodromeChart\Domain\Model\AirportChart;
use Navplan\AerodromeChart\Domain\Query\IAirportChartByAirportQuery;
use Navplan\AerodromeChart\Domain\Query\IAirportChartByIdQuery;
use Navplan\AerodromeChart\Domain\Service\AirportChartService;
use Navplan\AerodromeChart\Domain\Service\IAerodromeChartConfig;
use Navplan\AerodromeChart\Domain\Service\ISwissGridChartTransformerService;
use Navplan\System\Domain\Service\IFileService;
use Navplan\System\Domain\Service\IImageService;
use Navplan\User\Domain\Model\User;
use Navplan\User\Domain\Service\IUserService;
use PHPUnit\Framework\MockObject\MockObject;
use PHPUnit\Framework\TestCase;
use ReflectionClass;


class AirportChartServiceTest extends TestCase
{
    private const USER_ID = 7;

    private IFileService&MockObject $fileService;
    private IAirportChartByIdQuery&MockObject $byIdQuery;
    private IAirportChartDeleteCommand&MockObject $deleteCommand;
    private AirportChartService $service;


    protected function setUp(): void
    {
        $config = $this->createStub(IAerodromeChartConfig::class);
        $config->method('getChartBaseDir')->willReturn('/charts/');
        $userService = $this->createStub(IUserService::class);
        $userService->method('getUserOrThrow')->willReturn(new User(self::USER_ID, 'token', 'a@b.ch', 'hash', false));
        $this->fileService = $this->createMock(IFileService::class);
        $this->byIdQuery = $this->createMock(IAirportChartByIdQuery::class);
        $this->deleteCommand = $this->createMock(IAirportChartDeleteCommand::class);

        $this->service = new AirportChartService(
            $config,
            $this->fileService,
            $this->createStub(IImageService::class),
            $userService,
            $this->createStub(ISwissGridChartTransformerService::class),
            $this->byIdQuery,
            $this->createStub(IAirportChartByAirportQuery::class),
            $this->createStub(IAirportChartCreateCommand::class),
            $this->deleteCommand
        );
    }


    private function createChart(?int $userId, string $filename): AirportChart
    {
        $chart = (new ReflectionClass(AirportChart::class))->newInstanceWithoutConstructor();
        $chart->userId = $userId;
        $chart->filename = $filename;

        return $chart;
    }


    public function test_deleteAdChart_public_chart_is_rejected_and_file_kept()
    {
        $this->byIdQuery->method('read')->willReturn($this->createChart(null, 'official.png'));
        $this->fileService->expects($this->never())->method('delete');
        $this->deleteCommand->expects($this->never())->method('delete');

        $this->expectException(InvalidArgumentException::class);
        $this->service->deleteAdChart(1, 'token');
    }


    public function test_deleteAdChart_own_chart_deletes_db_row_then_file()
    {
        $this->byIdQuery->method('read')->willReturn($this->createChart(self::USER_ID, 'mine.png'));
        $calls = [];
        $this->deleteCommand->expects($this->once())->method('delete')->with(1, self::USER_ID)
            ->willReturnCallback(function () use (&$calls) { $calls[] = 'db'; return true; });
        $this->fileService->expects($this->once())->method('delete')->with('/charts/mine.png')
            ->willReturnCallback(function () use (&$calls) { $calls[] = 'file'; return true; });

        $this->assertTrue($this->service->deleteAdChart(1, 'token'));
        $this->assertEquals(['db', 'file'], $calls);
    }
}
