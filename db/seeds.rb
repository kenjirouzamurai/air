User.find_or_create_by!(email: "kyamada@rivelty.jp") do |user|
  user.password = "hogehoge"
end
