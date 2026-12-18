# Copyright (c) Meta Platforms, Inc. and affiliates.
# All rights reserved.

# This source code is licensed under the license found in the
# LICENSE file in the root directory of this source tree.

# FB:AUTOGEN

module FacebookAds
  # This class is auto-generated.

  # For any issues or feature requests related to this class, please let us know
  # on github and we'll fix in our codegen framework. We'll not be able to accept
  # pull request for this class.

  class ProductCatalogFlightItemGet < AdObject
    CAPABILITIES = [
      "B2C_MARKETPLACE",
      "C2C_MARKETPLACE",
      "DA",
      "DAILY_DEALS",
      "DAILY_DEALS_LEGACY",
      "IG_PRODUCT_TAGGING",
      "MARKETPLACE",
      "MARKETPLACE_ADS_DEPRECATED",
      "MARKETPLACE_SHOPS",
      "MINI_SHOPS",
      "OFFLINE_CONVERSIONS",
      "SHOPS",
      "UNIVERSAL_CHECKOUT",
      "WHATSAPP",
    ]

    CAPABILITIES_DISABLED_BY_USER = [
      "B2C_MARKETPLACE",
      "BIZ_MSG_AI_AGENT",
      "BUSINESS_INBOX_IN_MESSENGER",
      "BUY_ON_FACEBOOK",
      "C2C_MARKETPLACE",
      "CPAS_PARENT_CATALOG",
      "DA",
      "DAILY_DEALS",
      "DAILY_DEALS_LEGACY",
      "EVENT",
      "EVENT_DEPRECATED",
      "GROUPS",
      "IG_ONSITE_SHOPPING",
      "IG_PRODUCT_TAGGING",
      "LDP",
      "MARKETPLACE",
      "MARKETPLACE_ADS_DEPRECATED",
      "MARKETPLACE_HOME_RENTALS",
      "MARKETPLACE_HOME_SALES",
      "MARKETPLACE_MOTORS",
      "MARKETPLACE_SHOPS",
      "MINI_SHOPS",
      "NEIGHBORHOODS",
      "OFFLINE_CONVERSIONS",
      "ORGANIC_DISCOVERY",
      "PROFILE",
      "SERVICE",
      "SHOPS",
      "TEST_CAPABILITY",
      "UNIVERSAL_CHECKOUT",
      "US_MARKETPLACE",
      "WHATSAPP",
      "WHATSAPP_MARKETING_MESSAGE",
    ]

    CAPABILITIES_RENDERING_CATALOG_MANAGER = [
      "B2C_MARKETPLACE",
      "C2C_MARKETPLACE",
      "DA",
      "DAILY_DEALS",
      "DAILY_DEALS_LEGACY",
      "IG_PRODUCT_TAGGING",
      "MARKETPLACE",
      "MARKETPLACE_ADS_DEPRECATED",
      "MARKETPLACE_SHOPS",
      "MINI_SHOPS",
      "OFFLINE_CONVERSIONS",
      "SHOPS",
      "UNIVERSAL_CHECKOUT",
      "WHATSAPP",
    ]

    DISPLAY_FORMAT = [
      "CAROUSEL_AD",
      "SHOPS_PDP",
      "SINGLE_AD",
    ]

    IMAGE_FETCH_STATUS = [
      "DIRECT_UPLOAD",
      "FETCHED",
      "FETCH_FAILED",
      "NO_STATUS",
      "OUTDATED",
      "PARTIAL_FETCH",
    ]

    VISIBILITY = [
      "ACTIVE",
      "ARCHIVED",
      "HIDDEN",
      "LEGACY_PUBLIC",
      "PUBLISHED",
      "STAGING",
      "VISIBLE_ONLY_WITH_OVERRIDES",
      "WHITELIST_ONLY",
    ]


    field :applinks, 'object'
    field :capabilities, { list: { enum: -> { CAPABILITIES }} }
    field :capabilities_disabled_by_user, { list: { enum: -> { CAPABILITIES_DISABLED_BY_USER }} }
    field :capabilities_rendering_catalog_manager, { list: { enum: -> { CAPABILITIES_RENDERING_CATALOG_MANAGER }} }
    field :catalog_item_overrides, 'object'
    field :channels_to_integrity_status, 'object'
    field :currency, 'string'
    field :custom_label_0, 'string'
    field :custom_label_1, 'string'
    field :custom_label_2, 'string'
    field :custom_label_3, 'string'
    field :custom_label_4, 'string'
    field :custom_number_0, 'int'
    field :custom_number_1, 'int'
    field :custom_number_2, 'int'
    field :custom_number_3, 'int'
    field :custom_number_4, 'int'
    field :default_country, 'string'
    field :default_language_locale, 'string'
    field :description, 'string'
    field :destination_airport, 'string'
    field :destination_city, 'string'
    field :enabled_capability_to_review_status, { list: 'object' }
    field :flight_id, 'string'
    field :id, 'int'
    field :image_fetch_status, { enum: -> { IMAGE_FETCH_STATUS }}
    field :images, { list: 'string' }
    field :is_blackholed, 'bool'
    field :oneway_currency, 'string'
    field :oneway_price, 'string'
    field :origin_airport, 'string'
    field :origin_city, 'string'
    field :override_details, 'object'
    field :price, 'string'
    field :priority, 'int'
    field :product_feed, 'object'
    field :product_priority_0, 'double'
    field :product_priority_1, 'double'
    field :product_priority_2, 'double'
    field :product_priority_3, 'double'
    field :product_priority_4, 'double'
    field :sanitized_images, { list: 'string' }
    field :sanitized_previews, { list: 'string' }
    field :tags, { list: 'string' }
    field :unit_price, 'object'
    field :url, 'string'
    field :url_shimmed, 'string'
    field :validation_errors, 'object'
    field :videos_metadata, 'object'
    field :visibility, { enum: -> { VISIBILITY }}
    has_no_get
    has_no_post
    has_no_delete

  end
end
