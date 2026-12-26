<?php declare(strict_types=1);

namespace Navplan\Flightroute\Persistence\Model;

use Navplan\System\DbQueryBuilder\Domain\Model\DbCol;
use Navplan\System\DbQueryBuilder\Domain\Model\DbColType;
use Navplan\System\DbQueryBuilder\Domain\Model\DbTable;


class DbTableFlightroute extends DbTable {
    public const TABLE_NAME = "navplan";
    public const COL_ID = "id";
    public const COL_ID_USER = "user_id";
    public const COL_SHARE_ID = "share_id";
    public const COL_MD5_HASH = "md5_hash";
    public const COL_TITLE = "title";
    public const COL_AC_SPEED = "aircraft_speed";
    public const COL_AC_CONSUMPTION = "aircraft_consumption";
    public const COL_EXTRA_FUEL = "extra_fuel";
    public const COL_CRUISE_ALT_FT = "cruise_alt_ft";
    public const COL_COMMENTS = "comments";


    // only the columns used by the query builder so far
    public function __construct(?string $alias = null)
    {
        parent::__construct(self::TABLE_NAME, $alias);
        $this->addCol(self::COL_ID, DbColType::INT);
        $this->addCol(self::COL_ID_USER, DbColType::INT);
    }


    public function colId(): DbCol
    {
        return self::getCol(self::COL_ID);
    }


    public function colIdUser(): DbCol
    {
        return self::getCol(self::COL_ID_USER);
    }
}
