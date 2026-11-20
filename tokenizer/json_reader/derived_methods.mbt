///|
pub extend JsonComponent with @debug.Debug::{to_repr}

///|
pub extend JsonComponent with Eq::{not_equal, equal}

///|
pub extend JsonField with @debug.Debug::{to_repr}

///|
pub extend JsonField with Eq::{not_equal, equal}

///|
pub extend UnsupportedFeature with @debug.Debug::{to_repr}

///|
pub extend UnsupportedFeature with Eq::{not_equal, equal}

///|
pub extend MergePart with @debug.Debug::{to_repr}

///|
pub extend MergePart with Eq::{not_equal, equal}

///|
pub extend TokenizerJsonError with @debug.Debug::{to_repr}

///|
pub extend TokenizerJsonError with Eq::{not_equal, equal}
