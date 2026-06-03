import DiscourseRoute from "discourse/routes/discourse";

// The route name `discourse_user_search` auto-renders the same-named template,
// so the old renderTemplate()/this.render() override is no longer needed.
export default class DiscourseUserSearchRoute extends DiscourseRoute {}
