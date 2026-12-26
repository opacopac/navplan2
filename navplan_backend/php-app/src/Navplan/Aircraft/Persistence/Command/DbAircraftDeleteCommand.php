<?php declare(strict_types=1);

namespace Navplan\Aircraft\Persistence\Command;

use Navplan\Aircraft\Domain\Command\IAircraftDeleteCommand;
use Navplan\Aircraft\Domain\Command\IDistancePerformanceTableDeleteCommand;
use Navplan\Aircraft\Domain\Command\IWeightItemDeleteCommand;
use Navplan\Aircraft\Domain\Command\IWnbEnvelopeDeleteCommand;
use Navplan\Aircraft\Persistence\Model\DbTableAircraft;
use Navplan\System\Db\Domain\Service\IDbService;
use Navplan\System\DbQueryBuilder\Domain\Model\DbCondMulti;
use Navplan\System\DbQueryBuilder\Domain\Model\DbCondSimple;


readonly class DbAircraftDeleteCommand implements IAircraftDeleteCommand
{
    public function __construct(
        private IDbService $dbService,
        private IWeightItemDeleteCommand $weightItemDeleteCommand,
        private IWnbEnvelopeDeleteCommand $wnbEnvelopeDeleteCommand,
        private IDistancePerformanceTableDeleteCommand $distancePerformanceTableDeleteCommand
    )
    {
    }


    public function delete(int $aircraftId, int $userId): void
    {
        $t = new DbTableAircraft();

        // child rows must only be deleted for an aircraft owned by the user
        $checkQuery = $this->dbService->getQueryBuilder()
            ->selectAllFrom($t)
            ->where(
                DbCondMulti::all(
                    DbCondSimple::equals($t->colId(), $aircraftId),
                    DbCondSimple::equals($t->colIdUser(), $userId)
                )
            )
            ->build();
        $this->dbService->execSingleResultQuery($checkQuery, false, "aircraft not found");

        $this->dbService->beginTransaction();
        try {
            // delete performance tables
            $this->distancePerformanceTableDeleteCommand->deleteByAircraft($aircraftId);

            // delete w&b items
            $this->weightItemDeleteCommand->deleteByAircraft($aircraftId);

            // delete wnb envelopes
            $this->wnbEnvelopeDeleteCommand->deleteByAircraft($aircraftId);

            $dcb = $this->dbService->getDeleteCommandBuilder();
            $query = $dcb
                ->deleteFrom($t)
                ->where(
                    DbCondMulti::all(
                        DbCondSimple::equals($t->colId(), $aircraftId),
                        DbCondSimple::equals($t->colIdUser(), $userId)
                    )
                )
                ->build();

            $this->dbService->execCUDQuery($query, "error deleting aircraft");
            $this->dbService->commitTransaction();
        } catch (\Throwable $e) {
            $this->dbService->rollbackTransaction();
            throw $e;
        }
    }
}
