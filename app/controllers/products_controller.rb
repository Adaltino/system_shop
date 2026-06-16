class ProductsController < ApplicationController
  before_action :require_admin!, only: [ :new, :create ]

  def index
    @products = Product.includes(:category, :stock)
  end

  def show
    @product = Product.find(params[:id])
  end

  def new
    @product = Product.new
    @product.build_stock
  end

  def create
    @product = Product.new(product_params)

    if @product.save
      redirect_to @product, notice: "Product created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def product_params
    params.require(:product).permit(
      :name,
      :description,
      :price,
      :sku,
      :category_id,
      stock_attributes: [ :quantity ]
    )
  end

  def require_admin!
    return if current_user.admin?

    redirect_to root_path, alert: "Access denied"
  end
end
