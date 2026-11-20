///|
pub extend DriverAvailability with @debug.Debug::{to_repr}

///|
pub extend DriverAvailability with Eq::{not_equal, equal}

///|
pub extend DriverInventory with @debug.Debug::{to_repr}

///|
pub extend DriverInventory with Eq::{not_equal, equal}

///|
pub extend RawDeviceInfo with @debug.Debug::{to_repr}

///|
pub extend RawDeviceInfo with Eq::{not_equal, equal}

///|
pub extend CudaOperation with @debug.Debug::{to_repr}

///|
pub extend CudaOperation with Eq::{not_equal, equal}

///|
pub extend OrderedExecutorPolicy with @debug.Debug::{to_repr}

///|
pub extend OrderedExecutorPolicy with Eq::{not_equal, equal}

///|
pub extend OrderedExecutorMode with @debug.Debug::{to_repr}

///|
pub extend OrderedExecutorMode with Eq::{not_equal, equal}

///|
pub extend CudaError with @debug.Debug::{to_repr}

///|
pub extend CudaError with Eq::{not_equal, equal}
