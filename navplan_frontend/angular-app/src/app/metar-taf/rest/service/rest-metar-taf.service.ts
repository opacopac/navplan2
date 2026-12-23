import {Injectable} from '@angular/core';
import {HttpClient} from '@angular/common/http';
import {Observable} from 'rxjs/internal/Observable';
import {catchError, map} from 'rxjs/operators';
import {throwError} from 'rxjs';
import {LoggingService} from '../../../system/domain/service/logging/logging.service';
import {Extent2d} from '../../../geo-physics/domain/model/geometry/extent2d';
import {MetarTaf} from '../../domain/model/metar-taf';
import {IRestMetarTafResponse} from '../model/i-rest-metar-taf-response';
import {RestMetarTafConverter} from '../model/rest-metar-taf-converter';
import {environment} from '../../../../environments/environment';
import {IMetarTafRepoService} from '../../domain/service/i-metar-taf-repo.service';
import {StringnumberHelper} from "../../../system/domain/service/stringnumber/stringnumber-helper";


@Injectable()
export class RestMetarTafService implements IMetarTafRepoService {
    constructor(private http: HttpClient) {
    }


    public load(extent: Extent2d): Observable<MetarTaf[]> {
        const bbox = StringnumberHelper.roundToDigits(extent.minLat, 6) + ','
            + StringnumberHelper.roundToDigits(extent.minLon, 6) + ','
            + StringnumberHelper.roundToDigits(extent.maxLat, 6) + ','
            + StringnumberHelper.roundToDigits(extent.maxLon, 6);
        const url = environment.metarTafBaseUrl + '?bbox=' + encodeURIComponent(bbox);
        return this.http.get<IRestMetarTafResponse>(url)
            .pipe(
                map(response => RestMetarTafConverter.listFromRest(response)),
                catchError(error => {
                    LoggingService.logResponseError('ERROR reading METAR/TAF!', error);
                    return throwError(error);
                }),
            );
    }
}
