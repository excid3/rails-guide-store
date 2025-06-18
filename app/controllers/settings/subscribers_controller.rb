class Settings::SubscribersController < Settings::BaseController
  admin_access_only

  def index
    @subscribers = Subscriber.includes(:product)
    @subscribers = @subscribers.where(product_id: params[:product_id]) if params[:product_id].present?
  end

  def show
    @subscriber = Subscriber.find(params[:id])
  end
end
