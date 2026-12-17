import { CollectionService, ReplicatedStorage } from "@rbxts/services";
import { Parlor } from "./parlor";
import { IComponent } from "./icomponent";
import { ComponentRegistry } from "./component_registry";

const ComponentsFolder: Folder = ReplicatedStorage.FindFirstChild("TS")?.FindFirstChild("components") as Folder;

export class ComponentManager {
    private _parlor: Parlor;
    private _registry: ComponentRegistry;

    constructor(parlor: Parlor) {
        this._parlor = parlor;
        this._registry = new ComponentRegistry();
        this.RegisterComponents();

        this._parlor.Model.Kitchen.GetChildren().forEach((value: Instance, index: number) => {
            this.CreateAllComponents(value);
        });
    }

    private RegisterComponents(): void {
        this._parlor.Model.Kitchen.GetChildren().forEach((instance: Instance, index: number) => {
            CollectionService.GetTags(instance).forEach((tag: string, index: number) => {
                
            });
        });
    }

    public CreateComponent(compScript: ModuleScript, instance: Instance) {
        const module = require(compScript);
        (module as IComponent).Init();
    }

    public CreateAllComponents(instance: Instance) {
        
    }
}