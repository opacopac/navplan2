<?php declare(strict_types=1);

namespace Navplan\Flightroute\Persistence\Command;

use Navplan\Flightroute\Domain\Command\IFlightrouteUpdateCommand;
use Navplan\Flightroute\Domain\Command\IWaypointsCreateCommand;
use Navplan\Flightroute\Domain\Command\IWaypointsDeleteCommand;
use Navplan\Flightroute\Domain\Model\Flightroute;
use Navplan\Flightroute\Persistence\Model\DbTableFlightroute;
use Navplan\System\Db\Domain\Service\IDbService;
use Navplan\System\Db\MySql\DbHelper;
use Navplan\System\DbQueryBuilder\Domain\Model\DbCondMulti;
use Navplan\System\DbQueryBuilder\Domain\Model\DbCondSimple;


class DbFlightrouteUpdateCommand implements IFlightrouteUpdateCommand
{
    public function __construct(
        private IDbService $dbService,
        private IWaypointsDeleteCommand $deleteWaypointsCommand,
        private IWaypointsCreateCommand $addWaypointsCommand
    )
    {
    }


    public function update(Flightroute $flightroute, int $userId): Flightroute
    {
        // child rows must only be touched for a flightroute owned by the user
        $this->assertOwner($flightroute->id, $userId);

        $this->dbService->beginTransaction();
        try {
            // update route
            $query = $this->getUpdateSql($flightroute, $userId);
            $this->dbService->execCUDQuery($query, "error updating flightroute");

            // update waypoints
            $this->deleteWaypointsCommand->deleteWaypoints($flightroute->id);
            $this->addWaypointsCommand->createWaypointsAndAlternate($flightroute);

            $this->dbService->commitTransaction();
        } catch (\Throwable $e) {
            $this->dbService->rollbackTransaction();
            throw $e;
        }

        return $flightroute;
    }


    private function assertOwner(int $flightrouteId, int $userId): void
    {
        $query = $this->dbService->getQueryBuilder()
            ->selectAllFrom(DbTableFlightroute::TABLE_NAME)
            ->where(DbCondMulti::all(
                DbCondSimple::equals(DbTableFlightroute::COL_ID, $flightrouteId),
                DbCondSimple::equals(DbTableFlightroute::COL_ID_USER, $userId)
            ))
            ->build();
        $this->dbService->execSingleResultQuery($query, false, "flightroute not found");
    }


    public function getUpdateSql(Flightroute $flightroute, int $userId): string
    {
        $query = "UPDATE " . DbTableFlightroute::TABLE_NAME . " SET ";
        $query .= join(", ", [
            DbTableFlightroute::COL_TITLE . "=" . DbHelper::getDbStringValue($this->dbService, $flightroute->title),
            DbTableFlightroute::COL_AC_SPEED . "=" . DbHelper::getDbFloatValue($flightroute->aircraftSpeed->getKt()),
            DbTableFlightroute::COL_AC_CONSUMPTION . "=" . DbHelper::getDbFloatValue($flightroute->aircraftConsumption->getLph()),
            DbTableFlightroute::COL_EXTRA_FUEL . "=" . DbHelper::getDbIntValue($flightroute->extraFuelMin),
            DbTableFlightroute::COL_CRUISE_ALT_FT . "=" . DbHelper::getDbFloatValue($flightroute->cruiseAltitude?->getFt()),
            DbTableFlightroute::COL_COMMENTS . "=" . DbHelper::getDbStringValue($this->dbService, $flightroute->comments),
            DbTableFlightroute::COL_SHARE_ID . "=" . DbHelper::getDbStringValue($this->dbService, $flightroute->shareId),
            DbTableFlightroute::COL_MD5_HASH . "=" . DbHelper::getDbStringValue($this->dbService, $flightroute->hash)
        ]);
        $query .= " WHERE " . DbTableFlightroute::COL_ID . "=" . DbHelper::getDbIntValue($flightroute->id);
        $query .= "  AND";
        $query .= " " . DbTableFlightroute::COL_ID_USER . "=" . DbHelper::getDbIntValue($userId);

        return $query;
    }
}
