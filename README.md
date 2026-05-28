*This project has been created as part of the 42 curriculum by nadeluge, elaudrez and jazema.*

# IRC

## Description

FT_IRC is a C++ implementation of an IRC (Internet Relay Chat) server and client, designed to handle real-time communication over networks. IRC was created in 1988 ! It influenced the communication and internet industry. Indeed, it aims to replicate core IRC functionalities, including user management, channel operations, and command processing, adhering to standard IRC protocols (RFC 2810, RFC 2812). It provides a server that can manage multiple clients, support channels with modes, and execute various IRC commands. The client component allows users to connect and interact with the server.

This project serves as an educational exercise in network programming, TCP/IP protocol implementation. Except for jazema, it was our first c++ big project, so it made us understand better OOP programs and architecture.

## Features

- **Server Capabilities**: Supports multiple clients, channel creation and management, user modes, and operator privileges.
- **Client Support**: Basic client for connecting to the server and sending/receiving messages.
- **Commands**: NICK, USER, JOIN, PART, PRIVMSG, KICK, INVITE, TOPIC, MODE, WHOIS, QUIT.
- **Extensibility**: Modular design with command executors and helpers for easy addition of new features.

## Instructions

### Prerequisites
- c++ compiler
- make command for building.
- install IRSSI or NetCat
- basic understanding of IRC protocols.

### Compilation
Run the following command in the project root to compile the project:
```
make
```
This will generate the executable binary for ircserver.

### Execution
1. **Start the Server**:
   ```
   ./ircv_server <port> <password>
   ```
   Replace `<port>` with the desired port number and `<password>` with a server password.

2. **Connect with Client**:
   Use an external IRC client (irssi) to connect with authentication:
   ```
   ./irssi -c <server_ip> -p <port> -w <password> -n <nick>
   ```
   Or without authentication with netcat:
   ```
   nc -C <server_ip> <port>
   ```
   Then, authenticate and interact using IRC commands.

## Architecture

```
├── main.cpp              # Entry point — instanciates and starts the server
├── src/
│   ├── Irc.hpp           # Shared constants (colors, buffer sizes)
│   ├── server/
│   │   ├── Server        # Core loop (epoll), accept, read, dispatch
│   │   ├── ServerData    # Server name, config, channel registry
│   │   └── Channel       # Members list, modes, topic
│   ├── client/
│   │   ├── Client        # Per-client state: fd, input buffer, auth flags
│   │   └── UserModes     # Mode flags (i, t, k, l, o)
│   ├── commands/
│   │   ├── CommandManager   # Maps command strings to executors
│   │   ├── ICommandExecutor # Interface implemented by every command
│   │   └── Command*         # One class per IRC command
│   └── helpers/
│       ├── MsgBuilder    # Formats all IRC numeric replies
│       └── StringHelper  # Split, trim, parse utilities
```

## Resources

- **RFC 2810 - Internet Relay Chat: Architecture**: Defines the overall architecture of IRC. Available at [RFC 2810](https://tools.ietf.org/html/rfc2810).
- **RFC 2812 - Internet Relay Chat: Client Protocol**: Details the client-server protocol. Available at [RFC 2812](https://tools.ietf.org/html/rfc2812).
- **RFC 2813 - Internet Relay Chat: Server Protocol**: Covers server-to-server communication. Available at [RFC 2813](https://tools.ietf.org/html/rfc2813).


## AI USE

We used AI to get through the RFC reading more easily.
And yes, sometimes to get some help debugging.
It was also used to help us generating the README.MD.
