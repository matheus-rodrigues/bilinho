require "test_helper"

class AlumnsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @alumn = alumns(:one)
  end

  test "should get index" do
    get alumns_url, as: :json
    assert_response :success
  end

  test "should create alumn" do
    assert_difference("Alumn.count") do
      post alumns_url, params: { alumn: { birthday: @alumn.birthday, cpf: @alumn.cpf, gender: @alumn.gender, name: @alumn.name, payment_method: @alumn.payment_method, phone_number: @alumn.phone_number } }, as: :json
    end

    assert_response :created
  end

  test "should show alumn" do
    get alumn_url(@alumn), as: :json
    assert_response :success
  end

  test "should update alumn" do
    patch alumn_url(@alumn), params: { alumn: { birthday: @alumn.birthday, cpf: @alumn.cpf, gender: @alumn.gender, name: @alumn.name, payment_method: @alumn.payment_method, phone_number: @alumn.phone_number } }, as: :json
    assert_response :success
  end

  test "should destroy alumn" do
    assert_difference("Alumn.count", -1) do
      delete alumn_url(@alumn), as: :json
    end

    assert_response :no_content
  end
end
