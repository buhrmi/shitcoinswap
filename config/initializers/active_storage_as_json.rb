Rails.application.config.to_prepare do
  class ActiveStorage::Attachment < ActiveStorage::Record
    DEFAULT_OPTIONS = {
      only: [],
      methods: [ :id, :signed_id, :url, :thumb_url, :name ]
    }

    # :proxy streams through Rails (cacheable by a CDN); :redirect sends a 302 to a signed bucket URL.
    DEFAULT_URL_MODE = :redirect

    def url(*args, mode: nil, **options)
      storage_path(self, mode)
    end

    def thumb_url(mode: nil)
      return url(mode: mode) unless variable?
      storage_path(variant(resize_to_fill: [ 400, 530 ]), mode)
    end

    # Pass url_mode: :proxy or :redirect to override the default.
    def serializable_hash(options = {})
      options = (options || {}).dup
      @url_mode = options.delete(:url_mode)
      options.reverse_merge! DEFAULT_OPTIONS
      super(options)
    ensure
      @url_mode = nil
    end

    private

    def storage_path(target, mode)
      helpers = Rails.application.routes.url_helpers
      case (mode || @url_mode || DEFAULT_URL_MODE).to_sym
      when :proxy then helpers.rails_storage_proxy_path(target, only_path: true)
      when :redirect then helpers.rails_storage_redirect_path(target, only_path: true)
      else raise ArgumentError, "Unknown url mode: #{mode.inspect}"
      end
    end
  end
end
