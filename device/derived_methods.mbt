///|
pub extend DeviceOperation with @debug.Debug::{to_repr}

///|
pub extend DeviceOperation with Eq::{not_equal, equal}

///|
pub extend DeviceError with @debug.Debug::{to_repr}

///|
pub extend DeviceError with Eq::{not_equal, equal}

///|
pub extend ContextDeviceIdentity with @debug.Debug::{to_repr}

///|
pub extend ContextDeviceIdentity with Eq::{not_equal, equal}

///|
pub extend OrderedKernelExecutionPolicy with @debug.Debug::{to_repr}

///|
pub extend OrderedKernelExecutionPolicy with Eq::{not_equal, equal}

///|
pub extend OrderedKernelExecutionMode with @debug.Debug::{to_repr}

///|
pub extend OrderedKernelExecutionMode with Eq::{not_equal, equal}

///|
pub extend DeviceNumericFeature with @debug.Debug::{to_repr}

///|
pub extend DeviceNumericFeature with Eq::{not_equal, equal}

///|
pub extend DeviceNumericCapabilityVersion with @debug.Debug::{to_repr}

///|
pub extend DeviceNumericCapabilityVersion with Eq::{not_equal, equal}

///|
pub extend DeviceNumericCapabilityDigest with @debug.Debug::{to_repr}

///|
pub extend DeviceNumericCapabilityDigest with Eq::{not_equal, equal}

///|
pub extend DeviceNumericCapabilityDigest with Hash::{hash, hash_combine}

///|
pub extend DeviceNumericCapability with @debug.Debug::{to_repr}

///|
pub extend DeviceNumericCapability with Eq::{not_equal, equal}

///|
pub extend DeviceNumericCapabilityRule with @debug.Debug::{to_repr}

///|
pub extend DeviceNumericCapabilityRule with Eq::{not_equal, equal}

///|
pub extend DeviceNumericCapabilityError with @debug.Debug::{to_repr}

///|
pub extend DeviceNumericCapabilityError with Eq::{not_equal, equal}

///|
pub extend UnavailableReason with @debug.Debug::{to_repr}

///|
pub extend UnavailableReason with Eq::{not_equal, equal}

///|
pub extend DeviceCapability with @debug.Debug::{to_repr}

///|
pub extend DeviceCapability with Eq::{not_equal, equal}

///|
pub extend DeviceCapabilityObservationRule with @debug.Debug::{to_repr}

///|
pub extend DeviceCapabilityObservationRule with Eq::{not_equal, equal}

///|
pub extend DeviceCapabilityObservationError with @debug.Debug::{to_repr}

///|
pub extend DeviceCapabilityObservationError with Eq::{not_equal, equal}

///|
pub extend DeviceInfo with @debug.Debug::{to_repr}

///|
pub extend DeviceInfo with Eq::{not_equal, equal}

///|
pub extend ProbeResult with @debug.Debug::{to_repr}

///|
pub extend ProbeResult with Eq::{not_equal, equal}
