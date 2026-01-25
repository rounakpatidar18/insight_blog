document.addEventListener("turbo:load", () => {
  const btn = document.getElementById("generate-description-btn");
  if (!btn) return;

  btn.addEventListener("click", async () => {
    const title = document.querySelector("#post_title").value;
    if (!title) {
      alert("Please enter a title first");
      return;
    }

    const response = await fetch("/posts/generate_description", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": document.querySelector("meta[name=csrf-token]").content
      },
      body: JSON.stringify({ title })
    });

    const data = await response.json();

    document.getElementById("ai-description-box").style.display = "block";
    document.getElementById("ai-description-output").value = data.description;
  });
});
