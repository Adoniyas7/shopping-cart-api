class CartItemService
  attr_reader :cart

  def initialize(cart)
    @cart = cart
  end

  def list_items
    cart.cart_items.includes(:item).map do |cart_item|
      cart_item.attributes.merge("item" => cart_item.item.attributes)
    end
  end

  def add_item(item_params)
    cart_item = cart.cart_items.new(item_params)
    if cart_item.save
      { success: true, cart_item: cart_item }
    else
      { success: false, errors: cart_item.errors }
    end
  end

  def remove_item(cart_item_id)
    cart_item = cart.cart_items.find_by(id: cart_item_id)

    if cart_item
      cart_item.destroy
      { success: true }
    else
      { success: false, errors: "Cart item not found" }
    end
  end

  def update_item(cart_item_id, item_params)
    cart_item = cart.cart_items.find_by(id: cart_item_id)

    if cart_item
      if cart_item.update(item_params)
        { success: true, cart_item: cart_item }
      else
        { success: false, errors: cart_item.errors }
      end
    else
      { success: false, errors: "Cart item not found" }
    end
  end
end
