# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

u1 = User.find_or_create_by!(email: "alaa@test.com") do |user|
	user.name = "Alaa"
end

u2 = User.find_or_create_by!(email: "ali@test.com") do |user|
	user.name = "Ali"
end

p1 = Post.find_or_create_by!(title: "Post 1", user: u1) do |post|
	post.body = "Hello"
	post.creator = u2
end

p1.update!(creator: u2) if p1.creator_id.nil?

PostEditor.find_or_create_by!(post: p1, user: u1)
PostEditor.find_or_create_by!(post: p1, user: u2)