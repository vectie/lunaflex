///|
pub extend ContentDigest with @debug.Debug::{to_repr}

///|
pub extend ContentDigest with Eq::{not_equal, equal}

///|
pub extend PlanDigest with @debug.Debug::{to_repr}

///|
pub extend PlanDigest with Eq::{not_equal, equal}

///|
pub extend ModelIdentity with @debug.Debug::{to_repr}

///|
pub extend ModelIdentity with Eq::{not_equal, equal}

///|
pub extend ModelDType with @debug.Debug::{to_repr}

///|
pub extend ModelDType with Eq::{not_equal, equal}

///|
pub extend ModelDimension with @debug.Debug::{to_repr}

///|
pub extend ModelDimension with Eq::{not_equal, equal}

///|
pub extend HeadRelationship with @debug.Debug::{to_repr}

///|
pub extend HeadRelationship with Eq::{not_equal, equal}

///|
pub extend ModelSpecError with @debug.Debug::{to_repr}

///|
pub extend ModelSpecError with Eq::{not_equal, equal}

///|
pub extend LlamaModelSpec with @debug.Debug::{to_repr}

///|
pub extend LlamaModelSpec with Eq::{not_equal, equal}

///|
pub extend LlamaModelMetadata with @debug.Debug::{to_repr}

///|
pub extend LlamaModelMetadata with Eq::{not_equal, equal}
