#!/bin/bash

# This script is to make completing problems from exercism.org
# a little easier in the terminal by using tmux and vim.
#
# I make this script executable and alias it to 'workout'. Then
# when I want to start working on a problem I use
#
# 'workout <language> <exercise name>'
# 
# to automatically open a tmux session with panes and vim running.

# Relevant variables and parameters
exercism_directory="$HOME/exercism"
exercise_directory="$exercism_directory/$1/$2"

# TO DO -- select correct file extension base on provided language

# Start new tmux session
tmux new -s exercism -d

# Split window into panes
tmux split-window -h -t exercism
tmux split-window -v -t exercism

# Change directory for each pane 
tmux send-keys -t exercism:0.0 "cd $exercise_directory" C-m
tmux send-keys -t exercism:0.1 "cd $exercise_directory" C-m
tmux send-keys -t exercism:0.2 "cd $exercise_directory" C-m

# Open README (I use bat but change commented lines for your
# preferred terminal application)

# tmux send-keys -t exercism:0.1 "cat README.md"
tmux send-keys -t exercism:0.1 "bat README.md" C-m

# Start vim on the relevant file passed as the second parameter,
# switching to that pane

tmux send-keys -t exercism:0.0 "vim $2.jl" C-m

# Attach to tmux session
tmux select-window -t exercism:0
tmux attach -t exercism
