class JwtService
    SECRET_KEY = Rails.application.secret_key_base

    def self.encode(payload, exp = 24.hours.from_now)
        payload[:exp] = exp.to_i
        JWT.encode(payload, SECRET_KEY)
    end

    def decode(token)
        body = JWT.decode(token, SECRET_KEY[0])
        HashWithIndifferenceAccess.new body
    end
end