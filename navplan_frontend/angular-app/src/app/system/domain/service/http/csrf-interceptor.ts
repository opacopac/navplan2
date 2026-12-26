import {HttpInterceptorFn} from '@angular/common/http';
import {environment} from '../../../../../environments/environment';


// state-changing requests to our own API carry a custom header; cross-site forms cannot set it (CSRF protection)
export const csrfInterceptor: HttpInterceptorFn = (req, next) => {
    const isStateChanging = req.method !== 'GET' && req.method !== 'HEAD' && req.method !== 'OPTIONS';

    if (isStateChanging && req.url.startsWith(environment.apiBaseUrl)) {
        return next(req.clone({setHeaders: {'X-Requested-With': 'XMLHttpRequest'}}));
    }

    return next(req);
};
