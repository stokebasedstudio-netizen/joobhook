-- ================================================
-- j00bh00k VADERHAXX EDITION
-- Volt Optimized - Phantom Forces
-- Using latest offsets (version-9d412f44a6fe4081)
-- ================================================

-- ====== VERSION & METADATA ======
local SCRIPT_VERSION = "5.0.0"
local SCRIPT_NAME = "j00bh00k Vaderhaxx Edition"

-- ====== SERVICES ======
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- ====== OFFSETS (From your offsets.hpp) ======
local Offsets = {
    CFrame = 0xC0,
    Position = 0xE4,
    Velocity = 0xF0,
    Transparency = 0xF0,
    MaterialType = 0x22E,
    PartSize = 0x1B0,
    Anchored = 0x1AE,
    AnchoredMask = 0x2,
    CanCollide = 0x1AE,
    CanCollideMask = 0x8,
    CanTouch = 0x1AE,
    CanTouchMask = 0x10,
    Health = 0x194,
    MaxHealth = 0x1B4,
    WalkSpeed = 0x1D4,
    JumpPower = 0x1B0,
    HipHeight = 0x1A0,
    Sit = 0x1DC,
    AutoJumpEnabled = 0x1DB,
    RigType = 0x1C8,
    HumanoidState = 0x898,
    HumanoidStateId = 0x20,
    RootPartR15 = 0x5D8,
    RootPartR6 = 0x478,
    FOV = 0x160,
    CameraType = 0x158,
    CameraSubject = 0xE8,
    ViewportSize = 0x2E8,
    CameraPos = 0x11C,
    CameraRotation = 0xF8,
    Team = 0x2A0,
    DisplayName = 0x130,
    UserId = 0x2D8,
    CharacterAppearanceId = 0x2C8,
    HealthDisplayDistance = 0x348,
    NameDisplayDistance = 0x358,
    CameraMaxZoomDistance = 0x320,
    CameraMinZoomDistance = 0x324,
    CameraMode = 0x328,
    LocalPlayer = 0x130,
    BanningEnabled = 0x14C,
    Name = 0xB0,
    Parent = 0x70,
    Children = 0x78,
    ClassDescriptor = 0x18,
    Workspace = 0x178,
    ScriptContext = 0x3F0,
    PlaceId = 0x198,
    GameId = 0x190,
    JobId = 0x138,
    GameLoaded = 0x630,
    CreatorId = 0x188,
    PrimitiveCount = 0x440,
    FogColor = 0xFC,
    FogEnd = 0x134,
    FogStart = 0x138,
    OutdoorAmbient = 0x108,
    ClockTime = 0x1B8,
    Gravity = 0xD98,
    ReadOnlyGravity = 0x9C0,
    Camera = 0x490,
    World = 0x408,
    PrimitiveList = 0x3C8,
    FFlagList = 0x7723F28,
    ValueGetSet = 0x30,
    FlagToValue = 0xC0,
    TaskSchedulerPointer = 0x7B68F00,
    VisualEnginePointer = 0x763D3D0,
    DataModelDeleterPointer = 0x7A8F910,
    FakeDataModelPointer = 0x7A8F908,
    PlayerConfigurerPointer = 0x7A650D8,
    MouseSensitivity = 0x7B2EE10,
}

-- ====== FFLAGS ======
local FFlags = {
    StoreAnimationsInAnimSaves = 0x7430718,
    RbxNNTensorTrace = 0x6FAFAF8,
    IASStudioHideExclusives = 0x770A7C8,
    WeakExpiredRequireReportHundredthsPercent = 0x735BE80,
    RenderTextureLoadingMinMB = 0x6F20FD8,
    HttpCacheCleanTriggerAvailableSpaceMiB = 0x73939D0,
    SendConnectionAttemptCount = 0x6F2096C,
    CaaTelemetryThrottleHundredthsPercent = 0x6F242F0,
    SQliteCacheCleanupMaxIterations = 0x6F2FBC8,
    UITextureHighMaxSingleTextureMemoryMB = 0x6F2108C,
    EnablePartyVoiceChangers = 0x73BB5B8,
    NCNNBackendTrace = 0x6FAFB18,
    WaterViscosityDragFudgeFactor = 0x6F3A4BC,
    MemoryStoreUpdateAsyncRetryBackoffMultiplyFactor = 0x6F3A590,
    MemoryStoreErrorHundredthsPercent = 0x73B6FAC,
    DynamicTranslationSenderMaxBytesPerSecondServer = 0x6F24470,
    TimestepArbiterBoundingBoxIntersectionThresholdThou1 = 0x6F24E68,
    LeanDMAssetSaveQueueMaxCount = 0x6F3A464,
    LinkingProtocolUseNewMessageBus = 0x73BB750,
    GraphicsGLReportExtensions = 0x6FAF328,
    AudioEngineFixAggressiveDownsampling = 0x74CA578,
    SqliteCacheBatchHitsReserve = 0x6F2FBB8,
    MemoryStoreErrorExtraInfoHundredthsPercent = 0x73B6FA8,
    DebugCheckRenderThreading = 0x74BB2B8,
    AntiSpamSpamLimit = 0x6F20BF4,
    FlagRolloutTestDynamicBool29 = 0x74CEAC8,
    MicroprofilerThreadIds = 0x7663A10,
    PlayerData = 0x6FAFD98,
    TaskSchedulerAsyncTasksMinimumThreadCount = 0x6F2FCB4,
    BlueNoiseItersBeforeYielding = 0x6F252D8,
    DebugVideoWinHwEncoderUseBlacklist = 0x74A5378,
    InvalidEnumValueAttemptToReflectReportHundredthsPercentage = 0x735BE94,
    ISteppedLifetime = 0x6FA5B20,
    SendDetailedARWorkflowFailureTelem4 = 0x74BE8A8,
    VulkanAnalyticsThrottleHundredthsPercent = 0x73B5C3C,
    VoiceChatIncludeSubInDisconnectCheck = 0x747EB18,
    DesiredStreamJobTimeMSPerThread = 0x73599CC,
    IASTouch3 = 0x7437EE8,
    FmodBatchDspParameters = 0x74C9018,
    InExperiencePlayerChoiceToggle = 0x74293E8,
    SQLiteStatementReportSlowThresholdMs = 0x6F2FC54,
    FastBeamFillOffForTM2 = 0x73D6B00,
    UseExistingPseudoInstance = 0x749A998,
    EngineContextInInstanceStudio = 0x76671A8,
    EditableMemoryTelemetryHundredthsPercentage = 0x735C71C,
    ConfigServiceTelemetryIncludeUniverseIdAndPlaceId = 0x77148A8,
    ReportExpandedPerfTelemetry = 0x76655F8,
    RealtimeIxpLayer = 0x6F61210,
    DebugHttpSyncCallsForStatsReporting = 0x74D9390,
    DebugSimPrimalFixedStiffnessLinear = 0x6F2BC60,
    DebugForceCopyTexture3DFallback = 0x7713A18,
    DataStoreAnalyticsReportEveryNSeconds = 0x6F247A4,
    DecreaseAppLaunchFlowHiveThrottlingRate = 0x6F2A800,
    MemoryStoreEnableStudioStartupLocalThrottlingForTest = 0x7714A28,
    SlimSendPlayerAttributeRealGames = 0x74B38B8,
    SlimOffsetSmallValueOneTenThousandth = 0x6F2B50C,
    RobloxAnalyticsURL = 0x6F63258,
    DebugStudioRigImporter = 0x770B548,
    VkErrorEventsReportDontFlush = 0x7712ED8,
    ConfigServiceNotFoundLogsWarning = 0x7714968,
    VoiceChatClientRewriteOptimizeAllocations_VoiceRtcStatsOperation = 0x747FAA8,
    AcousticSimulationFixInterruptibleOverlapQueries = 0x7495FB8,
    RbxStorageFixNullCacheSetFromFile = 0x74DA0C0,
    VideoToAnimationStatusPollingMaxRetry = 0x6F242F4,
    Win32RateLimitInputEvents = 0x73B7100,
    VulkanLazilyAllocatedTextureSupport = 0x7713718,
    RenderDx11LowEndCoreCount = 0x6F2B620,
    ToolboxSetMarketplaceModelsAsPackagesForAll = 0x742C128,
    VoiceChatPcHolderDataChannelCloseWorkaroundEnabled = 0x7709D90,
    FriendsOnlineUrl = 0x6F6F528,
    STTRequestTimeoutMs = 0x6F3A5C0,
    UnifiedRCCJobProfilingFlag = 0x7709DF0,
    VkErrorEventsRepeatedLimit = 0x6F3A5F4,
    ReportReplicatorStatsToInfluxHundredthsPercent = 0x735985C,
    SimCsgExhaustiveSimplification = 0x74C22C8,
    AddReturnExectargetCheck = 0x6F84FC8,
    WriterInputCheckLength = 0x6F330B8,
    ConfigService = 0x6FAFDE0,
    PlayerDataMetricsIncludeUniverseIdAndPlaceId = 0x77147E8,
    CLI50798MS = 0x6F266B8,
    VideoRegisterWebrtc = 0x74A3058,
    BatchLogEntryMapMaxSize = 0x6F3A4E4,
    ReportCLMFromLua = 0x746F3B8,
    OpenCloudInvokeAsyncThrottleScaleWithPlayersEnabled = 0x7714728,
    WindowsLuaApp = 0x6F3B090,
    RbxTransportRna = 0x6F531B8,
    SlimAnimationReplicationPriorityRadiusStuds = 0x6F2B480,
    GamePassInfoBatchingMaxSize = 0x6F21DA0,
    NetworkCluster = 0x6F442D0,
    LuauTelemetryParseReturnTypeVariadicWithTypeSuffixHundrethsPercentage = 0x6F21EA8,
    TeleportHistoryIXP = 0x7417FE8,
    GraphicsVulkanBonusMemoryGPU = 0x73B5C44,
    FixKTXDoS = 0x73CB488,
    CreatorConfigPlatformProviderSkipAssets = 0x744F888,
    EnableLocalStorageTelemetry = 0x73BB690,
    LuauCodegenAggregateStatsEventHundredthsPercent = 0x735BE7C,
    OpenCloudInvokeAsyncPerMinutePerPlayerThrottle = 0x6F3A610,
    ReconcileCommunicationGlobalRateLimitMilliseconds = 0x6F24628,
    VoiceChatCullingTimedLatchThresholdMs = 0x6F2A7C4,
    OpenCloudInvokeAsyncPerMinuteThrottle = 0x73B6FA4,
    AssetQualityCageExportCpp = 0x77106B8,
    OpenCloudHttpRequestSuccessEventThrottleHundredthPercent = 0x73B6FA0,
    TattletaleReportUnfilteredJobMaxReportsPerTick = 0x6F24654,
    GraphicsTextureReductionOpenGL = 0x6FAFA28,
    FMDFixAssign8BitOob = 0x74C3F08,
    UserInputServiceDeviceMotionAnalytics2 = 0x7450E48,
    PowerTraceModule = 0x6F41730,
    GetProductInfoErrorThrottleThreshold = 0x6F21CA8,
    DebugAvatarImporterBundleConfiguration = 0x770B488,
    InternalRequestHttpStreaming = 0x743DC28,
    OsWarningNumMax = 0x6F2FD44,
    OpenCloudHttpRequestFailedEventThrottleHundredthPercent = 0x73B6F9C,
    DowngradeCurveAnimationSampleRate = 0x6F2170C,
    FMOD = 0x6F8E570,
    AssetProviderAcrStringEventThrotleHundredthsPercent = 0x735D6CC,
    RbxmFileManager = 0x6F832D8,
    VoiceSubscribeReliabilityEventThrottleHundredthsPercent = 0x735D104,
    EnableProcessedTextChatMessageEscaped = 0x73E5C98,
    AnimatorDrawSkeletonText = 0x73EAD28,
    EnableAnimatorRetargetingMode = 0x7457EB8,
    DebugStartMicroProfilerWebServer = 0x7663A40,
    DataModelAPIUsageMetricsThrottle = 0x737E8FC,
    RbxTelemetryMaxConcurrentRetriedRequests = 0x6F2F198,
    GetSwapChainSizeSupportBiggerSize = 0x7713598,
    DebugDisableWebmAlphaSupport = 0x74A10A8,
    UserFixCameraFPError = 0x7432B58,
    DisableSizingRemovalCharacter = 0x73C3180,
    DebugCrashOnShutdown2 = 0x765E758,
    TouchEventsUseCollisionGroupsDefaultEnabled = 0x7458F08,
    AdSubdomain = 0x6F3AF98,
    VulkanTransitionResourceAllShaders = 0x7713B98,
    RbxTransportTaskQueuePreallocatedCapacity = 0x6F26C74,
    AudioSpeechToTextSpeechProbabilityThresholdx1000 = 0x6F25268,
    OpenCloudApiKeyEnabled = 0x7714668,
    EnableClearGcsCallbackOnShutdown = 0x73B7970,
    MaquettesFrameRateBufferPercentage = 0x6F2B570,
    StudioStreamingLimitedRadiusGC = 0x73C3820,
    HttpServiceOpenCloudReportUrlHundredthsPercentage = 0x735C5A8,
    AnimatorDrawSkeleton = 0x73EAA38,
    PowerVRWhitelistMSAA = 0x6FAF918,
    FlagRolloutTestStaticBool27 = 0x74D3E18,
    OpenCloudUrlPathString = 0x6FAFC08,
    DebugRobloxTelemetryFieldsLoggingEventFilter = 0x6F93690,
    AllowSoundServiceIgnoreGameSettings = 0x7482918,
    OPENXRHaptics = 0x6F8A858,
    IXPPartyLandingPage = 0x6F61540,
    LmsInfluxDbHundredthsPercentage = 0x735C498,
    DebugRenderTestMicroprofilerDumpPath = 0x6FA4FB8,
    AuroraServerInputBufferMaxSizeMultiplier = 0x6F247A8,
    HttpCacheRetryCount = 0x6F2F1F4,
    WrapPuffinessDefaultPercent = 0x6F21774,
    OpenCloudUrlPathStringInFlag = 0x77145A8,
    FlagRolloutTestDynamicString4 = 0x6F92830,
    InvokeOnScreenKeyboardFromWebview = 0x73B75D0,
    VoiceChatNonCriticalPathSignalingPriority = 0x6F3A3B8,
    ReportClientRbxmBundleSplitExperimentTreatment2 = 0x74A5ED8,
    GraphicsVulkanHQShadersBlacklist = 0x6FAF5D8,
    ReportTargetArchitecture = 0x76656A0,
    OcclusionSettingsMaxCpuDenominator = 0x6F25188,
    UGCValidationErrorEventsThrottleHundredthPercent = 0x735BD2C,
    ImmersiveAdProgressPointsThrottleHundredthsPercent = 0x735BBAC,
    DebugHttpTrace = 0x6F93DD0,
    OpenCloudAdditionalFeaturesEnabled = 0x7714438,
    WrapDeformMeshProviderDisableRbxStorage = 0x73FFF38,
    ImmersiveAdDeveloperFallbackImageUsedEventThrottleHundrethsPercent = 0x735BC4C,
    VRWaitTimeUs = 0x6F3A438,
    OcclusionSettingsMinGreedNumerator = 0x6F25198,
    TelemetryStressTestDefaultList = 0x6FAA9E0,
    PerformanceControlEventBasedTelemetryTunableChangeEventRateEventIngest = 0x735D7A4,
    AddFontAtlasMipmaps = 0x73CBCB8,
    GraphicsVulkanBonusMemoryCPU = 0x73B5C48,
    DoNotLaunchIEWebViewDialog = 0x73B7040,
    BodyMoverManagedJointUpgrade = 0x770EBB8,
    OcclusionWorkerThreadCount = 0x6F25160,
    UGCValidateTexturePackCPlusPlus = 0x745F868,
    CLI1831382 = 0x73C0048,
    EnableConfigurableSpeakerMode = 0x74C7168,
    HttpServiceInsightMetricsDomainsEnabled = 0x770C8A8,
    PerformanceControlMinInitialFrametimeHundredthsMs = 0x6F2BAA4,
    FlagRolloutTestDynamicBool37 = 0x74CF138,
    RenderPGLIN = 0x7713418,
    AcousticSimulationYieldIntervalUs = 0x735CAF0,
    ConfigTargetingCountryLocaleAttributes = 0x770D2F8,
    RuppDeserializationErrorReportHundredthsPercent = 0x735CC48,
    ReportMaxRetries = 0x6F21FDC,
    QuicNetStreamIgnoredReceivedByteAggregationCountThreshold = 0x6F26AE4,
    LuaAppNonFinalThumbnailMaxRetries = 0x6F244A0,
    ReportOutputDeviceInfoRateHundredthsPercentage = 0x735E114,
    RenderMeshManager = 0x6F50EF8,
    DebugMicroProfilerAutoCaptureSubDir0 = 0x6F9A8D8,
    AcousticSimulationPathCacheCount = 0x6F25230,
    ReportRecordingDeviceInfoRateHundredthsPercentage = 0x735E118,
    VideoCapturesDevAPIKillSwitchEnabled = 0x7474868,
    TaskSchedulerTargetFps = 0x7393E74,
    RealTimeAnimationUseAudioAPI = 0x73EF248,
    DebugLogHSRGeneratioinInStudio = 0x73FD968,
    RBXASSERT_CLI155121_RolloutScale = 0x6F2F174,
    GrassDensityEstimatedMemoryUsageFactorThousandths = 0x6F245B4,
    SmoothClusterFlushApplyEagerUpdates = 0x73D54B0,
    FlagRolloutTestDynamicBool28 = 0x74CEA08,
    InferredOOMUsedMemHundredthsPercent = 0x6F2FD2C,
    OpenCloudApiV1 = 0x7714218,
    SlimReplicationPriorityRadiusStuds = 0x6F2B47C,
    GraphicsGLShlangExcludeListHQShaders = 0x6FAF148,
    RbxTransportReportTimeBetweenTTClientThresholdMs = 0x6F213C8,
    ReplicatorJoinSnapInfluxHundrethsPercentage = 0x735980C,
    Vector3CurveGetValueDoTelemetry = 0x73F5058,
    DebugFmodUseAndroidAudioTrack = 0x74C72E8,
    StudioCaptureEventHundredthsPercent = 0x73B5C28,
    DebugVoiceChatPosionV1 = 0x7708B08,
    HttpParallelLimit_RequestMarketplaceService = 0x7393A5C,
    VkErrorEventsThrottleHundredthsPercent = 0x73B5C4C,
    RbxTelemetryEnableStartEndEvents2 = 0x74D8AB0,
    PerfDataSummaryModeHundredthsPercent = 0x7393EEC,
    CaptureServiceGetScreenshotCaptureObject = 0x7476568,
    DebugAssertGlobalSettingsDontDestruct = 0x7434498,
    DebugEmitShaderProgramLoadingLogs = 0x7713AD8,
    ReflectionServiceFixRootCrash = 0x7710E38,
    HeadShapeThumbnails = 0x7665E68,
    AnimationLodThrottlerAnimationTimeMsMax = 0x6F216F0,
    LocalStorageArenaOptimization = 0x765E728,
    MoveMacWinTelemetryShutdownToAppBridge = 0x73B7BF8,
    DraggerMaxMoveSteps = 0x6F3A4C4,
    TelemetryStressTestPerMyriad2 = 0x6F3A390,
    RobloxTelemetryV2PointAdatpterProductionWhitelist = 0x6F62AC0,
    Error = 0x6FA5B50,
    ChatFloodCheckEnableEventCounters = 0x74789F8,
    DebugSimPrimalNewtonIts = 0x6F2BC2C,
    VideoWinHwEncoderDebugGraphics = 0x74A55B8,
    DebugSubtractorDspDetailedProfiler = 0x7496688,
    OpenCloudService = 0x6FAFD78,
    SquadToastNotificationsEnabledAmazon = 0x73DDA48,
    MFTEncoderStartTrackingEventHundredthsPercent = 0x735CC94,
    IntegrityCheckedProcessorMaxInitTimeSeconds = 0x6F24390,
    ServerBandwidthPlayerSampleRateFacsOverride = 0x6F209C4,
    SpeedCountCap = 0x6F330A8,
    DebugEnableDisconnectionLabel = 0x7665AF8,
    DebugEnableThreadFunctionsForAuroraScripts = 0x7417608,
    MemoryStoreUpdateAsyncRetryMaxLimit = 0x6F3A594,
    SetIsCloudEditBeforeDMSetup = 0x7435648,
    LuauCompileInlineDepth = 0x6F850D0,
    OpenCloudV1CreateUserNotificationAsync = 0x7714158,
    FixLinuxClient = 0x7713898,
    EnableCaptureModeDontCaptureChatWindow = 0x7426FD8,
    VideoRodeoCapturesGraphicsAPIBlacklistForGPUs = 0x74A0208,
    ReportStreamingObserverReplicatorDisconnectCapacityProblemHundrethsPercentage = 0x7359A80,
    FixTeleportToReservedServerPlayerHang = 0x7426B58,
    SystemThemeService = 0x6FAFB98,
    HttpParallelLimit_RequestExperienceAuthService = 0x73939F8,
    UGCValidateTorsoNormalMapTextureLimit = 0x6F21888,
    SessionTelemetryOSWarningMinimum = 0x6F2FD58,
    ReportFmodErrorsRate = 0x735E0EC,
    RobuxTransferRequestedThrottleHundredthsPercent = 0x6F21D14,
    AnimationSAFixContentIdParsing714 = 0x73EB6F8,
    ServerTimeItem = 0x749C488,
    GraphicsVKEXTDeviceFault = 0x7712B38,
    VoiceCrashingOperationNameThrottleHundredthsPercent = 0x735D094,
    MeshLODZoom = 0x73D6088,
    UGCValidateMaxSensibleStringLength = 0x6F3A484,
    VoiceChatFixJoinRetry = 0x7708928,
    EnableNCNNMLRuntimeBackend = 0x7714098,
    BlacklistSurfaceAppearanceDithering = 0x6FAF948,
    AdsApiClientResponseEventThrottleHundrethsPercent = 0x735BC18,
    GenerationServiceEventsThrottleHundredthsPercent = 0x735BE04,
    StratusLatencyMeasurement = 0x7711A08,
    ParallelForEachNoTailJobFix = 0x7665D78,
    BackupCacheToKeep = 0x6F28EDC,
    SlimHashPlayersOnce = 0x74B5448,
    RemapAnimationR6ToR15Rig = 0x73EFF88,
    HttpNetworkChangedThrottle = 0x735C3C8,
    CdnMetadataCacheHardLimit = 0x6F2F298,
    SlimCheckHumanoidFromModel5 = 0x74B4AC8,
    GraphicsVulkanPipelineCacheVersion = 0x6F3A60C,
    SimClosedVoxelMinMeshVolume = 0x6F2BC1C,
    EnableAvatarChangeTelemetryUniverseAllowList = 0x770BFE8,
    VoiceChatLockFreeEchoCancellation2 = 0x74C64C8,
    HttpDynamicSuccessStatusCode = 0x74D9360,
    VulkanCompressedTextureAliasing = 0x7713D18,
    DistanceFilterHighShelfFrequency = 0x6F2512C,
    VoiceChatJoinTimeoutMs = 0x6F3A3D0,
    FixInstanceCountStat = 0x74CB128,
    VideoWinHwEncoderMinAMDH264FileVersionUpper32 = 0x6F28E78,
    DebugRomarkDisconnect = 0x7665B70,
    ReportLightTypeTelemetry = 0x73CBD18,
    AvatarJointUpgradeSetMaxTorque = 0x73F8798,
    RbxTransportNetStreamPoolSlotCount = 0x6F2F7F8,
    ConfigServiceDefaultConfigFilename = 0x6FAE6C0,
    TexturePackUseNewEmissivePacking = 0x74C2758,
    VkErrorEventsReportBlocking = 0x7712BF8,
    WebrtcNeteqCngTimeoutMs = 0x6F25138,
    HttpUseRbxStorage10 = 0x74D9EF8,
    RealtimeReliabilityMeasurement = 0x6F7F8D0,
    NeverExpireRolloutsCheckRolloutExpiration = 0x7707528,
    AlternateChatKeyRewrittenSourceText = 0x6F6DFD0,
    ValidateEnabledProximityPromptThreePhaseRolloutProperty = 0x7459E98,
    Http2SmallUploadReqs = 0x74D97A8,
    DefaultHeadFallbackEventThrottleHundrethsPercent = 0x735C9A8,
    GLESUboBufferPaddingBytes = 0x6F3A5E8,
    AcousticSimulationAvoidReadingEmptyTerrain = 0x74956C8,
    DebugGraphicsVulkanDisableVWarning = 0x73B5C40,
    ReportServiceRollouts = 0x7411BD8,
    ChallengeLaunchFlowTelemetryThrottle = 0x735D13C,
    StudioInsertCheckTimeSeconds = 0x6F69428,
    PromptUIGraceFactor = 0x6F248A0,
    DurationLoggerTimestamps = 0x74B1308,
    ReliableCheckInterval = 0x6F3A37C,
    FaceTrackingLod = 0x6F217DC,
    DebugTerrainMesherDisableOptimization = 0x73E4CF8,
    VtxOutBufferEstimation = 0x73B6F98,
    GraphicsTextureReductionVulkan = 0x6FAFA48,
    ScreenTimeImplHttpRequestRetryTimes = 0x6F1E310,
    LatencyLoggingRemoteName = 0x73C9F50,
    ClampMeshExtentsSize = 0x746B0C8,
    ExportSurfaceAppearanceAlphaMode = 0x770A030,
    HttpServiceInsightMetricsUniverseRolloutPercentage = 0x73B5BE0,
    ReceiveErrByteAggregationTimeThresholdInSeconds = 0x6F26B70,
    BetterNameplateRaycasts = 0x7466738,
    LightingCompatiblityLightsBrightnessGreaterThanOneTelemetryFramesUntilSending = 0x6F3A424,
    RobloxGuiBlurIntensity = 0x6F3A3FC,
    FlagRolloutTestStaticBool2 = 0x74D0038,
    OcclusionSettingsLatencyWeightPercent = 0x6F25168,
    ServerReportStatIntervalSec = 0x6F209CC,
    InGameUIForceDefaultLocaleOnWin32 = 0x73B7DC0,
    FlagRolloutTestStaticBool33 = 0x74D4648,
    ClearActiveEmittersWithoutShrinking = 0x7485068,
    BandwidthManagerGetFeedbackInWindowAndReport2 = 0x73C6738,
    DebugGraphicsGLDisableDiscard = 0x7713958,
    IdempotentDevProductPurchasing = 0x6F5E290,
    TelemetryDeprecateBlockingSend_VulkanError = 0x77137D8,
    EmotesAnimationsPerPlayerCacheSize = 0x6F24F1C,
    AudioEnableVolumetricPanningForPolys = 0x7487458,
    SmoothVoxels_OldSdfUpgrader = 0x7711428,
    MaxISRHistoryBuffer = 0x6F2133C,
    TM2FixTargetDims = 0x73CB0A0,
    ShareCaptureUploadVideoToApiRolloutLimit = 0x735CA00,
    ClientChannelProbabilityString = 0x6F836A0,
    HumanoidParallelMinParallelSize = 0x6F21800,
    VoiceChat4 = 0x7709D48,
    VulkanCacheSwapChainSize = 0x7713658,
    EnableMLModelDeliveryManifest = 0x740EA78,
    FixHastefulDegenerateDetection = 0x74C6348,
    FlagRolloutTestDynamicBool44 = 0x74CF948,
    AudioGraphLoggingRateLimitCapacity = 0x735CAAC,
    VkErrorEventsGlobalLimit = 0x6F3A5FC,
    DeprecateAllowClientInsertModels = 0x743EAF8,
    AllowedPublicFlags = 0x6FA6530,
    ReportClientAnimatorThrottlingStats = 0x7457B68,
    LuaAppsRemoteAllowListTemporaryExceptions = 0x6F54398,
    RobloxTelemetryEnableTestMetrics_V0 = 0x74D8970,
    ThrottlingMaxElapsedTime = 0x6F2F2D0,
    GraphicsGLPerFrameQuery2 = 0x7711C38,
    FixVulkanGetSwapChainSizeCrash = 0x77134D8,
    ShowHSRMissingAssetIdWarnings = 0x73FDB48,
    TestEnableTestDeviceNameTelemetryTag = 0x7665E80,
    HttpRedirectCacheRefreshHundredthsPercent = 0x735D6F8,
    PowerVRWhitelistHQShaders = 0x6FAF8E8,
    VideoIsLoadedMetricsReportHundredthsPercent = 0x73B5C20,
    RenderTextureManagerBudget = 0x7359AF4,
    DisconnectOnISRSendThrowReportSecs = 0x6F20D00,
    FixLocaleIdNotSetInAppStorageIssue = 0x73B7850,
    LDP721OpenInExternalMenuItem = 0x7667070,
    AcousticSimulationToggle = 0x7483778,
    LuaAppInteractiveSignalFireOnce = 0x73B9E98,
    OTABackupTimerPeriod = 0x6F28EE0,
    FlagRolloutTestDynamicBool40 = 0x74CF3B8,
    AssetEjectionModuleContentIdsMaxSizeBytes = 0x6F3A45C,
    EnableLuaApiToRegisterEncryptedAssets = 0x741C078,
    GraphicsVulkanShaderMTDenyPattern = 0x6FAF518,
    SimRuntimeContentEnforceLocalBudget = 0x745C528,
    HttpParallelLimit_RequestAnalytics = 0x7393A14,
    SQLiteWalErrorMaxReport = 0x6F2FC1C,
    VkErrorEventsReportBlockingOnDeviceLost = 0x7712CB8,
    SignalRHubConnectionConnectTimeoutMs = 0x6F252F8,
    InferredCrashReportBacktraceTokenSync = 0x6F3E3A8,
    MidPhaseParallelPairsSerialCutoff = 0x6F21C64,
    RLReceiveFailureLibcatDecryptionThreshold = 0x6F26AA8,
    DefaultMeshCacheSizeMB = 0x6F2B55C,
    RenderingTestInvalidationFrames = 0x6F3A428,
    DebugDontRenderUI = 0x747BBB8,
    DebugRenderCollectGpuCounters = 0x7713358,
    CrossPlatformMinMTUSize = 0x6F21348,
    PathfindingPartPositionExceedTileCapacityThrottleHundrethsPercentPoints = 0x735C890,
    AudioCodeUsesRuntime = 0x7664048,
    VkErrorEventsExclueByCall = 0x6FAF758,
    LightstepHTTPTransportUrlPath = 0x6F93000,
    MemoryStoreJobFrequencyInSeconds = 0x6F3A580,
    HardwareConditionCheckerAllowedPreParsing = 0x7665778,
    DebugEnableSFULoadTestClientReport = 0x7709CA8,
    SimCSGClosedVoxelMaxCount = 0x6F2BC18,
    SimEditablePermissionCheckHttpErrorLogging2 = 0x7423DE8,
    GraphicsVulkanMinAndroidVersion = 0x6F3A604,
    PerformanceControlBatteryMetricsReportingPeriodSeconds = 0x735D7D8,
    DebugVulkanMtSubmitRandomSleep = 0x7713298,
    PerformanceControlMaxBackoffFrameCount = 0x735D810,
    SingleSurfaceAppLayer = 0x6F3CC88,
    AddIxpLayerEdpVirtualProductsRanking = 0x73B7E80,
    GraphicsVulkanARMVaryingBufferMb = 0x6F3A600,
    ModelWeakComputedPrimaryPart = 0x7445458,
    ModelClusterExtent = 0x6F211B0,
    MeasurementsMaxPendingReports = 0x6F2F0F4,
    SimEditableMemoryBudgetUnfixedEM = 0x6F247C4,
    VkErrorEventsVersion = 0x73B5C50,
    PropsetCreationAttempts = 0x6F2B5C0,
    VoiceChatTurnAuthRefreshBufferMs = 0x73B5B88,
    TexturePriorityMipHeadOffset = 0x6F20F9C,
    PredictedOOMSubsetPercent = 0x7393ED0,
    DebugServerProfilerIdList = 0x6F6E9D0,
    DSBudgetV2CounterIncludeUniverseAndPlaceId = 0x770D178,
    UnbatchedAssetDeliveryClientActiveReqsInitialCapacity = 0x735D70C,
    GameNetPVHeaderLinearVelocityZeroCutoffExponent = 0x6F20D10,
    GraphicsVulkanMtSubmitWaitLater = 0x7713118,
    UGCValidationConsolidateAccessorySkinning = 0x745FFB8,
    EnableQuickGameLaunch = 0x742B178,
    AudioGraphThrottling = 0x74823A8,
    ReplicatorStopCleanup = 0x73BFEC8,
    UseUpdateCaptureMetadata = 0x7476448,
}

-- ====== MEMORY UTILITIES ======
local function readMemory(address)
    local success, result = pcall(function()
        return getmemoryvalue(address)
    end)
    return success and result or nil
end

local function writeMemory(address, value, typ)
    local success = pcall(function()
        setmemoryvalue(address, value, typ or 4)
    end)
    return success
end

-- ====== BYPASS FUNCTIONS ======
local function setFFlag(flag, value)
    local flagPtr = readMemory(Offsets.FFlagList + flag + Offsets.FlagToValue)
    if flagPtr then
        writeMemory(flagPtr, value and 1 or 0)
        return true
    end
    return false
end

-- ====== ACTOR INJECTION ======
local mainActor = nil
local function getActor()
    if mainActor then return mainActor end
    
    local actors = getactors and getactors() or {}
    for i, actor in ipairs(actors) do
        if actor then
            mainActor = actor
            return actor
        end
    end
    return nil
end

local function runOnActor(code)
    local actor = getActor()
    if actor and run_on_actor then
        run_on_actor(actor, code)
        return true
    end
    return false
end

-- ====== CONFIG ======
local Config = {
    Aimbot = false,
    ESP = false,
    Triggerbot = false,
    ThirdPerson = false,
    FOV = 90,
    Smoothness = 70,
    SilentAim = true,
    Mode = "HvH",
    VisibleColor = Color3.fromRGB(0, 255, 0),
    InvisibleColor = Color3.fromRGB(255, 0, 0),
}

-- ====== CREATE GUI ======
local function createGUI()
    local Drawing = Drawing or {}
    local guiObjects = {}
    
    local mainFrame = Drawing.new("Square")
    mainFrame.Size = Vector2.new(320, 460)
    mainFrame.Position = Vector2.new((Camera.ViewportSize.X / 2) - 160, (Camera.ViewportSize.Y / 2) - 230)
    mainFrame.Color = Color3.fromRGB(12, 12, 25)
    mainFrame.Transparency = 0.9
    mainFrame.Filled = true
    mainFrame.Visible = true
    guiObjects.mainFrame = mainFrame
    
    local titleBar = Drawing.new("Square")
    titleBar.Size = Vector2.new(320, 35)
    titleBar.Position = Vector2.new(mainFrame.Position.X, mainFrame.Position.Y)
    titleBar.Color = Color3.fromRGB(30, 20, 50)
    titleBar.Transparency = 0.8
    titleBar.Filled = true
    titleBar.Visible = true
    guiObjects.titleBar = titleBar
    
    local titleText = Drawing.new("Text")
    titleText.Text = "j00bh00k Vaderhaxx Edition"
    titleText.Position = Vector2.new(mainFrame.Position.X + 10, mainFrame.Position.Y + 8)
    titleText.Color = Color3.fromRGB(255, 255, 255)
    titleText.Size = 16
    titleText.Font = Drawing.Fonts.Plex
    titleText.Outlined = true
    titleText.OutlineColor = Color3.fromRGB(0, 0, 0)
    titleText.Visible = true
    guiObjects.titleText = titleText
    
    local closeBtn = Drawing.new("Square")
    closeBtn.Size = Vector2.new(28, 28)
    closeBtn.Position = Vector2.new(mainFrame.Position.X + 292, mainFrame.Position.Y + 3)
    closeBtn.Color = Color3.fromRGB(255, 50, 50)
    closeBtn.Transparency = 0.8
    closeBtn.Filled = true
    closeBtn.Visible = true
    guiObjects.closeBtn = closeBtn
    
    local closeText = Drawing.new("Text")
    closeText.Text = "X"
    closeText.Position = Vector2.new(closeBtn.Position.X + 8, closeBtn.Position.Y + 5)
    closeText.Color = Color3.fromRGB(255, 255, 255)
    closeText.Size = 14
    closeText.Font = Drawing.Fonts.Plex
    closeText.Visible = true
    guiObjects.closeText = closeText
    
    local modes = {"HvH", "Rage", "Legit"}
    local modeBtns = {}
    local modeTexts = {}
    
    for i, mode in ipairs(modes) do
        local btn = Drawing.new("Square")
        btn.Size = Vector2.new(90, 30)
        btn.Position = Vector2.new(mainFrame.Position.X + 10 + ((i-1) * 100), mainFrame.Position.Y + 45)
        btn.Color = Color3.fromRGB(40, 40, 65)
        btn.Transparency = 0.85
        btn.Filled = true
        btn.Visible = true
        modeBtns[mode] = btn
        guiObjects["modeBtn_" .. mode] = btn
        
        local txt = Drawing.new("Text")
        txt.Text = mode
        txt.Position = Vector2.new(btn.Position.X + 35, btn.Position.Y + 8)
        txt.Color = Color3.fromRGB(200, 200, 220)
        txt.Size = 12
        txt.Font = Drawing.Fonts.Plex
        txt.Outlined = true
        txt.OutlineColor = Color3.fromRGB(0, 0, 0)
        txt.Visible = true
        modeTexts[mode] = txt
        guiObjects["modeTxt_" .. mode] = txt
    end
    
    local features = {
        {name = "Aimbot", key = "aimbot", y = 90},
        {name = "ESP", key = "esp", y = 130},
        {name = "Trigger", key = "trigger", y = 170},
        {name = "Third Person", key = "third", y = 210},
    }
    
    local featBtns = {}
    local featTexts = {}
    local featStates = {}
    
    for i, feature in ipairs(features) do
        local btn = Drawing.new("Square")
        btn.Size = Vector2.new(250, 28)
        btn.Position = Vector2.new(mainFrame.Position.X + 35, mainFrame.Position.Y + feature.y)
        btn.Color = Color3.fromRGB(40, 40, 65)
        btn.Transparency = 0.85
        btn.Filled = true
        btn.Visible = true
        featBtns[feature.key] = btn
        guiObjects["featBtn_" .. feature.key] = btn
        
        local txt = Drawing.new("Text")
        txt.Text = feature.name .. ": OFF"
        txt.Position = Vector2.new(btn.Position.X + 10, btn.Position.Y + 6)
        txt.Color = Color3.fromRGB(200, 200, 220)
        txt.Size = 11
        txt.Font = Drawing.Fonts.Plex
        txt.Outlined = true
        txt.OutlineColor = Color3.fromRGB(0, 0, 0)
        txt.Visible = true
        featTexts[feature.key] = txt
        guiObjects["featTxt_" .. feature.key] = txt
        
        featStates[feature.key] = false
    end
    
    local fovLabel = Drawing.new("Text")
    fovLabel.Text = "FOV: 90"
    fovLabel.Position = Vector2.new(mainFrame.Position.X + 20, mainFrame.Position.Y + 255)
    fovLabel.Color = Color3.fromRGB(200, 200, 220)
    fovLabel.Size = 11
    fovLabel.Font = Drawing.Fonts.Plex
    fovLabel.Outlined = true
    fovLabel.OutlineColor = Color3.fromRGB(0, 0, 0)
    fovLabel.Visible = true
    guiObjects.fovLabel = fovLabel
    
    local fovSlider = Drawing.new("Square")
    fovSlider.Size = Vector2.new(150, 4)
    fovSlider.Position = Vector2.new(mainFrame.Position.X + 130, mainFrame.Position.Y + 263)
    fovSlider.Color = Color3.fromRGB(50, 50, 80)
    fovSlider.Transparency = 0.8
    fovSlider.Filled = true
    fovSlider.Visible = true
    guiObjects.fovSlider = fovSlider
    
    local fovFill = Drawing.new("Square")
    fovFill.Size = Vector2.new(75, 4)
    fovFill.Position = Vector2.new(mainFrame.Position.X + 130, mainFrame.Position.Y + 263)
    fovFill.Color = Color3.fromRGB(100, 80, 200)
    fovFill.Transparency = 0.8
    fovFill.Filled = true
    fovFill.Visible = true
    guiObjects.fovFill = fovFill
    
    local smoothLabel = Drawing.new("Text")
    smoothLabel.Text = "Smooth: 70"
    smoothLabel.Position = Vector2.new(mainFrame.Position.X + 20, mainFrame.Position.Y + 290)
    smoothLabel.Color = Color3.fromRGB(200, 200, 220)
    smoothLabel.Size = 11
    smoothLabel.Font = Drawing.Fonts.Plex
    smoothLabel.Outlined = true
    smoothLabel.OutlineColor = Color3.fromRGB(0, 0, 0)
    smoothLabel.Visible = true
    guiObjects.smoothLabel = smoothLabel
    
    local smoothSlider = Drawing.new("Square")
    smoothSlider.Size = Vector2.new(150, 4)
    smoothSlider.Position = Vector2.new(mainFrame.Position.X + 130, mainFrame.Position.Y + 298)
    smoothSlider.Color = Color3.fromRGB(50, 50, 80)
    smoothSlider.Transparency = 0.8
    smoothSlider.Filled = true
    smoothSlider.Visible = true
    guiObjects.smoothSlider = smoothSlider
    
    local smoothFill = Drawing.new("Square")
    smoothFill.Size = Vector2.new(105, 4)
    smoothFill.Position = Vector2.new(mainFrame.Position.X + 130, mainFrame.Position.Y + 298)
    smoothFill.Color = Color3.fromRGB(100, 80, 200)
    smoothFill.Transparency = 0.8
    smoothFill.Filled = true
    smoothFill.Visible = true
    guiObjects.smoothFill = smoothFill
    
    local silentBtn = Drawing.new("Square")
    silentBtn.Size = Vector2.new(250, 28)
    silentBtn.Position = Vector2.new(mainFrame.Position.X + 35, mainFrame.Position.Y + 335)
    silentBtn.Color = Color3.fromRGB(40, 40, 65)
    silentBtn.Transparency = 0.85
    silentBtn.Filled = true
    silentBtn.Visible = true
    guiObjects.silentBtn = silentBtn
    
    local silentText = Drawing.new("Text")
    silentText.Text = "Silent Aim: ON"
    silentText.Position = Vector2.new(silentBtn.Position.X + 10, silentBtn.Position.Y + 6)
    silentText.Color = Color3.fromRGB(200, 200, 220)
    silentText.Size = 11
    silentText.Font = Drawing.Fonts.Plex
    silentText.Outlined = true
    silentText.OutlineColor = Color3.fromRGB(0, 0, 0)
    silentText.Visible = true
    guiObjects.silentText = silentText
    
    local silentOn = true
    
    local statusText = Drawing.new("Text")
    statusText.Text = "INSERT to toggle | Mode: HvH"
    statusText.Position = Vector2.new(mainFrame.Position.X + 10, mainFrame.Position.Y + 440)
    statusText.Color = Color3.fromRGB(100, 150, 200)
    statusText.Size = 9
    statusText.Font = Drawing.Fonts.Plex
    statusText.Outlined = true
    statusText.OutlineColor = Color3.fromRGB(0, 0, 0)
    statusText.Visible = true
    guiObjects.statusText = statusText
    
    local fovCircle = Drawing.new("Circle")
    fovCircle.Radius = 100
    fovCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    fovCircle.Color = Color3.fromRGB(150, 50, 255)
    fovCircle.Thickness = 2
    fovCircle.Filled = false
    fovCircle.Visible = true
    guiObjects.fovCircle = fovCircle
    
    return guiObjects, featStates, featTexts, silentOn
end

-- ====== ENEMY DETECTION ======
local function getEnemies()
    local enemies = {}
    local char = player.Character
    if not char or not char.PrimaryPart then return enemies end
    
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player then
            local c = p.Character
            if c and c.PrimaryPart then
                local h = c:FindFirstChild("Humanoid")
                if h and h.Health > 0 then
                    local myTeam = player:FindFirstChild("Team")
                    local theirTeam = p:FindFirstChild("Team")
                    local isTeammate = myTeam and theirTeam and myTeam.Name == theirTeam.Name
                    
                    if not isTeammate then
                        local pos = c.PrimaryPart.Position
                        local screenPos = Camera:WorldToViewportPoint(pos)
                        table.insert(enemies, {
                            Player = p,
                            Character = c,
                            Position = pos,
                            Distance = (char.PrimaryPart.Position - pos).Magnitude,
                            ScreenX = screenPos.X,
                            ScreenY = screenPos.Y,
                            OnScreen = screenPos.Z > 0,
                            Health = h.Health,
                            MaxHealth = h.MaxHealth,
                            Humanoid = h,
                        })
                    end
                end
            end
        end
    end
    
    table.sort(enemies, function(a, b) return a.Distance < b.Distance end)
    return enemies
end

-- ====== ESP ======
local espObjects = {}

local function updateESP()
    for _, obj in ipairs(espObjects) do
        if obj and obj.Parent then obj:Destroy() end
    end
    espObjects = {}
    
    if not Config.ESP then return end
    
    local enemies = getEnemies()
    for _, enemy in ipairs(enemies) do
        if enemy.OnScreen then
            local visible = true
            local color = visible and Config.VisibleColor or Config.InvisibleColor
            
            local box = Drawing.new("Square")
            box.Size = Vector2.new(40, 60)
            box.Position = Vector2.new(enemy.ScreenX - 20, enemy.ScreenY - 60)
            box.Color = color
            box.Thickness = 2
            box.Filled = false
            box.Visible = true
            espObjects[#espObjects + 1] = box
            
            local name = Drawing.new("Text")
            name.Text = enemy.Player.Name
            name.Position = Vector2.new(enemy.ScreenX - 40, enemy.ScreenY - 75)
            name.Color = Color3.fromRGB(255, 255, 255)
            name.Size = 10
            name.Font = Drawing.Fonts.Plex
            name.Outlined = true
            name.OutlineColor = Color3.fromRGB(0, 0, 0)
            name.Visible = true
            espObjects[#espObjects + 1] = name
        end
    end
end

-- ====== AIMBOT ======
local function runAimbot()
    if not Config.Aimbot then return end
    
    local enemies = getEnemies()
    if #enemies == 0 then return end
    
    local target = enemies[1]
    if target.OnScreen then
        local viewport = Camera.ViewportSize
        local centerX = viewport.X / 2
        local centerY = viewport.Y / 2
        local offsetX = target.ScreenX - centerX
        local offsetY = target.ScreenY - centerY
        local fovAngle = math.sqrt(offsetX^2 + offsetY^2) / math.min(viewport.X, viewport.Y) * 180
        
        if fovAngle <= Config.FOV then
            if Config.SilentAim then
                local lookAt = CFrame.lookAt(Camera.CFrame.Position, target.Position)
                Camera.CFrame = Camera.CFrame:Lerp(lookAt, Config.Smoothness / 100)
            else
                mousemoveabs(target.ScreenX, target.ScreenY)
            end
        end
    end
end

-- ====== TRIGGERBOT ======
local triggerCooldown = 0

local function runTriggerbot()
    if not Config.Triggerbot then return end
    if tick() - triggerCooldown < 0.1 then return end
    
    local mousePos = mouse.Hit.Position
    local enemies = getEnemies()
    
    for _, enemy in ipairs(enemies) do
        if (enemy.Position - mousePos).Magnitude < 3 then
            mouse1click()
            triggerCooldown = tick()
            break
        end
    end
end

-- ====== THIRD PERSON ======
local function updateThirdPerson()
    if not Config.ThirdPerson then
        Camera.CameraType = Enum.CameraType.Custom
        return
    end
    
    local char = player.Character
    if not char or not char.PrimaryPart then return
    
    local offset = 10
    local camPos = char.PrimaryPart.Position - (Camera.CFrame.LookVector * offset) + Vector3.new(0, 3, 0)
    Camera.CameraType = Enum.CameraType.Scriptable
    Camera.CFrame = CFrame.lookAt(camPos, char.PrimaryPart.Position + Vector3.new(0, 1, 0))
end

-- ====== GUI UPDATE ======
local gui, featStates, featTexts, silentOn = createGUI()
local currentMode = "HvH"

-- ====== MAIN LOOP ======
RunService.Stepped:Connect(function()
    runAimbot()
    updateESP()
    runTriggerbot()
    updateThirdPerson()
    
    if gui and gui.fovCircle then
        local size = (Config.FOV / 180) * 400
        gui.fovCircle.Radius = size / 2
        gui.fovCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    end
end)

-- ====== INSERT KEY ======
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Insert then
        if gui then
            local visible = gui.mainFrame.Visible
            for _, obj in pairs(gui) do
                if obj and obj.Visible ~= nil then
                    obj.Visible = not visible
                end
            end
        end
    end
end)

-- ====== STARTUP ======
print("j00bh00k Vaderhaxx Edition Loaded")
print("Using offsets version-9d412f44a6fe4081")
print("Press INSERT to toggle GUI")
