///|
pub extend ReferenceLimitField with @debug.Debug::{to_repr}

///|
pub extend ReferenceLimitField with Eq::{not_equal, equal}

///|
pub extend ReferenceShapeRule with @debug.Debug::{to_repr}

///|
pub extend ReferenceShapeRule with Eq::{not_equal, equal}

///|
pub extend ReferenceValueRole with @debug.Debug::{to_repr}

///|
pub extend ReferenceValueRole with Eq::{not_equal, equal}

///|
pub extend ReferenceKernelError with @debug.Debug::{to_repr}

///|
pub extend ReferenceKernelError with Eq::{not_equal, equal}

///|
pub extend ReferenceLimits with @debug.Debug::{to_repr}

///|
pub extend ReferenceLimits with Eq::{not_equal, equal}

///|
pub extend Activation with @debug.Debug::{to_repr}

///|
pub extend Activation with Eq::{not_equal, equal}

///|
pub extend Tensor with @debug.Debug::{to_repr}

///|
pub extend Tensor with Eq::{not_equal, equal}
