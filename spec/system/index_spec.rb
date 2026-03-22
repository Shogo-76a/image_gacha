require 'rails_helper'

RSpec.describe 'イメージガチャ画面', type: :system do

  describe 'イメージガチャ画面' do
    
    context 'イメージガチャを実行' do
        it 'ガチャボタンを押す 画像 が切り替わること' do
            visit root_path
            click_button 'ガチャを回す！' #ページ遷移時は src の URL に ?Random 以下のパスがつかない。判定のためにガチャを回して ?Random 以下のURLをつけている。
            pre_image_src = page.find(id:'gacha-image')['src']
            click_button 'ガチャを回す！'
            new_image_src = page.find(id:'gacha-image')['src']
            expect(pre_image_src).not_to eq new_image_src
            
        end
        it 'ガチャボタンを押す カウントが増えること' do
            visit root_path
            11.times do 
                click_button 'ガチャを回す！'
            end
            expect(page).to have_content '11'
        end
        it 'リセットボタンを押す カウントが 0 になること' do
            visit root_path
            5.times do 
                click_button 'ガチャを回す！'
            end
            expect(page).to have_content '5'
            click_button '✖'
            expect(page).to have_content '0'
        end
    end
  end

end