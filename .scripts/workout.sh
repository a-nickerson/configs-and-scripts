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

# TO DO -- select correct file extension based on provided language

if [ -d $exercise_directory ]; then
	# Start new tmux session
	tmux0 new -s exercism -d

	# Split window into panes
	tmux split-window -h -t exercism
	tmux split-window -v -t exercism

	# Change directory for each pane 
	tmux send-keys -t exercism:1.1 "cd $exercise_directory" C-m
	tmux send-keys -t exercism:1.2 "cd $exercise_directory" C-m
	tmux send-keys -t exercism:1.3 "cd $exercise_directory" C-m

	# Open README (I use bat but change commented lines for your
	# preferred terminal application)

	# tmux send-keys -t exercism:1.2 "cat README.md"
	tmux send-keys -t exercism:1.2 "bat README.md" C-m

	# Start vim on the relevant file passed as the second parameter,
	# switching to that pane

	tmux send-keys -t exercism:1.1 "vim $2.jl" C-m

	# Attach to tmux session
	tmux select-window -t exercism:1
	tmux attach -t exercism
else
	# Exercise not present, ask to download it
	read -n 1 -p "The exercise $2 does not exist, would you like to download it? [y/n]" answer
	if [ $answer == 'y' ]; then
		exercism download --track=$1 --exercise=$2
	else
		echo "Ok, goodbye"
	fi
fi
