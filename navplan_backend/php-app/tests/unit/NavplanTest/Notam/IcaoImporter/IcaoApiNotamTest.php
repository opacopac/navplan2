<?php declare(strict_types=1);

namespace NavplanTest\Notam\IcaoImporter;

use Navplan\Notam\IcaoImporter\IcaoApiNotam;
use PHPUnit\Framework\TestCase;


class IcaoApiNotamTest extends TestCase
{
    const string JSON = '{
        "id": "B2096\/26",
        "entity": "QM",
        "status": "XL",
        "Qcode": "MXLC",
        "Area": "AGA",
        "SubArea": "Movement and Landing Area",
        "Condition": "TODO",
        "Subject": "Taxiway",
        "Modifier": "Closed",
        "message": "TWY E CLSD.",
        "startdate": "2026-12-04T16:25:00.000Z",
        "enddate": "2027-01-31T23:59:00.000Z",
        "all": "B2096\/26 NOTAMN\r Q) LSAS\/QMXLC\/IV\/BO\/A\/000\/999\/4655N00730E005\r A) LSZB B) 2612041625 C) 2701312359\r E) TWY E CLSD.",
        "location": "LSZB",
        "isICAO": true,
        "Created": "2026-12-04T16:25:00.000Z",
        "key": "B2096\/26-LSZB",
        "type": "airport",
        "StateCode": "CHE",
        "StateName": "Switzerland"
    }';


    public function test_fromJson_parses_all_fields()
    {
        $result = IcaoApiNotam::fromJson(self::JSON);

        $this->assertNotNull($result);

        $this->assertEquals("B2096/26", $result->id);
        $this->assertEquals("QM", $result->entity);
        $this->assertEquals("XL", $result->status);
        $this->assertEquals("MXLC", $result->qcode);
        $this->assertEquals("AGA", $result->area);
        $this->assertEquals("Movement and Landing Area", $result->subarea);
        $this->assertEquals("TODO", $result->condition);
        $this->assertEquals("Taxiway", $result->subject);
        $this->assertEquals("Closed", $result->modifier);
        $this->assertEquals("TWY E CLSD.", $result->message);
        $this->assertEquals("2026-12-04T16:25:00.000Z", $result->startdate);
        $this->assertEquals("2027-01-31T23:59:00.000Z", $result->enddate);
        $this->assertEquals("LSZB", $result->location);
        $this->assertTrue($result->isICAO);
        $this->assertEquals("2026-12-04T16:25:00.000Z", $result->created);
        $this->assertEquals("B2096/26-LSZB", $result->key);
        $this->assertEquals("airport", $result->type);
        $this->assertEquals("CHE", $result->stateCode);
        $this->assertEquals("Switzerland", $result->stateName);
        $this->assertNotNull($result->qLine);
        $this->assertEquals("LSAS", $result->qLine->firCode);
        $this->assertEquals("QMXLC", $result->qLine->notamCode);
    }
}
