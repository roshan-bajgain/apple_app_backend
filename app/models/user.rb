class User < ApplicationRecord
    has_secure_password
    has_many :orders
  
    validates_presence_of :email
    validates_uniqueness_of :email

    # Keeps the password hash out of every JSON response.
    def serializable_hash(options = nil)
        super.except("password_digest")
    end
end
