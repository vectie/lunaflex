///|
#derive(Debug, Eq)
pub(all) enum ApprovedFsRule {
  RootPath
  RootIdentity
  RelativeLocator
  ReadRange
  Lifecycle
}

///|
#derive(Debug, Eq)
pub(all) enum ApprovedFsObject {
  Root
  File
}

///|
#derive(Debug, Eq)
pub(all) enum ApprovedFsOperation {
  Open
  Read
  Stat
  Close
}

///|
/// Stable payload-safe failures. No case retains a path, descriptor, native
/// error number, file content, or platform message.
#derive(Debug, Eq)
pub(all) suberror ApprovedFsError {
  Invalid(ApprovedFsRule)
  Unavailable(ApprovedFsObject)
  UnsupportedType(ApprovedFsObject)
  FileTooLarge
  ChangedDuringRead
  Truncated
  Busy(ApprovedFsOperation)
  OperationFailed(ApprovedFsOperation)
}
