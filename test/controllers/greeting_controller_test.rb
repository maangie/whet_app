require "test_helper"

# GreetingController のテスト。
class GreetingControllerTest < ActionDispatch::IntegrationTest
  # ルートであいさつのページが表示されることを確かめる。
  #
  # 戻り値:: なし
  test "ルートであいさつのページを表示する" do
    get root_url

    assert_response :success
    assert_select "h1", "Greeting#pique"
  end

  # /greeting/pique でも同じページが表示されることを確かめる。
  #
  # 戻り値:: なし
  test "/greeting/pique であいさつのページを表示する" do
    get greeting_pique_url

    assert_response :success
    assert_select "h1", "Greeting#pique"
  end
end
