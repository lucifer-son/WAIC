package inet.examples.avionics_waic;

import inet.node.inet.StandardHost;
import inet.node.inet.WirelessHost;
import inet.node.ethernet.EthernetSwitch;
import inet.physicallayer.wireless.ieee80211.packetlevel.Ieee80211ScalarRadioMedium;
import inet.networklayer.configurator.ipv4.Ipv4NetworkConfigurator;

// ============================================================
// CENÁRIO 1 — BASELINE: 20 nós cabeados (AFDX legacy)
// ============================================================
network BaselineAFDXNetwork
{
    parameters:
        @display("bgb=900,500");
    submodules:
        configurator: Ipv4NetworkConfigurator { @display("p=50,40"); }
        afdxSwitch: EthernetSwitch            { @display("p=450,250"); }
        flightControl[10]: StandardHost       { @display("p=150,150,matrix,2"); }
        shmSensorWired[10]: StandardHost      { @display("p=650,150,matrix,2"); }
    connections:
        flightControl[0].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[1].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[2].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[3].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[4].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[5].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[6].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[7].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[8].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[9].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        shmSensorWired[0].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        shmSensorWired[1].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        shmSensorWired[2].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        shmSensorWired[3].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        shmSensorWired[4].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        shmSensorWired[5].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        shmSensorWired[6].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        shmSensorWired[7].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        shmSensorWired[8].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        shmSensorWired[9].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
}

// ============================================================
// CENÁRIOS 2 e 3 — HÍBRIDO: 10 AFDX + 10 WAIC
// ============================================================
network HybridAFDXWAICNetwork
{
    parameters:
        @display("bgb=900,500");
    submodules:
        configurator: Ipv4NetworkConfigurator    { @display("p=50,40"); }
        radioMedium: Ieee80211ScalarRadioMedium  { @display("p=50,120"); }
        afdxSwitch: EthernetSwitch               { @display("p=450,300"); }
        imaGateway: StandardHost                 { @display("p=450,180"); }
        flightControl[10]: StandardHost          { @display("p=150,300,matrix,2"); }
        shmSensor[10]: WirelessHost              { @display("p=700,180,matrix,2"); }
    connections:
        imaGateway.ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[0].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[1].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[2].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[3].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[4].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[5].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[6].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[7].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[8].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
        flightControl[9].ethg++ <--> { datarate=100Mbps; delay=2us; } <--> afdxSwitch.ethg++;
}
