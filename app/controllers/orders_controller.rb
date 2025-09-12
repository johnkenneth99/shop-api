class OrdersController < ApplicationController
  before_action :set_order, only: %i[ show  ]
  # GET /orders
  def index
    @orders = Order.where(user_id: @current_user.id)

    @mapped_orders = @orders.map do | order |
       details = order.order_product

       mapped_details = details.map do | detail |
        product = Product.find(detail.product_id)
        detail.as_json.merge(product_name: product.name)
       end

       order.as_json.merge(details: mapped_details)
    end

    render json: @mapped_orders
  end

  # GET /orders/1
  def show
    render json: @order
  end

  # POST /orders
  def create
    Order.transaction do
      @order = Order.new(user_id: @current_user.id)
      @order.save!

      mapped_order = order_product_params[:products].map do | product |
        product.merge(order_id: @order.id)
      end

      @order_product = OrderProduct.create!(mapped_order)

      render json: { order: @order, order_product: @order_product }, status: :created
    end

  rescue ActiveRecord::RecordInvalid => errors
    render json: errors.record.errors, status: :unprocessable_entity
  end

  private
    def set_order
      @order = Order.find(params.expect(:id))
    end

    def order_product_params
      params.expect(order: [ products: [ [ :quantity, :product_id, :price, :total ] ] ])
    end
end
