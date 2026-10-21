import Component from "@glimmer/component";
import { prioritizeNameInUx } from "discourse/lib/settings";
import { userPath } from "discourse/lib/url";

export function normalize(name) {
  return name.replace(/[-_ .]/g, "").toLowerCase();
}

// Merged from the former searched-user-info.js + searched-user-info.hbs +
// user-detail.hbs. Converted to a colocated .gjs (strict mode) because the
// standalone .hbs extension is deprecated (discourse.hbs-extension).
//
// UI-kit imports (DButton, the avatar/user-avatar-flair helpers, plugin
// outlets) are intentionally avoided: their public module paths were moved
// to "discourse/ui-kit/*" on recent Discourse, so importing them would break
// on whichever version does not have that path. Everything here depends only
// on long-stable lib specifiers and Ember built-ins.
export default class SearchedUserInfo extends Component {
  get userPath() {
    return userPath(this.args.user?.username);
  }

  get name() {
    const name = this.args.user?.name;
    const username = this.args.user?.username;
    if (name && username && normalize(username) !== normalize(name)) {
      return name;
    }
    return null;
  }

  get nameFirst() {
    return prioritizeNameInUx(this.args.user?.name);
  }

  get avatarUrl() {
    const template = this.args.user?.avatar_template;
    return template ? template.replace("{size}", "90") : null;
  }

  <template>
    <div class="user-info small" data-username={{@user.username}}>
      <div class="user-image">
        <div class="user-image-inner">
          <a href={{this.userPath}} data-user-card={{@user.username}}>
            {{#if this.avatarUrl}}
              <img
                class="avatar"
                src={{this.avatarUrl}}
                alt={{@user.username}}
                width="45"
                height="45"
                loading="lazy"
              />
            {{/if}}
          </a>
        </div>
      </div>

      <div class="user-detail">
        <div class="name-line">
          <span class={{if this.nameFirst "name bold" "username bold"}}>
            <a href={{this.userPath}} data-user-card={{@user.username}}>
              {{if this.nameFirst this.name @user.username}}
            </a>
          </span>
          <span class={{if this.nameFirst "username margin" "name margin"}}>
            <a href={{this.userPath}} data-user-card={{@user.username}}>
              {{if this.nameFirst @user.username this.name}}
            </a>
          </span>
        </div>
        <div class="title">{{@user.title}}</div>

        {{#if @display_flag.state}}
          <div class="search-detail">{{@user.State}}</div>
        {{/if}}
        {{#if @display_flag.grade_year}}
          <div class="search-detail">学年/社会人経験年数:{{@user.GradeYear}}</div>
        {{/if}}
        {{#if @display_flag.graduation_year}}
          <div class="search-detail">卒業年度:{{@user.GraduationYear}}</div>
        {{/if}}
        {{#if @display_flag.undergraduate}}
          <div class="search-detail">{{@user.Undergraduate}}</div>
        {{/if}}
        {{#if @display_flag.university}}
          <div class="search-detail">{{@user.University}}</div>
        {{/if}}
        {{#if @display_flag.repeat_year}}
          <div class="search-detail">{{@user.RepeatYear}}</div>
        {{/if}}
        {{#if @display_flag.industry}}
          <div class="search-detail">{{@user.Industry}}</div>
        {{/if}}
        {{#if @display_flag.occupation}}
          <div class="search-detail">{{@user.Occupation}}</div>
        {{/if}}
        {{#if @display_flag.gender}}
          <div class="search-detail">{{@user.Gender}}</div>
        {{/if}}
      </div>
    </div>
  </template>
}
