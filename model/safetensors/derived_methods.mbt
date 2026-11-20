///|
pub extend MetadataLimit with @debug.Debug::{to_repr}

///|
pub extend MetadataLimit with Eq::{not_equal, equal}

///|
pub extend SafetensorsError with @debug.Debug::{to_repr}

///|
pub extend SafetensorsError with Eq::{not_equal, equal}

///|
pub extend HeaderLimits with @debug.Debug::{to_repr}

///|
pub extend HeaderLimits with Eq::{not_equal, equal}

///|
pub extend RawTensorMetadata with @debug.Debug::{to_repr}

///|
pub extend RawTensorMetadata with Eq::{not_equal, equal}

///|
pub extend TensorDType with @debug.Debug::{to_repr}

///|
pub extend TensorDType with Eq::{not_equal, equal}

///|
pub extend TensorByteRange with @debug.Debug::{to_repr}

///|
pub extend TensorByteRange with Eq::{not_equal, equal}

///|
pub extend TensorMetadata with @debug.Debug::{to_repr}

///|
pub extend TensorMetadata with Eq::{not_equal, equal}

///|
pub extend SafetensorsMetadata with @debug.Debug::{to_repr}

///|
pub extend SafetensorsMetadata with Eq::{not_equal, equal}
