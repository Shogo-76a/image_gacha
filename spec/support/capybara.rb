# Capybaraで使用するブラウザドライバを登録する設定。そして、
# Railsが動いているwebコンテナから、別でchromeコンテナで動作しているブラウザを操作してテストを実行する仕組みです。

# このドライバは後で driven_by :remote_chrome として呼び出されます
# :remote_chrome という名前でカスタムドライバを登録しています
# |app| はRailsアプリケーション本体を指します
Capybara.register_driver :remote_chrome do |app|
  # Chromeブラウザの動作設定を格納するオブジェクト「options」を作成します。ここ「options」に様々なオプションを追加していきます
  options = Selenium::WebDriver::Chrome::Options.new
  options.add_argument('no-sandbox') # no-sandbox: セキュリティ機能のサンドボックスを無効化します。Docker環境では権限の問題でサンドボックスが動作しないため、無効化が必要です。
  options.add_argument('headless') # headless: ブラウザを画面に表示せずにバックグラウンドで実行します。これにより、GUIなしでテストが高速に実行できます。
  options.add_argument('disable-gpu') # disable-gpu: GPU（グラフィック処理）を無効化します。ヘッドレスモードでは不要なため、安定性向上のために無効化します。
  options.add_argument('window-size=1680,1050') # ブラウザのウィンドウサイズを指定します。レスポンシブデザインのテストや、画面サイズに依存する要素のテストで重要です。


  # app: Railsアプリケーションを渡します
  # browser: :remote: リモート（別のコンテナ）のブラウザを使用することを指定
  # url: ENV['SELENIUM_DRIVER_URL']: Seleniumが動作しているChromeコンテナのURLを環境変数から取得（http://chrome:4444/wd/hub）
  # capabilities: options: 先ほど設定したオプションを適用
  Capybara::Selenium::Driver.new(app, browser: :remote, url: ENV['SELENIUM_DRIVER_URL'], capabilities: options)
end
