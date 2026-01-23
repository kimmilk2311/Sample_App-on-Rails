User.find_or_create_by!(email: 'admin@gmail.com') do |user|
  user.name = 'Admin User'
  user.password = 'admin123'
  user.password_confirmation = 'admin123'
  user.admin = true
end

puts "Admin user created: admin@gmail.com"
