# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: nadeluge <nadeluge@student.42.fr>          +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/10/20 11:11:45 by elaudrez          #+#    #+#              #
#    Updated: 2026/04/05 17:35:29 by nadeluge         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME = ircserv

OBJ_DIR = obj
INCL_DIR = src

CXX = c++
CXXFLAGS = -Wall -Wextra -Werror -std=c++98

INC = -I$(INCL_DIR)

SRCS =	main.cpp \
		src/server/Channel.cpp \
		src/server/Server.cpp \
		src/server/ServerData.cpp \
		src/client/Client.cpp \
		src/client/UserModes.cpp \
		src/commands/CommandManager.cpp \
		src/commands/CommandPrivMsg.cpp \
		src/commands/CommandUser.cpp \
		src/commands/CommandMode.cpp \
		src/commands/CommandCap.cpp \
		src/commands/CommandJoin.cpp \
		src/commands/CommandPart.cpp \
		src/commands/CommandPass.cpp \
		src/commands/CommandNick.cpp \
		src/commands/CommandWhois.cpp \
		src/commands/CommandQuit.cpp \
		src/commands/CommandMotd.cpp \
		src/commands/CommandTopic.cpp \
		src/commands/CommandInvite.cpp \
		src/commands/CommandKick.cpp \
		src/commands/Command.cpp \
		src/helpers/StringHelper.cpp \
		src/helpers/MsgBuilder.cpp \

OBJ = $(patsubst %.cpp, $(OBJ_DIR)/%.o, $(SRCS))

all: $(NAME)

$(NAME): $(OBJ)
	$(CXX) $(CXXFLAGS) $(OBJ) -o $(NAME)
	@echo "✅ Compilation réussie de $(NAME)"

$(OBJ_DIR)/%.o: %.cpp | $(OBJ_DIR)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $(INC) -c $< -o $@ -g

$(OBJ_DIR):
	mkdir -p $(OBJ_DIR)

clean:
	rm -rf $(OBJ_DIR)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re
