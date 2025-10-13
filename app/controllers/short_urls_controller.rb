class ShortUrlsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_short_url, only: %i[edit update destroy]

  def index
    @short_urls = current_user.short_urls.order(created_at: :desc)
  end

  def new
    @short_url = current_user.short_urls.new
  end

  def create
    @short_url = current_user.short_urls.new(short_url_params)
    if @short_url.save
      redirect_to short_urls_path, notice: "Encurtamento criado com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @short_url.update(short_url_params)
      redirect_to short_urls_path, notice: "Link atualizado."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @short_url.destroy
    redirect_to short_urls_path, notice: "Link removido."
  end

  private

  def set_short_url
    @short_url = current_user.short_urls.find(params[:id])
  end

  def short_url_params
    params.require(:short_url).permit(:original_url, :title)
  end
end
