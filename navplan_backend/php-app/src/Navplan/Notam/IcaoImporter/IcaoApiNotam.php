<?php declare(strict_types=1);

namespace Navplan\Notam\IcaoImporter;


use Navplan\Common\StringNumberHelper;

class IcaoApiNotam
{
    private const string KEY_ID = "id";
    private const string KEY_ENTITY = "entity";
    private const string KEY_STATUS = "status";
    private const string KEY_QCODE = "Qcode";
    private const string KEY_AREA = "Area";
    private const string KEY_SUBAREA = "SubArea";
    private const string KEY_CONDITION = "Condition";
    private const string KEY_SUBJECT = "Subject";
    private const string KEY_MODIFIER = "Modifier";
    private const string KEY_MESSAGE = "message";
    private const string KEY_STARTDATE = "startdate";
    private const string KEY_ENDDATE = "enddate";
    private const string KEY_ALL = "all";
    private const string KEY_LOCATION = "location";
    private const string KEY_IS_ICAO = "isICAO";
    private const string KEY_CREATED = "Created";
    private const string KEY_KEY = "key";
    private const string KEY_TYPE = "type";
    private const string KEY_STATE_CODE = "StateCode";
    private const string KEY_STATE_NAME = "StateName";


    public function __construct(
        public string $id,            // ID of the NOTAM
        public ?string $entity,    // First 2 letters of the Q-code, if available
        public ?string $status,    // Last 2 letters of the Q-code, if available
        public ?string $qcode,     // Q-code of the NOTAM, if available
        public ?string $area,      // Decoded category first 2 letters of the Q-code
        public ?string $subarea,   // Decoded area of first 2 letters of the Q-code
        public ?string $condition, // Decoded sub-area of first 2 letters of the Q-code
        public ?string $subject,   // Decoded area of last 2 letters of the Q-code
        public ?string $modifier,  // Decoded sub-area of last 2 letters of the Q-code
        public ?string $message,   // Message part of the NOTAM, if available
        public string $startdate,  // Start datatime of the NOTAM
        public string $enddate,    // End datatime of the NOTAM, 100 years after startdate for permanent (PERM) notams
        public string $all,        // Full NOTAM
        public string $location,   // ICAO code of the location the NOTAM applies to
        public bool $isICAO,       // If the NOTAM is compliant with Doc ABC. If false, no Q-code decoding is available
        public string $created,    // Dattime the NOTAM was created
        public string $key,        // Concatenation of ID and Location to form unique id for all NOTAMS
        public string $type,       // Location type, either airspace or airport
        public string $stateCode,  // ISO 3-Letter code of the State
        public string $stateName,  // Name of the State
        public ?IcaoApiNotamQLine $qLine
    ) {
    }


    public static function fromJson(string $json): ?IcaoApiNotam
    {
        $content = json_decode($json, true);
        if ($content === null) {
            return null;
        }

        return new IcaoApiNotam(
            StringNumberHelper::parseStringOrError($content, self::KEY_ID),
            StringNumberHelper::parseStringOrNull($content, self::KEY_ENTITY),
            StringNumberHelper::parseStringOrNull($content, self::KEY_STATUS),
            StringNumberHelper::parseStringOrNull($content, self::KEY_QCODE),
            StringNumberHelper::parseStringOrNull($content, self::KEY_AREA),
            StringNumberHelper::parseStringOrNull($content, self::KEY_SUBAREA),
            StringNumberHelper::parseStringOrNull($content, self::KEY_CONDITION),
            StringNumberHelper::parseStringOrNull($content, self::KEY_SUBJECT),
            StringNumberHelper::parseStringOrNull($content, self::KEY_MODIFIER),
            StringNumberHelper::parseStringOrNull($content, self::KEY_MESSAGE),
            StringNumberHelper::parseStringOrError($content, self::KEY_STARTDATE),
            StringNumberHelper::parseStringOrError($content, self::KEY_ENDDATE),
            StringNumberHelper::parseStringOrError($content, self::KEY_ALL),
            StringNumberHelper::parseStringOrError($content, self::KEY_LOCATION),
            StringNumberHelper::parseBoolOrFalse($content, self::KEY_IS_ICAO),
            StringNumberHelper::parseStringOrError($content, self::KEY_CREATED),
            StringNumberHelper::parseStringOrError($content, self::KEY_KEY),
            StringNumberHelper::parseStringOrError($content, self::KEY_TYPE),
            StringNumberHelper::parseStringOrError($content, self::KEY_STATE_CODE),
            StringNumberHelper::parseStringOrError($content, self::KEY_STATE_NAME),
            self::tryParseQlineFromFullNotamText($content[self::KEY_ALL])
        );
    }


    public function getQcodeType(): ?string
    {
        return $this->qcode ? strtoupper(substr($this->qcode, 0, 2)) : null;
    }


    private static function tryParseQlineFromFullNotamText(string $notamText): ?IcaoApiNotamQLine {
        $lines = preg_split('/\r\n|\r|\n/', $notamText);

        foreach ($lines as $line) {
            $line = ltrim($line);
            if (str_starts_with($line, IcaoApiNotamQLine::Q_LINE_PREFIX)) {
                $qLineText = trim(substr($line, strlen(IcaoApiNotamQLine::Q_LINE_PREFIX)));
                return IcaoApiNotamQLine::tryParse($qLineText);
            }
        }

        return null;
    }
}
