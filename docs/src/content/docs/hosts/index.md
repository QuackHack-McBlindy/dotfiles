---
title: View all machines
description: All machines managed by the dotfiles flake.
---

Browse the host-specific configurations:

- [Desktop](./desktop/) binary cache server, wg client, microphone client
- [Fatlap](./fatlap/) wg client, microphone client
- [Homie](./homie/) wg server, dns server, microphone server, smart home server
- [Laptop](./laptop/) wg client, microphone client
- [Nasty](./nasty/) microphone client 
- [Pinephone](./pinephone/) wg client, microphone client


```mermaid
flowchart TB
    FLAKE["❄️🦯🦆 DOTFILES<br/>NixOS flake<br/>Shared configurations and modules"]

    subgraph CLIENTS["CLIENT DEVICES"]
        Desktop["🖥️ Desktop<br/>Binary cache server<br/>WireGuard client<br/>Tor egress<br/>Microphone client"]
        Fatlap["💻 Fatlap<br/>WireGuard client<br/>Tor egress<br/>Microphone client"]
        Laptop["💻 Laptop<br/>WireGuard client<br/>Microphone client"]
        Nasty["🎙️ Nasty<br/>Dedicated VPN client<br/>VPN egress<br/>Microphone client"]
        Pinephone["📱 Pinephone<br/>WireGuard client<br/>Microphone client"]
    end

    subgraph HOMIE["🏠 HOMIE — HOME SERVER"]
        WG["🔐 WireGuard server"]
        MIC["🎙️ Microphone server"]
        DNS["🌐 DNS server"]
        SMART["🏡 Smart home server"]
    end

    subgraph EXTERNAL["EXTERNAL NETWORKS"]
        TOR["🧅 Tor network<br/>Tor exit"]
        VPN["🔒 VPN provider<br/>VPN exit"]
        INTERNET["🌍 Internet"]
    end

    FLAKE -.->|"Configures"| CLIENTS
    FLAKE -.->|"Configures"| HOMIE

    Desktop -->|"WireGuard"| WG
    Fatlap -->|"WireGuard"| WG
    Laptop -->|"WireGuard"| WG
    Pinephone -->|"WireGuard"| WG

    Desktop -->|"Audio"| MIC
    Fatlap -->|"Audio"| MIC
    Laptop -->|"Audio"| MIC
    Nasty -->|"Audio"| MIC
    Pinephone -->|"Audio"| MIC

    Desktop -->|"Tor"| TOR
    Fatlap -->|"Tor"| TOR
    TOR --> INTERNET

    Nasty -->|"Dedicated VPN"| VPN
    VPN --> INTERNET

    classDef flake fill:#fff0c2,stroke:#c58b20,color:#684500,stroke-width:3px
    classDef server fill:#dceafe,stroke:#3976bd,color:#15365c,stroke-width:2px
    classDef client fill:#e7f5eb,stroke:#439765,color:#194b2e
    classDef privacy fill:#eee3fa,stroke:#8955b5,color:#48236b,stroke-width:2px
    classDef external fill:#eeeeee,stroke:#777,color:#333

    class FLAKE flake
    class WG,MIC,DNS,SMART server
    class Desktop,Fatlap,Laptop,Nasty,Pinephone client
    class TOR,VPN privacy
    class INTERNET external
```

