# Authentik::Api::SCIMResourceTypeDiscovery

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **status** | [**SCIMResourceTypeDiscoveryStatusEnum**](SCIMResourceTypeDiscoveryStatusEnum.md) |  | [readonly] |
| **resource_types** | [**Array&lt;SCIMResourceType&gt;**](SCIMResourceType.md) |  | [readonly] |
| **fetched_at** | **Time** | Time the discovery attempt completed, including failed attempts. | [readonly] |
| **cached** | **Boolean** |  | [readonly] |
| **detail** | **String** |  | [readonly] |

## Example

```ruby
require 'authentik-api'

instance = Authentik::Api::SCIMResourceTypeDiscovery.new(
  status: null,
  resource_types: null,
  fetched_at: null,
  cached: null,
  detail: null
)
```

