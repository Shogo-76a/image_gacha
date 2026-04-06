require 'rails_helper'

RSpec.describe 'イメージガチャ画面', type: :system do
  describe 'イメージガチャ画面' do
    context '表示要素の確認' do
        it 'タイトル「イメージガチャ」が表示されること' do
            visit root_path
            expect(page).to have_content 'イメージガチャ'
        end

        it '「写真： Unsplash」のリンクが表示されること' do
            visit root_path
            expect(page).to have_content '写真： Unsplash'
        end

        it '「写真： Unsplash」のリンクが正しいURLを参照している' do
            visit root_path
             expect(page).to have_link('Unsplash', href: 'https://unsplash.com/ja')
        end

        it '「画像API： Lorem Picsum」のリンクが表示されること' do
            visit root_path
            expect(page).to have_content '画像API： Lorem Picsum'
        end

        it '「画像API： Lorem Picsum」のリンクが正しいURLを参照している' do
            visit root_path
             expect(page).to have_link('Lorem Picsum', href: 'https://picsum.photos/')
        end

        it '「ライセンス」のリンクが表示されること' do
            visit root_path
            expect(page).to have_content 'ライセンス'
        end

        it '「ライセンス」のリンクから指定のページへ遷移できること' do
            visit root_path
            click_link 'ライセンス'
            expect(page).to have_content 'THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR'
        end
    end

    context 'イメージガチャを実行' do
        it 'ガチャボタンを押す 画像 が切り替わること' do
            visit root_path
            click_button 'ガチャをまわす！' # ページ遷移時は src の URL に ?Random 以下のパスがつかない。判定のためにガチャを回して ?Random 以下のURLをつけている。
            pre_image_src = page.find(id: 'gacha-image')['src']
            click_button 'ガチャをまわす！'
            new_image_src = page.find(id: 'gacha-image')['src']
            expect(pre_image_src).not_to eq new_image_src
        end

        it 'ガチャボタンを押す カウントが増えること' do
            visit root_path
            3.times do
                click_button 'ガチャをまわす！'
            end
            expect(page).to have_content '3'
        end

        it 'リセットボタンを押す カウントが 0 になること' do
            visit root_path
            5.times do
                click_button 'ガチャをまわす！'
            end
            expect(page).to have_content '5'
            click_button '✖'
            expect(page).to have_content '0'
        end
    end
  end
end
