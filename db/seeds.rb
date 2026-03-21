# Create the admin user if none exists
unless User.exists?
  email = ENV.fetch("ADMIN_EMAIL", "admin@example.com")
  password = ENV.fetch("ADMIN_PASSWORD") do
    # Generate a random password if not provided
    SecureRandom.alphanumeric(16).tap do |pwd|
      puts "="*50
      puts "No ADMIN_PASSWORD set. Generated password:"
      puts pwd
      puts "="*50
    end
  end

  User.create!(
    email_address: email,
    password: password,
    password_confirmation: password
  )

  puts "Admin user created: #{email}"
end
