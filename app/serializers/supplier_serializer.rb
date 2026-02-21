class SupplierSerializer
  def initialize(supplier)
    @supplier = supplier
  end

  def as_json(*)
    {
      id: @supplier.id,
      name: @supplier.name,
      contact_email: @supplier.contact_email,
      phone: @supplier.phone,
      country: @supplier.country
    }
  end
end
