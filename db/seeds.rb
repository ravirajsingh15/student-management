require "securerandom"

10.times do
  Student.create!(
    name: Faker::Name.name,
    email: Faker::Internet.unique.email,
    phone: "9#{rand(100000000..999999999)}",
    course: ["B.Tech", "BCA", "MCA", "MBA", "BBA", "B.Sc"].sample
  )
end

puts "10 random students created successfully!"