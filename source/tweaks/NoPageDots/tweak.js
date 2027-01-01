// NoPageDots
function apply(hide) {
  for (const dots of views("SBIconListPageControl")) {
    whenGone(dots, "setHidden:", 0);
    if (dots.isHidden() !== hide) dots.setHidden_(hide);
  }
}
let on = true, maintenance = null;
function startMaintenance() { if (!maintenance) maintenance = every(5, () => apply(on)); }
function stopMaintenance() { if (maintenance) { maintenance(); maintenance = null; } }
apply(on);
onSwitch(state => { on = state; if (state) startMaintenance(); else stopMaintenance(); apply(on); });
startMaintenance();
