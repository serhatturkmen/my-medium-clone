require 'faker'

Faker::Config.locale = 'tr'

1000.times do
  user = User.create(
    email: Faker::Internet.email,
    password: Faker::Internet.password,
    username: Faker::Internet.user_name,
  )
  100.times do
    Post.create(
      title: Faker::Faker::Book.title,
      content: Faker::Hipster.sentences.sample,
      visible: Faker::Boolean.boolean(true_ratio: 0.2),
      user: user
    )
  end
end
