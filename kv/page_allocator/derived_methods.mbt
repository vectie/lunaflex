///|
pub extend PageAllocatorLimitRule with @debug.Debug::{to_repr}

///|
pub extend PageAllocatorLimitRule with Eq::{not_equal, equal}

///|
pub extend PageReferenceKind with @debug.Debug::{to_repr}

///|
pub extend PageReferenceKind with Eq::{not_equal, equal}

///|
pub extend PageAllocatorIdentity with @debug.Debug::{to_repr}

///|
pub extend PageAllocatorIdentity with Eq::{not_equal, equal}

///|
pub extend PageAllocatorInvariantRule with @debug.Debug::{to_repr}

///|
pub extend PageAllocatorInvariantRule with Eq::{not_equal, equal}

///|
pub extend PageAllocatorError with @debug.Debug::{to_repr}

///|
pub extend PageAllocatorError with Eq::{not_equal, equal}

///|
pub extend PageAllocatorLimits with @debug.Debug::{to_repr}

///|
pub extend PageAllocatorLimits with Eq::{not_equal, equal}

///|
pub extend PageId with @debug.Debug::{to_repr}

///|
pub extend PageId with Eq::{not_equal, equal}

///|
pub extend PageId with Hash::{hash, hash_combine}

///|
pub extend PageResidency with @debug.Debug::{to_repr}

///|
pub extend PageResidency with Eq::{not_equal, equal}

///|
pub extend PageSnapshot with @debug.Debug::{to_repr}

///|
pub extend PageSnapshot with Eq::{not_equal, equal}

///|
pub extend PageAllocatorSnapshot with @debug.Debug::{to_repr}

///|
pub extend PageAllocatorSnapshot with Eq::{not_equal, equal}
