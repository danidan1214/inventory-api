class AlertSerializer
  def initialize(alert)
    @alert = alert
  end

  def as_json(*)
    {
      id: @alert.id,
      title: @alert.title,
      message: @alert.message,
      severity: @alert.severity,
      product_id: @alert.product_id,
      resolved_at: @alert.resolved_at&.iso8601
    }
  end
end
