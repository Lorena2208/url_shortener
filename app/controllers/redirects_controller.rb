class RedirectsController < ApplicationController
  def show
    @short_url = ShortUrl.find_by(code: params[:code])
    if @short_url
      @short_url.increment_clicks!

      redirect_to ensure_protocol(@short_url.original_url), allow_other_host: true
    else
      render plain: "Link não encontrado", status: :not_found
    end
  end

  private

  def ensure_protocol(url)
    uri = URI.parse(url)
    uri.scheme.present? ? url : "https://#{url}"
  rescue URI::InvalidURIError
    url
  end
end
