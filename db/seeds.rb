require 'faker'

puts "Cleaning database..."

Like.destroy_all
Comment.destroy_all
Follow.destroy_all
Post.destroy_all
User.destroy_all

puts "Creating users..."

users = []

20.times do
  user = User.create!(
    first_name: Faker::Name.first_name,
    last_name: Faker::Name.last_name,
    email: Faker::Internet.unique.email,
    password: "password",
    password_confirmation: "password",
    date_of_birth: Faker::Date.birthday(min_age: 18, max_age: 60),
    gender: ["Male", "Female", "Other"].sample
  )
  users << user
end

puts "Creating posts..."

posts = []

users.each do |user|
  rand(2..5).times do
    post = user.posts.create!(
      content: Faker::Lorem.sentence(word_count: 10)
    )
    posts << post
  end
end

puts "Creating follows..."

users.each do |user|
  other_users = users - [user]

  other_users.sample(5).each do |followed|
    follow = user.sent_follows.create!(
      followed: followed,
      status: :accepted
    )

    # Optional: create mutual follow (to simulate friends)
    if rand < 0.5
      followed.sent_follows.create!(
        followed: user,
        status: :accepted
      )
    end
  end
end

puts "Creating likes..."

posts.each do |post|
  users.sample(rand(3..8)).each do |user|
    Like.create!(
      user: user,
      post: post
    ) rescue nil
  end
end

puts "Creating comments..."

posts.each do |post|
  rand(2..5).times do
    Comment.create!(
      user: users.sample,
      post: post,
      content: Faker::Lorem.sentence(word_count: 8)
    )
  end
end

puts "Seeding complete!"