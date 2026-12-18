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

  class AdCampaignGet < AdObject

    field :account_id, 'int'
    field :activities, 'object'
    field :ad_set_goal, 'object'
    field :adlabels, { list: 'object' }
    field :adset_schedule, { list: 'object' }
    field :anchor_event_attribution_window_days, 'int'
    field :asset_feed_id, 'int'
    field :attribution_count_type, 'string'
    field :attribution_spec, { list: 'object' }
    field :automatic_manual_state, 'string'
    field :bid_adjustments, 'object'
    field :bid_amount, 'int'
    field :bid_constraints, 'object'
    field :bid_info, 'hash'
    field :bid_schedules, { list: 'object' }
    field :bid_strategy, 'string'
    field :billing_event, 'string'
    field :brand_safety_config, 'object'
    field :budget_remaining, 'string'
    field :campaign, 'object'
    field :campaign_actions, 'object'
    field :campaign_active_time, 'string'
    field :campaign_attribution, 'string'
    field :campaign_goal, 'object'
    field :campaign_id, 'int'
    field :configured_status, 'string'
    field :contextual_bundling_spec, 'object'
    field :conversion_pixel_id, 'int'
    field :created_time, 'mixed'
    field :creative_sequence, { list: 'string' }
    field :creative_sequence_repetition_pattern, 'string'
    field :daily_budget, 'string'
    field :daily_min_spend_target, 'string'
    field :daily_spend_cap, 'string'
    field :delivery_estimate, 'object'
    field :destination_type, 'string'
    field :dsa_beneficiary, 'string'
    field :dsa_payor, 'string'
    field :effective_status, 'string'
    field :end_time, 'mixed'
    field :existing_customer_budget_percentage, 'int'
    field :frequency_control_specs, { list: 'object' }
    field :has_active_aco_autoflow_ad, 'bool'
    field :has_active_da_aco_ad, 'bool'
    field :has_bid_schedules_enabled, 'bool'
    field :id, 'int'
    field :instagram_user_id, 'int'
    field :is_autobid, 'bool'
    field :is_average_price_pacing, 'bool'
    field :is_ba_skip_delayed_eligible, 'bool'
    field :is_budget_schedule_enabled, 'bool'
    field :is_dc_follow_optimized, 'bool'
    field :is_dynamic_creative, 'bool'
    field :is_dynamic_creative_format_automation, 'bool'
    field :is_dynamic_creative_optimization, 'bool'
    field :is_incremental_attribution_enabled, 'bool'
    field :is_organic_ad_joint_optimized, 'bool'
    field :is_sequenced_conversion_creation, 'bool'
    field :issues_info, { list: 'object' }
    field :learning_stage_info, 'object'
    field :lifetime_budget, 'string'
    field :lifetime_imps, 'int'
    field :lifetime_min_spend_target, 'string'
    field :lifetime_spend_cap, 'string'
    field :lifetime_target_spend, 'object'
    field :live_video_ad_campaign_config, 'object'
    field :max_budget_spend_percentage, 'string'
    field :min_budget_spend_percentage, 'string'
    field :minimum_budget_required, 'int'
    field :multi_event_conversion_attribution_window_seconds, 'int'
    field :multi_optimization_goal_weight, 'string'
    field :name, 'string'
    field :neko_has_mixed_promoted_objects, 'bool'
    field :neko_promoted_object_id, 'int'
    field :neko_promoted_object_url, 'string'
    field :optimization_goal, 'string'
    field :optimization_path, { list: 'object' }
    field :optimization_sub_event, 'string'
    field :pacing_type, { list: 'string' }
    field :placement_soft_opt_out, 'object'
    field :product_delivery_preference, 'object'
    field :promoted_object, 'object'
    field :recommendations, { list: 'object' }
    field :recurring_budget_semantics, 'bool'
    field :regional_regulated_categories, { list: 'string' }
    field :regional_regulation_identities, 'object'
    field :review_feedback, 'string'
    field :rf_prediction_id, 'string'
    field :source_adset_id, 'string'
    field :special_ad_categories, { list: 'string' }
    field :start_time, 'mixed'
    field :status, 'string'
    field :targeting, 'object'
    field :targeting_optimization_types, { list: 'object' }
    field :targetingsentencelines, 'object'
    field :time_based_ad_rotation_id_blocks, { list: { list: 'int' } }
    field :time_based_ad_rotation_intervals, { list: 'int' }
    field :top_observations, { list: 'string' }
    field :updated_time, 'mixed'
    field :use_new_app_click, 'bool'
    field :use_upstream_event, 'bool'
    field :value_rule_set_id, 'int'
    field :value_rules_applied, 'bool'
    has_no_get
    has_no_post
    has_no_delete

  end
end
