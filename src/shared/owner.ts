import { Parlor } from "./parlor";

export class Owner {
    private _player: Player;
    private _ownership: number;
    private _parlor: Parlor | undefined;

    constructor(player: Player) {
        this._player = player;
        this._ownership = 0;
        this._parlor = undefined;
    }

    public SetOwnership(amount: number): void {
        assert(amount < 0 || amount > 1, "Ownership amount must not be less than 0 or greater than 1");
        this._ownership = amount;
    }

    public UserId(): number {
        return this._player.UserId;
    }
}