# Authentik::Api::OAuth2Provider

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **pk** | **Integer** |  | [readonly] |
| **name** | **String** |  |  |
| **authentication_flow** | **String** | Flow used for authentication when the associated application is accessed by an un-authenticated user. | [optional] |
| **authorization_flow** | **String** | Flow used when authorizing this provider. |  |
| **invalidation_flow** | **String** | Flow used ending the session from a provider. |  |
| **property_mappings** | **Array&lt;String&gt;** |  | [optional] |
| **component** | **String** | Get object component so that we know how to edit the object | [readonly] |
| **assigned_application_slug** | **String** | Internal application name, used in URLs. | [readonly] |
| **assigned_application_name** | **String** | Application&#39;s display Name. | [readonly] |
| **assigned_backchannel_application_slug** | **String** | Internal application name, used in URLs. | [readonly] |
| **assigned_backchannel_application_name** | **String** | Application&#39;s display Name. | [readonly] |
| **verbose_name** | **String** | Return object&#39;s verbose_name | [readonly] |
| **verbose_name_plural** | **String** | Return object&#39;s plural verbose_name | [readonly] |
| **meta_model_name** | **String** | Return internal model name | [readonly] |
| **client_type** | [**ClientTypeEnum**](ClientTypeEnum.md) | Confidential clients are capable of maintaining the confidentiality of their credentials. Public clients are incapable | [optional] |
| **grant_types** | [**Array&lt;GrantTypeEnum&gt;**](GrantTypeEnum.md) |  | [optional] |
| **client_id** | **String** |  | [optional] |
| **client_secret** | **String** |  | [optional] |
| **access_code_validity** | **String** | Access codes not valid on or after current time + this value (Format: hours&#x3D;1;minutes&#x3D;2;seconds&#x3D;3). | [optional] |
| **access_token_validity** | **String** | Tokens not valid on or after current time + this value (Format: hours&#x3D;1;minutes&#x3D;2;seconds&#x3D;3). | [optional] |
| **refresh_token_validity** | **String** | Tokens not valid on or after current time + this value (Format: hours&#x3D;1;minutes&#x3D;2;seconds&#x3D;3). | [optional] |
| **refresh_token_threshold** | **String** | When refreshing a token, if the refresh token is valid for less than this duration, it will be renewed. When set to seconds&#x3D;0, token will always be renewed. (Format: hours&#x3D;1;minutes&#x3D;2;seconds&#x3D;3). | [optional] |
| **refresh_token_revoke_family_on_reuse** | **Boolean** | When a refresh token which has already been rotated is used again, revoke all refresh and access tokens issued from the same authorization. Reuse indicates that the token may have been stolen. | [optional] |
| **refresh_token_reuse_grace_period** | **String** | Allow the most recently rotated refresh token to be used again for this duration without revoking its family, for clients which retry or send concurrent refresh requests. Only applies when revoking the family on reuse is enabled. (Format: hours&#x3D;1;minutes&#x3D;2;seconds&#x3D;3). | [optional] |
| **include_claims_in_id_token** | **Boolean** | Include User claims from scopes in the id_token, for applications that don&#39;t access the userinfo endpoint. | [optional] |
| **signing_key** | **String** | Key used to sign the tokens. | [optional] |
| **encryption_key** | **String** | Key used to encrypt the tokens. When set, tokens will be encrypted and returned as JWEs. | [optional] |
| **redirect_uris** | [**Array&lt;RedirectURI&gt;**](RedirectURI.md) |  |  |
| **logout_uri** | **String** |  | [optional] |
| **logout_method** | [**OAuth2ProviderLogoutMethodEnum**](OAuth2ProviderLogoutMethodEnum.md) | Backchannel logs out with server to server calls. Frontchannel uses iframes in your browser | [optional] |
| **sub_mode** | [**SubModeEnum**](SubModeEnum.md) | Configure what data should be used as unique User Identifier. For most cases, the default should be fine. | [optional] |
| **issuer_mode** | [**IssuerModeEnum**](IssuerModeEnum.md) | Configure how the issuer field of the ID Token should be filled. | [optional] |
| **jwt_federation_sources** | **Array&lt;String&gt;** |  | [optional] |
| **jwt_federation_providers** | **Array&lt;Integer&gt;** |  | [optional] |

## Example

```ruby
require 'authentik-api'

instance = Authentik::Api::OAuth2Provider.new(
  pk: null,
  name: null,
  authentication_flow: null,
  authorization_flow: null,
  invalidation_flow: null,
  property_mappings: null,
  component: null,
  assigned_application_slug: null,
  assigned_application_name: null,
  assigned_backchannel_application_slug: null,
  assigned_backchannel_application_name: null,
  verbose_name: null,
  verbose_name_plural: null,
  meta_model_name: null,
  client_type: null,
  grant_types: null,
  client_id: null,
  client_secret: null,
  access_code_validity: null,
  access_token_validity: null,
  refresh_token_validity: null,
  refresh_token_threshold: null,
  refresh_token_revoke_family_on_reuse: null,
  refresh_token_reuse_grace_period: null,
  include_claims_in_id_token: null,
  signing_key: null,
  encryption_key: null,
  redirect_uris: null,
  logout_uri: null,
  logout_method: null,
  sub_mode: null,
  issuer_mode: null,
  jwt_federation_sources: null,
  jwt_federation_providers: null
)
```

