# @capgo/capacitor-persona

<a href="https://capgo.app/?ref=plugin_persona"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-persona" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_persona">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_persona) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-persona` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-persona to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_persona) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_persona)

<p align="center">
  <img src="https://capgo.app/icons/plugins/persona.svg" alt="Persona plugin icon" width="300" />
</p>

Launch [Persona Inquiry](https://docs.withpersona.com/docs/inquiry-overview) flows from Capacitor apps on iOS and Android. Use template IDs or resume existing inquiries, prefill fields, and listen for completion, cancel, and error events in JavaScript.

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## What it covers

- Start a Persona Inquiry from a template ID, template version, or existing inquiry ID
- Prefill inquiry fields and set sandbox or production environment
- Receive `inquiryComplete`, `inquiryCanceled`, and `inquiryError` events in the WebView layer
- Native Persona SDK integration on iOS (`PersonaInquirySDK2` 3.x) and Android (`com.withpersona.sdk2:inquiry` 2.x)

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\*       | v9.\*.\*                | ✅          |
| v8.\*.\*       | v8.\*.\*                | On demand   |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (for example, plugin v9 for Capacitor 9).

## Migrating from v8 to v9

v9 of `@capgo/capacitor-persona` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-persona@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-persona` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-persona
npx cap sync
```

Docs: [capgo.app/docs/plugins/persona/](https://capgo.app/docs/plugins/persona/)

## Usage

```ts
import { Persona } from '@capgo/capacitor-persona';

await Persona.addListener('inquiryComplete', (result) => {
  console.log('Persona complete', result.inquiryId, result.status, result.fields);
});

await Persona.addListener('inquiryCanceled', (result) => {
  console.log('Persona canceled', result.inquiryId, result.sessionToken);
});

await Persona.addListener('inquiryError', (result) => {
  console.error('Persona error', result.error, result.errorCode);
});

await Persona.startInquiry({
  templateId: 'itmpl_EXAMPLE',
  environment: 'sandbox',
  referenceId: 'user_123',
  fields: {
    name_first: 'Alex',
    age: 29,
    is_verified_user: true,
  },
});
```

Use Persona webhooks on your backend for authoritative verification status. SDK callbacks are best for UX, not compliance decisions.

## iOS setup

1. Run `npx cap sync ios`.
2. Ensure the iOS deployment target is **15.0** or newer (matches the plugin podspec and `Package.swift`).
3. Build with **Xcode 26.2 or newer**. Persona 3.x ships as a binary XCFramework whose Swift interface is produced by a current Swift 6 toolchain; older Xcode releases are not verified.
4. Add usage descriptions to `ios/App/App/Info.plist`. Persona requires camera and location strings for every template, and microphone when a template records video:

```xml
<key>NSCameraUsageDescription</key>
<string>We use the camera to verify your identity.</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>We use your location during identity verification.</string>
<key>NSMicrophoneUsageDescription</key>
<string>We use the microphone when a verification records video.</string>
<key>NSBluetoothAlwaysUsageDescription</key>
<string>We use Bluetooth during identity verification when required.</string>
```

Templates that use NFC additionally need `NFCReaderUsageDescription`, the NFC Tag Reading capability, and the ISO7816 application identifiers listed in Persona's [iOS integration guide](https://docs.withpersona.com/ios-sdk-v2-integration-guide).

5. Dependency resolution: Swift Package Manager projects (the Capacitor 9 default) resolve `inquiry-ios-2` at exactly **3.11.0** through the plugin `Package.swift`. CocoaPods projects resolve the `PersonaInquirySDK2` **3.11.0** pod (Persona resumed CocoaPods publishing with 3.8.0).

## Android setup

1. Run `npx cap sync android`.
2. In the app root `android/build.gradle`, add Persona's Maven repository so Gradle can resolve the inquiry SDK:

```gradle
allprojects {
  repositories {
    google()
    mavenCentral()
    maven { url 'https://sdk.withpersona.com/android/releases' }
  }
}
```

3. The plugin library targets **minSdk 24** and depends on `com.withpersona.sdk2:inquiry` (default **2.59.1**, overridable with `personaInquiryVersion` in Gradle). Versions 2.56.0 and newer are published to Maven Central only; the Persona Maven repository above still serves older pins.

## Upgrading from 8.1.x

Plugin 8.2.0 moves iOS to Persona Inquiry SDK 3.11.0 and Android to 2.59.1. No JavaScript changes are required.

- `inquiryError` events on iOS now include `errorCode` (and `cause` for misconfigured inquiries); see `InquiryErrorInfo` below.
- `locale` now works together with `templateVersion` on iOS.
- On iOS, an invalid `templateVersion` is now reported through `inquiryError` (`errorCode: "misconfigured"`) instead of rejecting the `startInquiry` promise, matching `templateId` and Android.
- iOS builds need Xcode 26.2 or newer.
- Persona removed client-side theming in SDK 3; configure appearance in the Persona Dashboard Theme Editor.

## API

<docgen-index>

* [`startInquiry(...)`](#startinquiry)
* [`addListener('inquiryComplete', ...)`](#addlistenerinquirycomplete-)
* [`addListener('inquiryCanceled', ...)`](#addlistenerinquirycanceled-)
* [`addListener('inquiryError', ...)`](#addlistenerinquiryerror-)
* [`removeAllListeners()`](#removealllisteners)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)
* [Type Aliases](#type-aliases)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### startInquiry(...)

```typescript
startInquiry(options: StartInquiryOptions) => Promise<void>
```

Launch a Persona Inquiry flow.

| Param         | Type                                                                |
| ------------- | ------------------------------------------------------------------- |
| **`options`** | <code><a href="#startinquiryoptions">StartInquiryOptions</a></code> |

--------------------


### addListener('inquiryComplete', ...)

```typescript
addListener(eventName: 'inquiryComplete', listenerFunc: (info: InquiryCompleteInfo) => void) => Promise<PluginListenerHandle>
```

Listen for successful completion.

| Param              | Type                                                                                   |
| ------------------ | -------------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'inquiryComplete'</code>                                                         |
| **`listenerFunc`** | <code>(info: <a href="#inquirycompleteinfo">InquiryCompleteInfo</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener('inquiryCanceled', ...)

```typescript
addListener(eventName: 'inquiryCanceled', listenerFunc: (info: InquiryCanceledInfo) => void) => Promise<PluginListenerHandle>
```

Listen for cancellation.

| Param              | Type                                                                                   |
| ------------------ | -------------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'inquiryCanceled'</code>                                                         |
| **`listenerFunc`** | <code>(info: <a href="#inquirycanceledinfo">InquiryCanceledInfo</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### addListener('inquiryError', ...)

```typescript
addListener(eventName: 'inquiryError', listenerFunc: (info: InquiryErrorInfo) => void) => Promise<PluginListenerHandle>
```

Listen for unrecoverable errors.

| Param              | Type                                                                             |
| ------------------ | -------------------------------------------------------------------------------- |
| **`eventName`**    | <code>'inquiryError'</code>                                                      |
| **`listenerFunc`** | <code>(info: <a href="#inquiryerrorinfo">InquiryErrorInfo</a>) =&gt; void</code> |

**Returns:** <code>Promise&lt;<a href="#pluginlistenerhandle">PluginListenerHandle</a>&gt;</code>

--------------------


### removeAllListeners()

```typescript
removeAllListeners() => Promise<void>
```

Remove all registered listeners for this plugin instance.

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

On web, resolves with `{ version: 'web' }`.

On a native binary built before this method existed (9.1.0), the call rejects with
code `UNIMPLEMENTED`: treat that as a plugin version older than 9.1.0.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 9.1.0

--------------------


### Interfaces


#### PluginListenerHandle

| Prop         | Type                                      |
| ------------ | ----------------------------------------- |
| **`remove`** | <code>() =&gt; Promise&lt;void&gt;</code> |


#### InquiryCompleteInfo

Payload emitted when an Inquiry is completed.

| Prop            | Type                                                                                                                    |
| --------------- | ----------------------------------------------------------------------------------------------------------------------- |
| **`inquiryId`** | <code>string</code>                                                                                                     |
| **`status`**    | <code>string</code>                                                                                                     |
| **`fields`**    | <code><a href="#record">Record</a>&lt;string, <a href="#personaresultfieldvalue">PersonaResultFieldValue</a>&gt;</code> |


#### InquiryCanceledInfo

Payload emitted when an Inquiry is canceled.

| Prop               | Type                |
| ------------------ | ------------------- |
| **`inquiryId`**    | <code>string</code> |
| **`sessionToken`** | <code>string</code> |


#### InquiryErrorInfo

Payload emitted when an Inquiry errors.

| Prop            | Type                | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| --------------- | ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **`error`**     | <code>string</code> | Human-readable description from the Persona SDK.                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| **`errorCode`** | <code>string</code> | Stable, platform-specific code. iOS (Persona SDK 3.x) emits the `PersonaError` case name: `networking`, `invalidSessionToken`, `oneTimeLinkCodeInvalid`, `rateLimitExceeded`, `camera`, `gps`, `permissions`, `misconfigured`, `other`, or `unknown` for cases added by a newer SDK. Android (Persona SDK 2.x) emits the SDK `ErrorCode` enum name, for example `NetworkError`, `CameraPermissionError`, `SdkConfigurationError`, `SessionTokenError`, `RateLimitExceeded`, `InvalidOneTimeLinkCode`, `UnexpectedError`. |
| **`cause`**     | <code>string</code> | Additional detail when available. On iOS this is the `InquiryConfigurationError` description for `misconfigured` errors; on Android it is the SDK `cause` string.                                                                                                                                                                                                                                                                                                                                                        |


### Type Aliases


#### StartInquiryOptions

Input payload used to launch an Inquiry.

Provide exactly one of `inquiryId`, `templateId`, or `templateVersion`.

<code><a href="#startinquirysharedoptions">StartInquirySharedOptions</a> & ( | { /** * Existing Inquiry ID created on your backend. */ inquiryId: string; templateId?: never; templateVersion?: never; } | { /** * Inquiry template ID from Persona Dashboard (recommended). */ templateId: string; inquiryId?: never; templateVersion?: never; } | { /** * Inquiry template version ID from Persona Dashboard. * * Validated by the Persona SDK: an invalid value is reported through * `inquiryError` (`errorCode: "misconfigured"` on iOS) rather than by * rejecting the `startInquiry` promise. */ templateVersion: string; inquiryId?: never; templateId?: never; } )</code>


#### StartInquirySharedOptions

<code>{ /** * Session token required when resuming an existing Inquiry. */ sessionToken?: string; /** * Your internal user reference. */ referenceId?: string; /** * Persona account ID. */ accountId?: string; /** * Persona environment. * * @default 'production' */ environment?: <a href="#personaenvironment">PersonaEnvironment</a>; /** * Locale override, for example `en`, `fr`, `es`. * * Supported with `inquiryId`, `templateId`, and `templateVersion` on both platforms * (iOS support for `templateVersion` requires plugin 8.2.0 or newer). */ locale?: string; /** * Optional fields pre-written into the Inquiry. */ fields?: <a href="#record">Record</a>&lt;string, <a href="#personafieldvalue">PersonaFieldValue</a>&gt;; }</code>


#### PersonaEnvironment

Environment where Persona should run.

<code>'production' | 'sandbox'</code>


#### Record

Construct a type with a set of properties K of type T

<code>{ [P in K]: T; }</code>


#### PersonaFieldValue

Supported field value types for pre-writing Inquiry fields.

<code>string | number | boolean | string[]</code>


#### PersonaResultFieldValue

Serialized field value returned in Inquiry result callbacks.

<code>string | number | boolean | string[] | null</code>

</docgen-api>
