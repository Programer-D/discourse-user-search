import Controller from "@ember/controller";
import { action } from "@ember/object";
import { tracked } from "@glimmer/tracking";
import { ajax } from "discourse/lib/ajax";

const DISPLAY_FIELDS = [
  "user_name",
  "state",
  "grade_year",
  "graduation_year",
  "undergraduate",
  "university",
  "repeat_year",
  "industry",
  "occupation",
  "gender",
];

// Null-safe substring match: user fields coming from DynamoDB may be missing,
// so coerce to string before calling indexOf (see "Handle missing graduation year").
function includesValue(fieldValue, query) {
  return String(fieldValue ?? "").indexOf(query) > -1;
}

function defaultDisplayFlag() {
  return DISPLAY_FIELDS.reduce((acc, key) => {
    acc[key] = true;
    return acc;
  }, {});
}

export default class DiscourseUserSearchController extends Controller {
  @tracked all_users = [];
  @tracked filtered_users = [];
  @tracked showFilter = true;
  @tracked display_flag = defaultDisplayFlag();
  @tracked error = null;

  constructor() {
    super(...arguments);

    ajax("/discourse_user_search_list", { type: "POST" })
      .then((data) => {
        this.all_users = data.data;
        this.filtered_users = [];
      })
      .catch(() => {
        this.error = "エラーが発生しました。";
      });
  }

  @action
  filter() {
    const form_data = new FormData(document.getElementById("search-form"));
    const user_name = form_data.get("user_name");
    const state = form_data.get("state");
    const grade_year = form_data.get("grade_year");
    const graduation_year = form_data.get("graduation_year");
    const undergraduate = form_data.get("undergraduate");
    const university = form_data.get("university");
    const repeat_year = form_data.get("repeat_year");
    const industry = form_data.get("industry");
    const occupation = form_data.get("occupation");
    const gender = form_data.get("gender");

    const noCriteria =
      user_name === "" &&
      state === "" &&
      (grade_year === "" || parseInt(grade_year, 10) === -1) &&
      graduation_year === "" &&
      undergraduate === "" &&
      university === "" &&
      repeat_year === "" &&
      industry === "" &&
      occupation === "" &&
      gender === "";

    if (noCriteria) {
      this.filtered_users = [];
      return;
    }

    this.filtered_users = this.all_users.filter((user) => {
      let check_flag_list = [];
      if (user_name !== "") {
        check_flag_list.push(includesValue(user.username, user_name));
      }
      if (state !== "") {
        check_flag_list.push(user.State === state);
      }
      if (grade_year !== "" && parseInt(grade_year, 10) !== -1) {
        check_flag_list.push(
          parseInt(user.GradeYear, 10) === parseInt(grade_year, 10)
        );
      }
      if (graduation_year !== "") {
        check_flag_list.push(includesValue(user.GraduationYear, graduation_year));
      }
      if (undergraduate !== "") {
        check_flag_list.push(user.Undergraduate === undergraduate);
      }
      if (university !== "") {
        check_flag_list.push(includesValue(user.University, university));
      }
      if (repeat_year !== "") {
        check_flag_list.push(user.RepeatYear === repeat_year);
      }
      if (industry !== "") {
        check_flag_list.push(includesValue(user.Industry, industry));
      }
      if (occupation !== "") {
        check_flag_list.push(includesValue(user.Occupation, occupation));
      }
      if (gender !== "") {
        check_flag_list.push(user.Gender === gender);
      }

      return check_flag_list.length > 0 && check_flag_list.every((flag) => flag);
    });
  }

  @action
  toggleFilter() {
    this.showFilter = !this.showFilter;
  }

  @action
  toggleDisplay(event) {
    this.display_flag = {
      ...this.display_flag,
      [event.target.name]: event.target.checked,
    };
  }
}
