class LowStockAlertJob < ApplicationJob
  queue_as :default

  def perform(warehouse_id = nil)
    warehouse = Warehouse.find_by(id: warehouse_id) if warehouse_id
    LowStockDetection.new(warehouse: warehouse).call
  end
end
