# Ruby SDK usage notes

## Boot before starting workers

Call `FacebookAds.eager_load!` once during single-threaded boot, before Puma, Sidekiq, or other workers first use SDK classes concurrently:

```ruby
require 'facebook_ads'
FacebookAds.eager_load!
# Start worker threads after this call completes.
```

The call loads the AdObject graph. It preserves normal lazy loading until invoked and does not eagerly load ServerSide dependencies. Calling it after other threads start autoloading cannot recover a process already deadlocked. This boot step does not make shared mutable SDK objects, batch contexts, or global configuration thread-safe.

## Returned fields

Returned breakdown values that have no generated reader remain available through indexed access, for example `insight[:hourly_stats_aggregated_by_advertiser_time_zone]`. A field constant cannot make an unsupported server field available.

Generic `object` fields preserve plain strings such as an ad-rule filter value of `ADSET`, while JSON-encoded values still decode. This field-level behavior does not relax JSON parsing of an API response body.

## Independent integrations

Use independent sessions for integrations with different access tokens:

```ruby
session = FacebookAds::Session.new(access_token: access_token, app_secret: app_secret)
account = FacebookAds::AdAccount.get('act_<ACCOUNT_ID>', ['id', 'name'], session)
# The equivalent options-hash shortcut also accepts Ruby 3 keyword arguments.
```

For Conversions API requests, supply the token on each request:

```ruby
request = FacebookAds::ServerSide::EventRequest.new(
  pixel_id: pixel_id, access_token: access_token, events: events
)
response = request.execute
```

Custom HTTP clients also receive the explicitly supplied request token. Requests without one retain the configured-token fallback. A configured app secret used by a custom client must belong to the app associated with the selected token. Avoid changing process-wide configuration per request or sharing mutable sessions between integrations.

## Summary metadata and pagination

```ruby
campaigns = account.campaigns(summary: 'total_count')
total = campaigns.total_count
metadata = campaigns.summary
```

These accessors fetch one page when necessary; they do not traverse the whole collection. `count` and `length` still count fetched objects. `total_count` returns `nil` when the API does not provide it. `reload!` clears summary metadata along with the collection.

An edge is a lazy collection. For example, `creative.previews(ad_format: 'DESKTOP_FEED_STANDARD').first[:body]` accesses the first preview body. Authorization to view the returned preview remains subject to the API.

## Generic requests

Use `APIRequest` for documented public operations that lack a convenience method. For a supported multi-ID read:

```ruby
response = FacebookAds::APIRequest.new(:get, '',
  session: session,
  params: {ids: ids.join(','), fields: ['name', 'status'].join(',')},
  options: {}
).execute
objects_by_id = response.result
```

The response remains a mapping of IDs to data. Validate endpoint support, fields, and permissions for the selected Graph API version.

Field expansions may include nested data that the edge proxy does not reuse. Read already returned nested values through indexed attributes when appropriate. Automatic reuse of expanded edges remains unresolved.

## Compatibility limits

Scope serialization, Rails-specific JSON failures, and account-specific API errors need separate current-version reproductions. The SDK still uses the declared public API schema; it does not infer fields or permissions from Ads Manager internal requests. Successful event receipt does not establish attribution or dashboard deduplication.

- [Marketing API reference](https://developers.facebook.com/docs/marketing-api/reference/)
- [Conversions API parameters](https://developers.facebook.com/docs/marketing-api/conversions-api/parameters/)
