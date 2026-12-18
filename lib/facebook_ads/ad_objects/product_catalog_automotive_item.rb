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

  class ProductCatalogAutomotiveItem < AdObject

    field :id, 'string'
    has_no_get
    has_no_post
    has_no_delete

    has_edge :genget, path: "" do |edge|
      edge.get 'ProductCatalogAutomotiveItemGet' do |api|
        api.has_param :display_format, { enum: -> { ProductCatalogAutomotiveItemGet::DISPLAY_FORMAT }}
      end
    end

  end
end
