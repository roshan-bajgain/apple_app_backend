# FRONTEND_URL is only needed online if the front end calls this API directly
# instead of through its own address.
Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins(*["http://localhost:5173", "http://localhost:3001", ENV["FRONTEND_URL"].presence].compact)
    resource "*", headers: :any, methods: [:get, :post, :put, :patch, :delete, :options, :head], credentials: true
  end
end
