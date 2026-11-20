///|
pub extend ReferenceSmokeReport with @debug.Debug::{to_repr}

///|
pub extend ReferenceSmokeReport with Eq::{not_equal, equal}

///|
pub extend ReferenceSmokeError with @debug.Debug::{to_repr}

///|
pub extend ReferenceSmokeError with Eq::{not_equal, equal}
