///|
pub extend BlockTableLimitRule with @debug.Debug::{to_repr}

///|
pub extend BlockTableLimitRule with Eq::{not_equal, equal}

///|
pub extend BlockTableIdentity with @debug.Debug::{to_repr}

///|
pub extend BlockTableIdentity with Eq::{not_equal, equal}

///|
pub extend BlockTableInvariantRule with @debug.Debug::{to_repr}

///|
pub extend BlockTableInvariantRule with Eq::{not_equal, equal}

///|
pub extend BlockTableError with @debug.Debug::{to_repr}

///|
pub extend BlockTableError with Eq::{not_equal, equal}

///|
pub extend BlockTableId with @debug.Debug::{to_repr}

///|
pub extend BlockTableId with Eq::{not_equal, equal}

///|
pub extend BlockTableId with Hash::{hash, hash_combine}

///|
pub extend BlockTableLimits with @debug.Debug::{to_repr}

///|
pub extend BlockTableLimits with Eq::{not_equal, equal}

///|
pub extend BlockTableResidency with @debug.Debug::{to_repr}

///|
pub extend BlockTableResidency with Eq::{not_equal, equal}

///|
pub extend BlockTableSlotSnapshot with @debug.Debug::{to_repr}

///|
pub extend BlockTableSlotSnapshot with Eq::{not_equal, equal}

///|
pub extend BlockTableSnapshot with @debug.Debug::{to_repr}

///|
pub extend BlockTableSnapshot with Eq::{not_equal, equal}
