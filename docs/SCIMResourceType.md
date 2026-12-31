# Authentik::Api::SCIMResourceType

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [readonly] |
| **name** | **String** |  | [readonly] |
| **endpoint** | **String** |  | [readonly] |
| **description** | **String** |  | [readonly] |
| **schema** | **String** |  | [readonly] |
| **schema_extensions** | [**Array&lt;SCIMResourceTypeExtension&gt;**](SCIMResourceTypeExtension.md) |  | [readonly] |

## Example

```ruby
require 'authentik-api'

instance = Authentik::Api::SCIMResourceType.new(
  id: null,
  name: null,
  endpoint: null,
  description: null,
  schema: null,
  schema_extensions: null
)
```

