class WarehouseSerializer
  def initialize(warehouse)
    @warehouse = warehouse
  end

  def as_json(*)
    {
      id: @warehouse.id,
      name: @warehouse.name,
      code: @warehouse.code,
      city: @warehouse.city,
      country: @warehouse.country
    }
  end
end
