alias psd='ps axo user,pid,nice,start,stat,vsz,%cpu,command'
alias ee='nano -xw'
alias ll='ls -Al'
complete -o default ee
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'
PS1='\u@\h\$ '
export LANG=en_US.UTF-8
export LC_COLLATE=C
