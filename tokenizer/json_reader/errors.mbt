///|
/// tokenizer.json component associated with a bounded admission failure.
#derive(Debug, Eq)
pub(all) enum JsonComponent {
  Root
  Model
  AddedToken
  Normalizer
  PreTokenizer
  PostProcessor
  Decoder
}

///|
/// Selected tokenizer.json fields, named without retaining input text.
#derive(Debug, Eq)
pub(all) enum JsonField {
  Version
  Truncation
  Padding
  AddedTokens
  NormalizerField
  PreTokenizerField
  PostProcessorField
  DecoderField
  ModelField
  TypeField
  Vocab
  Merges
  Dropout
  UnknownToken
  ContinuingSubwordPrefix
  EndOfWordSuffix
  FuseUnknown
  ByteFallback
  IgnoreMerges
  Id
  Content
  SingleWord
  LeftStrip
  RightStrip
  Normalized
  Special
  AddPrefixSpace
  TrimOffsets
  UseRegex
  Pattern
  Components
  Template
  TypeId
  SpecialTokens
  Start
  Stop
}

///|
/// Behavior that the raw-byte TokenizerSpec deliberately does not model.
#derive(Debug, Eq)
pub(all) enum UnsupportedFeature {
  SchemaVersion
  TruncationBehavior
  PaddingBehavior
  NormalizationBehavior
  PreTokenizerKind
  RegexPreTokenization
  PrefixSpaceInsertion
  PostProcessingBehavior
  DecoderKind
  ModelKind
  MergeDropout
  UnknownTokenFallback
  ContinuingSubwords
  WordSuffixes
  UnknownTokenFusion
  ByteFallbackBehavior
  IgnoreMergeBehavior
  OrdinaryAddedToken
  AddedTokenMatching
}

///|
/// Which side of a malformed merge row could not be resolved.
#derive(Debug, Eq)
pub(all) enum MergePart {
  Left
  Right
  Result
}

///|
/// Bounded, payload-safe tokenizer.json admission failures.
///
/// No variant retains field names, token pieces, JSON text, or artifact paths.
#derive(Debug, Eq)
pub(all) suberror TokenizerJsonError {
  InvalidByteLimit
  InvalidDepthLimit
  ByteLimitExceeded(limit~ : Int32)
  InvalidUtf8
  NestingLimitExceeded(limit~ : Int32)
  DuplicateField(depth~ : Int32, index~ : Int32)
  MalformedJson
  NonObjectRoot
  UnknownField(component~ : JsonComponent, index~ : Int32)
  MissingField(component~ : JsonComponent, field~ : JsonField)
  InvalidField(component~ : JsonComponent, field~ : JsonField, index~ : Int32)
  UnsupportedSemantics(
    component~ : JsonComponent,
    feature~ : UnsupportedFeature,
  )
  VocabularyLimitExceeded(limit~ : Int32)
  MergeLimitExceeded(limit~ : Int32)
  AddedTokenLimitExceeded(limit~ : Int32)
  InvalidByteLevelPiece(entry_index~ : Int32, character_index~ : Int32)
  AddedTokenNotInVocabulary(index~ : Int32)
  AddedTokenContentMismatch(index~ : Int32)
  MalformedMerge(index~ : Int32)
  UnknownMergePiece(index~ : Int32, part~ : MergePart)
  Validation(@tokenizer.TokenizerError)
}
