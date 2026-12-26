<?php declare(strict_types=1);

namespace Navplan\Flightroute\Persistence\Command;

use Navplan\Flightroute\Domain\Command\IFlightrouteDeleteCommand;
use Navplan\Flightroute\Domain\Command\IWaypointsDeleteCommand;
use Navplan\Flightroute\Persistence\Model\DbTableFlightroute;
use Navplan\System\Db\Domain\Service\IDbService;
use Navplan\System\DbQueryBuilder\Domain\Model\DbCondMulti;
use Navplan\System\DbQueryBuilder\Domain\Model\DbCondSimple;


class DbFlightrouteDeleteCommand implements IFlightrouteDeleteCommand
{
    public function __construct(
        private IDbService $dbService,
        private IWaypointsDeleteCommand $deleteWaypointsCommand
    )
    {
    }


    public function delete(int $flightrouteId, int $userId)
    {
        // child rows must only be deleted for a flightroute owned by the user
        $checkQuery = $this->dbService->getQueryBuilder()
            ->selectAllFrom(DbTableFlightroute::TABLE_NAME)
            ->where(DbCondMulti::all(
                DbCondSimple::equals(DbTableFlightroute::COL_ID, $flightrouteId),
                DbCondSimple::equals(DbTableFlightroute::COL_ID_USER, $userId)
            ))
            ->build();
        $this->dbService->execSingleResultQuery($checkQuery, false, "flightroute not found");

        $this->dbService->beginTransaction();
        try {
            $this->deleteWaypointsCommand->deleteWaypoints($flightrouteId);

            $t = new DbTableFlightroute();
            $query = $this->dbService->getDeleteCommandBuilder()
                ->deleteFrom($t)
                ->where(DbCondMulti::all(
                    DbCondSimple::equals($t->colId(), $flightrouteId),
                    DbCondSimple::equals($t->colIdUser(), $userId)
                ))
                ->build();
            $this->dbService->execCUDQuery($query, "error deleting flightroute");

            $this->dbService->commitTransaction();
        } catch (\Throwable $e) {
            $this->dbService->rollbackTransaction();
            throw $e;
        }
    }
}
