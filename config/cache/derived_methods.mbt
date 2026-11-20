///|
pub extend CacheField with @debug.Debug::{to_repr}

///|
pub extend CacheField with Eq::{not_equal, equal}

///|
pub extend CacheIssue with @debug.Debug::{to_repr}

///|
pub extend CacheIssue with Eq::{not_equal, equal}

///|
pub extend CacheConfigError with @debug.Debug::{to_repr}

///|
pub extend CacheConfigError with Eq::{not_equal, equal}

///|
pub extend CacheConfig with @debug.Debug::{to_repr}

///|
pub extend CacheConfig with Eq::{not_equal, equal}
