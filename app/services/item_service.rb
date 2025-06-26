class ItemService
  def list_items
    Item.all
  end

  def create_item(item_params)
    item = Item.new(item_params)
    if item.save
      { success: true, item: item }
    else
      { success: false, errors: item.errors }
    end
  end
end
