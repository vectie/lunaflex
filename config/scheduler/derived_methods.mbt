///|
pub extend SchedulerField with @debug.Debug::{to_repr}

///|
pub extend SchedulerField with Eq::{not_equal, equal}

///|
pub extend SchedulerIssue with @debug.Debug::{to_repr}

///|
pub extend SchedulerIssue with Eq::{not_equal, equal}

///|
pub extend SchedulerConfigError with @debug.Debug::{to_repr}

///|
pub extend SchedulerConfigError with Eq::{not_equal, equal}

///|
pub extend SchedulerConfig with @debug.Debug::{to_repr}

///|
pub extend SchedulerConfig with Eq::{not_equal, equal}
