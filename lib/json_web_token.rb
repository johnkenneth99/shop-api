class JsonWebToken
  # TODO: Implement secret later
  # SECRET_KEY
  def self.encode(payload)
    # exp = 24.hours.from_now
    JWT.encode(payload, "test")
  end

  def self.decode(token)
    # Returns a tuple where the first index is the hashed payload.
    body = JWT.decode(token, "test").first
    HashWithIndifferentAccess.new body
  rescue
    nil
  end
end
