# Authentik::Api::SCIMProvider

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **pk** | **Integer** |  | [readonly] |
| **name** | **String** |  |  |
| **property_mappings** | **Array&lt;String&gt;** |  | [optional] |
| **property_mappings_group** | **Array&lt;String&gt;** | Property mappings used for group creation/updating. | [optional] |
| **component** | **String** | Get object component so that we know how to edit the object | [readonly] |
| **assigned_backchannel_application_slug** | **String** | Internal application name, used in URLs. | [readonly] |
| **assigned_backchannel_application_name** | **String** | Application&#39;s display Name. | [readonly] |
| **verbose_name** | **String** | Return object&#39;s verbose_name | [readonly] |
| **verbose_name_plural** | **String** | Return object&#39;s plural verbose_name | [readonly] |
| **meta_model_name** | **String** | Return internal model name | [readonly] |
| **url** | **String** | Base URL to SCIM requests, usually ends in /v2 |  |
| **verify_certificates** | **Boolean** |  | [optional] |
| **auth_mode** | [**SCIMAuthenticationModeEnum**](SCIMAuthenticationModeEnum.md) |  | [optional] |
| **auth_basic_user** | **String** | Username used for Basic authentication | [optional] |
| **auth_oauth** | **String** | OAuth Source used for authentication | [optional] |
| **auth_oauth_params** | **Hash&lt;String, Object&gt;** | Additional OAuth parameters, such as grant_type | [optional] |
| **auth_oauth_token_last_updated** | **Time** |  | [readonly] |
| **auth_oauth_token_expires** | **Time** |  | [readonly] |
| **auth_oauth_url_callback** | **String** |  | [readonly] |
| **auth_oauth_url_start** | **String** |  | [readonly] |
| **user_delete_action** | [**OutgoingSyncDeleteAction**](OutgoingSyncDeleteAction.md) |  | [optional] |
| **group_delete_action** | [**OutgoingSyncDeleteAction**](OutgoingSyncDeleteAction.md) |  | [optional] |
| **compatibility_mode** | [**CompatibilityModeEnum**](CompatibilityModeEnum.md) | Alter authentik behavior for vendor-specific SCIM implementations. | [optional] |
| **service_provider_config_cache_timeout** | **String** | Cache duration for ServiceProviderConfig responses. Set minutes&#x3D;0 to disable. | [optional] |
| **exclude_users_service_account** | **Boolean** |  | [optional] |
| **sync_page_size** | **Integer** | Controls the number of objects synced in a single task | [optional] |
| **sync_page_timeout** | **String** | Timeout for synchronization of a single page | [optional] |
| **discovery_enabled** | **Boolean** | When enabled, authentik will attempt to discover existing resources in the remote system. | [optional] |
| **group_filters** | **Array&lt;String&gt;** | Group filters used to define sync-scope for groups. | [optional] |
| **dry_run** | **Boolean** | When enabled, provider will not modify or create objects in the remote system. | [optional] |

## Example

```ruby
require 'authentik-api'

instance = Authentik::Api::SCIMProvider.new(
  pk: null,
  name: null,
  property_mappings: null,
  property_mappings_group: null,
  component: null,
  assigned_backchannel_application_slug: null,
  assigned_backchannel_application_name: null,
  verbose_name: null,
  verbose_name_plural: null,
  meta_model_name: null,
  url: null,
  verify_certificates: null,
  auth_mode: null,
  auth_basic_user: null,
  auth_oauth: null,
  auth_oauth_params: null,
  auth_oauth_token_last_updated: null,
  auth_oauth_token_expires: null,
  auth_oauth_url_callback: null,
  auth_oauth_url_start: null,
  user_delete_action: null,
  group_delete_action: null,
  compatibility_mode: null,
  service_provider_config_cache_timeout: null,
  exclude_users_service_account: null,
  sync_page_size: null,
  sync_page_timeout: null,
  discovery_enabled: null,
  group_filters: null,
  dry_run: null
)
```

