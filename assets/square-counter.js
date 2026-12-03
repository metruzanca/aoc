/* Interactive map that counts axis-aligned squares as you toggle trees.
   Markup contract:
     <div class="sqc" data-square-counter data-size="5"
          data-trees="0,0 0,2 0,4"></div>
   The widget renders a size x size grid. Each cell toggles between tree
   and ground. The count uses the same top-edge rule as the lesson: pair
   trees in a row, look one square-height below, check the two corners.
*/

(function () {
  function key(x, y) {
    return x + "," + y;
  }

  function parseTrees(value) {
    return new Set(
      (value || "")
        .trim()
        .split(/\s+/)
        .filter(function (item) {
          return item.length > 0;
        })
    );
  }

  function countSquares(trees) {
    var rows = new Map();

    trees.forEach(function (item) {
      var parts = item.split(",");
      var x = Number(parts[0]);
      var y = Number(parts[1]);
      if (!rows.has(y)) rows.set(y, []);
      rows.get(y).push(x);
    });

    var count = 0;

    rows.forEach(function (xs, y) {
      xs.sort(function (a, b) {
        return a - b;
      });

      for (var i = 0; i < xs.length; i += 1) {
        for (var j = i + 1; j < xs.length; j += 1) {
          var d = xs[j] - xs[i];
          if (d <= 0) continue;
          if (
            trees.has(key(xs[i], y + d)) &&
            trees.has(key(xs[j], y + d))
          ) {
            count += 1;
          }
        }
      }
    });

    return count;
  }

  function mount(root) {
    var size = parseInt(root.dataset.size || "5", 10);
    var initial = parseTrees(root.dataset.trees);
    var trees = new Set(initial);

    root.style.setProperty("--sqc-size", String(size));

    var board = document.createElement("div");
    board.className = "sqc-board";
    board.setAttribute("role", "grid");
    board.setAttribute("aria-label", size + " by " + size + " tree map");

    var status = document.createElement("p");
    status.className = "sqc-status";
    status.setAttribute("aria-live", "polite");

    var controls = document.createElement("div");
    controls.className = "sqc-controls";

    var reset = document.createElement("button");
    reset.type = "button";
    reset.textContent = "Reset";

    var clear = document.createElement("button");
    clear.type = "button";
    clear.textContent = "Clear";

    controls.appendChild(reset);
    controls.appendChild(clear);

    var cells = [];

    for (var y = 0; y < size; y += 1) {
      for (var x = 0; x < size; x += 1) {
        (function (cellX, cellY) {
          var cell = document.createElement("button");
          cell.type = "button";
          cell.className = "sqc-cell";
          cell.dataset.x = String(cellX);
          cell.dataset.y = String(cellY);
          cell.setAttribute("role", "gridcell");
          cell.setAttribute(
            "aria-label",
            "Column " + (cellX + 1) + ", row " + (cellY + 1)
          );
          cell.addEventListener("click", function () {
            var k = key(cellX, cellY);
            if (trees.has(k)) {
              trees.delete(k);
            } else {
              trees.add(k);
            }
            render();
          });
          cells.push(cell);
          board.appendChild(cell);
        })(x, y);
      }
    }

    function render() {
      cells.forEach(function (cell) {
        var x = Number(cell.dataset.x);
        var y = Number(cell.dataset.y);
        var on = trees.has(key(x, y));
        cell.classList.toggle("tree", on);
        cell.setAttribute("aria-pressed", on ? "true" : "false");
        cell.textContent = on ? "#" : ".";
      });

      var count = countSquares(trees);
      root.dataset.count = String(count);
      status.textContent =
        count === 0
          ? "No squares yet."
          : count + (count === 1 ? " square." : " squares.");
    }

    reset.addEventListener("click", function () {
      trees = new Set(initial);
      render();
    });

    clear.addEventListener("click", function () {
      trees = new Set();
      render();
    });

    root.appendChild(board);
    root.appendChild(controls);
    root.appendChild(status);
    render();
  }

  document.querySelectorAll("[data-square-counter]").forEach(mount);
})();
