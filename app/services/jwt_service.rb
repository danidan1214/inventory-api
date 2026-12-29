class JwtService
  SECRET = Rails.application.secret_key_base

  def self.encode(user_id:, exp: 24.hours.from_now)
    JWT.encode({ user_id: user_id, exp: exp.to_i }, SECRET, "HS256")
  end

  def self.decode(token)
    body = JWT.decode(token, SECRET, true, { algorithm: "HS256" }).first
    HashWithIndifferentAccess.new(body)
  end
end
