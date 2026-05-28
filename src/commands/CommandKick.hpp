/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   CommandKick.hpp                                    :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: nadeluge <nadeluge@student.42.fr>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/04/04 16:41:22 by nadeluge          #+#    #+#             */
/*   Updated: 2026/04/05 17:36:43 by nadeluge         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#ifndef COMMAND_KICK_HPP
#define COMMAND_KICK_HPP

#include <string>

#include "ICommandExecutor.hpp"

#include "../server/Server.hpp"
#include "../client/Client.hpp"
#include "../helpers/MsgBuilder.hpp"
#include "../Irc.hpp"



class CommandKick : public ICommandExecutor
{
	public:
		void execute(Server &server, Client &client, std::vector<std::string> &args) const;
};

#endif
