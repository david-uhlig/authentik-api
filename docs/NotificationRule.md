# Authentik::Api::NotificationRule

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **pk** | **String** |  | [readonly] |
| **name** | **String** |  |  |
| **transports** | **Array&lt;String&gt;** | Select which transports should be used to notify the user. Select a transport in Local mode to show the notification in the authentik UI. If none are selected, no notification is created. | [optional] |
| **severity** | [**SeverityEnum**](SeverityEnum.md) | Controls which severity level the created notifications will have. | [optional] |
| **destination_group** | **String** | Define which group of users this notification should be sent and shown to. If left empty, Notification won&#39;t ben sent. | [optional] |
| **destination_group_obj** | [**Group**](Group.md) |  | [readonly] |
| **destination_event_user** | **Boolean** | When enabled, notification will be sent to user the user that triggered the event.When destination_group is configured, notification is sent to both. | [optional] |

## Example

```ruby
require 'authentik-api'

instance = Authentik::Api::NotificationRule.new(
  pk: null,
  name: null,
  transports: null,
  severity: null,
  destination_group: null,
  destination_group_obj: null,
  destination_event_user: null
)
```

