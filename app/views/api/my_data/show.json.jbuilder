json.my_data do
  json.extract! current_user, :id, :email, :created_at
end
