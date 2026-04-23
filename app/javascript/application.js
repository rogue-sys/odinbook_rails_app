// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

import "@hotwired/turbo-rails"

document.addEventListener("turbo:load", () => {

// TOGGLE COMMENTS SECTION
document.querySelectorAll(".toggle-comments").forEach(button => {
  button.addEventListener("click", () => {
    const postId = button.dataset.postId;
    const commentsSection = document.getElementById(`comments-${postId}`);

    if (commentsSection) {
      if (commentsSection.style.display === "none") {
        commentsSection.style.display = "block";
      } else {
        commentsSection.style.display = "none";
      }
    }
  });
});

  // KEBAB MENU TOGGLE
  document.querySelectorAll(".kebab-btn").forEach(button => {
  button.onclick = (e) => {
    e.stopPropagation();

    const postId = button.dataset.postId;
    const commentId = button.dataset.commentId;

    let menu = null;

    if (postId) {
      menu = document.getElementById(`dropdown-${postId}`);
    }

    if (commentId) {
      menu = document.getElementById(`comment-dropdown-${commentId}`);
    }

    const isActive = menu.classList.contains("active");

    // Close all menus first
    document.querySelectorAll(".dropdown-menu").forEach(m => m.classList.remove("active"));

    // Only open if it was NOT already active
    if (!isActive) {
      menu.classList.add("active");
    }
  };
});


  // CLOSE ON OUTSIDE CLICK
  document.addEventListener("click", () => {
    document.querySelectorAll(".dropdown-menu").forEach(m => m.classList.remove("active"));
  });

});


function toggleMenu() {
  const menu = document.getElementById("profileMenu");
  menu.style.display = (menu.style.display === "block") ? "none" : "block";
}

// Close menu when clicking outside
document.addEventListener("click", function(event) {
  const menu = document.getElementById("profileMenu");

  if (!menu) return;

  if (
    !event.target.closest("#profileMenu") &&
    !event.target.closest(".profile-trigger")
  ) {
    menu.style.display = "none";
  }
});

// Make function global (important for onclick)
window.toggleMenu = toggleMenu;

