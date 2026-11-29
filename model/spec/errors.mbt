///|
/// Dimension whose value violated the dense Llama model contract.
#derive(Debug, Eq)
pub(all) enum ModelDimension {
  BatchRows
  Vocabulary
  Hidden
  Intermediate
  LayerCount
  AttentionHeadCount
  KvHeadCount
  ContextLength
}

///|
/// Relationship between otherwise positive dimensions that was invalid.
#derive(Debug, Eq)
pub(all) enum HeadRelationship {
  HiddenNotDivisibleByAttentionHeads
  AttentionHeadsNotDivisibleByKvHeads
  KvHeadsExceedAttentionHeads
  HeadDimensionMismatch
}

///|
/// Bounded, payload-safe model metadata validation failures.
///
/// No constructor carries paths, raw configuration text, or untrusted values.
#derive(Debug, Eq)
pub(all) suberror ModelSpecError {
  InvalidDimension(ModelDimension)
  InvalidHeadRelationship(HeadRelationship)
  InvalidRopeTheta
  InvalidRmsNormEpsilon
  UnsupportedWeightDType
  UnsupportedKvDType
  UnknownDType
  InvalidDigest
}
