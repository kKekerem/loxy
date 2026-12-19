Q=~/loxy_work/me/Launcher3/quickstep/src/com/android
nice -n 15 ionice -c3 bash /mnt/c/Users/Monster/AppData/Local/Temp/claude/5f79bb83ee8f4840/9f97f262-6b98-4454-bdcb-b88885e831d8/scratchpad/javacheck_launcher.sh \
  $Q/launcher3/loxy/LoxyLaunchHandoff.java $Q/quickstep/AbsSwipeUpHandler.java \
  $Q/quickstep/util/TaskViewSimulator.java $Q/launcher3/uioverrides/QuickstepLauncher.java \
  $Q/quickstep/util/RectFSpringAnim.java $Q/quickstep/SwipeUpAnimationLogic.java \
  $Q/launcher3/QuickstepTransitionManager.java $Q/launcher3/LauncherAnimationRunner.java 2>&1 | tail -12
