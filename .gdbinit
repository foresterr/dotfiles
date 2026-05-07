source ~/.gdbinit-dashboard
source /home/kuba/repos/PyCortexMDebug/scripts/gdb.py
define avrquit
  monitor debugwire disable
  set confirm off
  quit
end
define dashboard enable
  dashboard -enable on
end
define dashboard disable
  dashboard -enable off
  shell clear
end 
dashboard -enable off
set debuginfod enabled off
