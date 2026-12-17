import { TimeManager } from "shared/time_manager";
import { Players, ReplicatedStorage } from "@rbxts/services";
import { Parlor } from "shared/parlor";

const EventsFolder: Folder = ReplicatedStorage.FindFirstChild("Events")! as Folder;
const ParlorSpawns: Folder = game.Workspace.FindFirstChild("ParlorSpawns") as Folder;
const ParlorBase: Model = ReplicatedStorage.FindFirstChild("ParlorBase") as Model;
const SpawnedParlors: Array<Parlor> = [];

const DayEvent = EventsFolder.FindFirstChild("DayEvent") as RemoteEvent;

const timeManager = new TimeManager();
timeManager.Start();

Players.PlayerAdded.Connect((player: Player) => {
    DayEvent.FireClient(player);

    ParlorSpawns.GetChildren().forEach(loc => {
        if (loc.GetChildren().size() === 0) {
            const baseClone = ParlorBase.Clone();
            const location = loc as Part;
            baseClone.PivotTo(location.CFrame);
            baseClone.Parent = loc;
            SpawnedParlors.push(new Parlor(baseClone));
            return;
        }
    });
});

Players.PlayerRemoving.Connect((player: Player) => {
    print(`Player left: ${player.UserId}`);

    SpawnedParlors.forEach((parlor: Parlor) => {
        if (parlor.IsOwner(player)) {
            SpawnedParlors.remove(SpawnedParlors.indexOf(parlor));
        }
    });
});