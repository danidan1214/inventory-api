class ActivityLogger
  def self.log(action:, user:, record: nil, metadata: {})
    ActivityLog.create!(
      action: action,
      user: user,
      trackable: record,
      metadata: metadata.to_json
    )
  end
end
