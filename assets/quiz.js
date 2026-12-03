/* Multiple-choice quiz component.
   Markup contract:
     <div class="quiz" data-quiz>
       <p class="quiz-question">...</p>
       <div class="quiz-options">
         <button class="quiz-option" data-correct="true" data-why="...">...</button>
         ...
       </div>
       <p class="quiz-feedback" aria-live="polite"></p>
     </div>
*/

(function () {
  function mount(quiz) {
    var options = Array.prototype.slice.call(
      quiz.querySelectorAll(".quiz-option")
    );
    var feedback = quiz.querySelector(".quiz-feedback");
    var solved = false;

    options.forEach(function (option) {
      option.addEventListener("click", function () {
        if (solved) return;

        var correct = option.dataset.correct === "true";
        options.forEach(function (other) {
          other.classList.remove("is-correct", "is-wrong");
        });

        if (correct) {
          solved = true;
          options.forEach(function (other) {
            if (other.dataset.correct === "true") {
              other.classList.add("is-correct");
            }
          });
          quiz.classList.add("is-solved");
          feedback.textContent = option.dataset.why || "Correct.";
          feedback.className = "quiz-feedback is-correct";
        } else {
          option.classList.add("is-wrong");
          feedback.textContent =
            option.dataset.why || "Not quite. Try another option.";
          feedback.className = "quiz-feedback is-wrong";
        }
      });
    });
  }

  document.querySelectorAll("[data-quiz]").forEach(mount);
})();
