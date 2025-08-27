import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["form"];

  connect() {
    this.form = this.formTarget;
  }

  submit() {
    this.form.submit();
  }
}
