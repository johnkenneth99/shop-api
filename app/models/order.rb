class Order < ApplicationRecord
  belongs_to :user
  has_many :order_product, dependent: :destroy
end
