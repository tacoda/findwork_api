require "test_helper"

class UsersResourceTest < Minitest::Test
  def test_list
    # stub = Faraday::Adapter::Test::Stubs.new do |stub|
      # stub.get("https://findwork.dev/api/users/") do |env|
        # [200, {}, ""] # Look ma! It's a rack app!
        # [200, {"Content-Type" => "application/json"}, File.read("test/fixtures/users/list.json")]
        # test_response(fixture: "users/list")
      # end
    # end

    stub = stub_request(path: "users/", response: stub_response(fixture: "users/list"))
    client = FindworkApi::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    users = client.users.list

    assert_equal FindworkApi::Collection, users.class
    assert_equal FindworkApi::User, users.data.first.class
    assert_equal 1, users.data.count
    # assert_equal 1, users.total
  end

  # Refactoring:
  # inline stub > method > generalized method > test_helper

  def test_create
    body = { name: "Test User", email: "test@example.com", password: "secret" }
    stub = stub_request(path: "users/", method: :post, body: body, response: stub_response(fixture: "users/create", status: 201))
    client = FindworkApi::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    user = client.users.create(**body)

    assert_equal FindworkApi::User, user.class
    assert_equal "test@example.com", user.email
  end

  def test_retrieve
    user_id = 1
    stub = stub_request(path: "users/#{user_id}", response: stub_response(fixture: "users/retrieve"))
    client = FindworkApi::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    user = client.users.retrieve(user_id: user_id)

    assert_equal FindworkApi::User, user.class
    assert_equal "test@example.com", user.email
  end

  def test_update
    user_id = 1
    body = { name: "Changed" }
    stub = stub_request(path: "users/#{user_id}", method: :patch, body: body, response: stub_response(fixture: "users/update", status: 204))
    client = FindworkApi::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    assert client.users.update(user_id: user_id, **body)
  end

  def test_delete
    user_id = 1
    stub = stub_request(path: "users/#{user_id}", method: :delete, response: stub_response(fixture: "users/update", status: 204))
    client = FindworkApi::Client.new(api_key: "fake", adapter: :test, stubs: stub)
    assert client.users.delete(user_id: user_id)
  end
end
