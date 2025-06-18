class Products::WishlistsController < ApplicationController
  before_action :set_wishlist
  before_action :set_product

  def create
    @wishlist.wishlist_products.where(product: @product).first_or_create
    redirect_to @wishlist, notice: "#{@product.name} added to wishlist."
  end

  def destroy
    @wishlist.wishlist_products.where(product: @product).destroy_all
    redirect_to @wishlist, notice: "#{@product.name} removed from wishlist."
  end

  private

  def set_product
    @product = Product.find(params[:product_id])
  end

  def set_wishlist
    @wishlist = Current.user.wishlists.find_by(id: params[:wishlist_id]) || Current.user.wishlists.create(name: "My Wishlist")
  end
end
