import { exec } from "ax://axeron.js/";

const moduleInfo = JSON.parse(ksu.moduleInfo());
const cwd = moduleInfo.moduleDir;
const $ = (id) => document.getElementById(id);

function getPackage() {
  const value = $("package").value.trim();
  if (!/^[A-Za-z0-9_]+(?:\\.[A-Za-z0-9_]+)+$/.test(value)) {
    $("game-output").textContent = "Package tidak valid. Gunakan nama package Android.";
    return null;
  }
  return value;
}

async function run(command, target) {
  target.textContent = "Menjalankan...";
  try {
    const result = await exec(command, { cwd });
    const output = (result.stdout || "") + (result.stderr ? "\\n" + result.stderr : "");
    target.textContent = output || (result.errno === 0 ? "Selesai." : "Perintah gagal tanpa keluaran.");
    return result;
  } catch (error) {
    target.textContent = String(error);
    return null;
  }
}

$("inspect").addEventListener("click", () => {
  const pkg = getPackage();
  if (pkg) run("sh ./game-mode.sh inspect " + pkg, $("game-output"));
});
$("apply").addEventListener("click", () => {
  const pkg = getPackage();
  if (pkg) run("sh ./game-mode.sh performance " + pkg, $("game-output"));
});
$("restore").addEventListener("click", () => {
  const pkg = getPackage();
  if (pkg) run("sh ./game-mode.sh restore " + pkg, $("game-output"));
});
$("diagnose").addEventListener("click", () => run("sh ./diagnostics.sh", $("diagnostics")));

$("bridge").textContent = typeof Axeron !== "undefined" ? "Axeron API siap" : "Axeron API tidak terdeteksi";
