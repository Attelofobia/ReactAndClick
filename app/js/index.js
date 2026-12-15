export function showDot(canvasId) {
  const canvas = document.getElementById(canvasId);
  const ctx = canvas.getContext('2d');

  const radius = 15;
  const glow = 25;
  const margin = radius + glow;

  const x = margin + Math.random() * (canvas.width - 2 * margin);
  const y = margin + Math.random() * (canvas.height - 2 * margin);
  const color = `hsl(${Math.random() * 360}, 100%, 60%)`;

  ctx.clearRect(0, 0, canvas.width, canvas.height);
  ctx.shadowColor = color;
  ctx.shadowBlur = glow;
  ctx.fillStyle = color;
  ctx.beginPath();
  ctx.arc(x, y, radius, 0, 2 * Math.PI);
  ctx.fill();

  // Setting onclick replaces the previous handler, so they don't pile up
  canvas.onclick = (event) => {
    // Convert to canvas coordinates, in case CSS has resized the canvas
    const clickX = event.offsetX * (canvas.width / canvas.clientWidth);
    const clickY = event.offsetY * (canvas.height / canvas.clientHeight);

    if (Math.hypot(clickX - x, clickY - y) <= radius) {
      showDot(canvasId);
    }
  };
}