import { ComponentManager } from "./component_manager";
import { Owner } from "./owner";

type ParlorModel = {
    Kitchen: Model,
    Lot: BasePart
}

export class Parlor {
    public readonly Model: ParlorModel;
    private _componentManager: ComponentManager;
    private _owners: Map<number, Owner>

    constructor(model: Model) {
        this.Model = {
            Kitchen: model.FindFirstChild("Kitchen")! as Model,
            Lot: model.FindFirstChild("Lot")! as BasePart
        };

        this._componentManager = new ComponentManager(this);

        this._owners = new Map();
    }

    public IsOwner(player: Player): boolean {
        let res = false;

        this._owners.forEach(owner => {
            if (owner.UserId() === player.UserId) {
                res = true;
            }
        });

        return res;
    }

    public AddOwner(player: Player, ownership: number) {

    }
}