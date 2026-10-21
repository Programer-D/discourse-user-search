import { on } from "@ember/modifier";
import RouteTemplate from "ember-route-template";
import SearchedUserInfo from "../components/searched-user-info";

// Route template converted from discourse_user_search.hbs to .gjs (strict mode)
// because the standalone .hbs extension is deprecated (discourse.hbs-extension).
// Route templates use ember-route-template's RouteTemplate() wrapper; the route's
// controller is exposed as @controller. Plain <button>s replace <DButton> so this
// stays free of version-specific ui-kit imports.
export default RouteTemplate(
  <template>
    <h1>
      ユーザ検索
    </h1>
    <div style="padding-bottom: 300px">
      <button
        type="button"
        class="btn btn-default"
        {{on "click" @controller.toggleFilter}}
      >検索欄表示/非表示</button>
      {{#if @controller.showFilter}}
        <form id="search-form" class="form-vertical">
          <div class="control-group">
            <label class="control-label">アカウント名</label>
            <input type="text" name="user_name" {{on "change" @controller.filter}} />
          </div>
          <div class="control-group">
            <label class="control-label">
              学生/社会人
            </label>
            <select
              name="state"
              class="search-select"
              {{on "change" @controller.filter}}
            >
              <option value="">指定なし</option>
              <option value="学士">学士</option>
              <option value="修士">修士</option>
              <option value="博士">博士</option>
              <option value="社会人">社会人</option>
            </select>
          </div>
          <div class="control-group">
            <label class="control-label">学年・社会人経験年数</label>
            <input
              type="number"
              name="grade_year"
              min="-1"
              {{on "change" @controller.filter}}
            />
            <div class="instructions">未入力または-1で指定なし</div>
          </div>
          <div class="control-group">
            <label class="control-label">卒業年度</label>
            <input
              type="text"
              name="graduation_year"
              {{on "change" @controller.filter}}
            />
          </div>
          <div class="control-group">
            <label class="control-label">文・理・文理</label>
            <select
              name="undergraduate"
              class="search-select"
              {{on "change" @controller.filter}}
            >
              <option value="">指定なし</option>
              <option value="文系">文系</option>
              <option value="理系">理系</option>
              <option value="文理系">文理系</option>
            </select>
          </div>
          <div class="control-group">
            <label class="control-label">学校名・卒業学校名</label>
            <input
              type="text"
              name="university"
              {{on "change" @controller.filter}}
            />
          </div>
          <div class="control-group">
            <label class="control-label">留浪人合計年数</label>
            <select
              name="repeat_year"
              class="search-select"
              {{on "change" @controller.filter}}
            >
              <option value="">指定なし</option>
              <option value="現役">現役</option>
              <option value="現役+1年">現役+1年</option>
              <option value="現役+2年">現役+2年</option>
              <option value="現役+3年以上">現役+3年以上</option>
              <option value="非公開">非公開</option>
            </select>
            <div class="instructions">未入力または-1で指定なし</div>
          </div>
          <div class="control-group">
            <label class="control-label">業界</label>
            <input type="text" name="industry" {{on "change" @controller.filter}} />
          </div>
          <div class="control-group">
            <label class="control-label">職種</label>
            <input
              type="text"
              name="occupation"
              {{on "change" @controller.filter}}
            />
          </div>
          <div class="control-group">
            <label class="control-label">性別</label>
            <select
              name="gender"
              class="search-select"
              {{on "change" @controller.filter}}
            >
              <option value="">指定なし</option>
              <option value="男性">男性</option>
              <option value="女性">女性</option>
              <option value="非公開">非公開</option>
            </select>
          </div>
        </form>
        <div class="buttons">
          <button
            type="button"
            class="btn btn-primary"
            {{on "click" @controller.filter}}
          >検索</button>
        </div>
      {{/if}}
      <h2 style="margin-top: 30px">表示設定</h2>
      <div id="display-setting-wrapper">
        <label>学生/社会人<input
            type="checkbox"
            name="state"
            checked
            {{on "change" @controller.toggleDisplay}}
          /></label>
        <label>学年/社会人年数<input
            type="checkbox"
            name="grade_year"
            checked
            {{on "change" @controller.toggleDisplay}}
          /></label>
        <label>卒業年度<input
            type="checkbox"
            name="graduation_year"
            checked
            {{on "change" @controller.toggleDisplay}}
          /></label>
        <label>文/理/文理<input
            type="checkbox"
            name="undergraduate"
            checked
            {{on "change" @controller.toggleDisplay}}
          /></label>
        <label>在・卒業学校名<input
            type="checkbox"
            name="university"
            checked
            {{on "change" @controller.toggleDisplay}}
          /></label>
        <label>留浪合計回数<input
            type="checkbox"
            name="repeat_year"
            checked
            {{on "change" @controller.toggleDisplay}}
          /></label>
        <label>内定/就業業界<input
            type="checkbox"
            name="industry"
            checked
            {{on "change" @controller.toggleDisplay}}
          /></label>
        <label>内定/就業職種<input
            type="checkbox"
            name="occupation"
            checked
            {{on "change" @controller.toggleDisplay}}
          /></label>
        <label>性別<input
            type="checkbox"
            name="gender"
            checked
            {{on "change" @controller.toggleDisplay}}
          /></label>
      </div>
      <h1 style="margin-top:30px">検索結果</h1>
      <div id="search-result" class="search-result">
        {{#each @controller.filtered_users as |user|}}
          <SearchedUserInfo
            @display_flag={{@controller.display_flag}}
            @user={{user}}
          />
        {{else}}
          <h2>検索条件を設定していないか、条件に該当するユーザを見つけることが出来ませんでした。</h2>
        {{/each}}
      </div>
    </div>
  </template>
);
