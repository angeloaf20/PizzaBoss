import { ReplicatedStorage } from "@rbxts/services";

export class TimeManager {
    private _accum: number;
    private _heartbeatCnx: RBXScriptConnection | undefined;
    private static START_TIME = 8; 
    private static END_TIME = 24;
    private static MINUTES_PER_DAY = 10;

    constructor() {
        this._accum = TimeManager.START_TIME / 24;
        this._heartbeatCnx = undefined;
    }

    public Start(): void {
        this._heartbeatCnx = game.RunService?.Stepped.Connect((_: number, deltaTime: number) => {
            this._accum += deltaTime / (TimeManager.MINUTES_PER_DAY * 60);

            const timeValue: StringValue = ReplicatedStorage.FindFirstChild("Time")! as StringValue;
            timeValue.Value = this.GetTime();
            timeValue.SetAttribute("Hour", (24 * this._accum));
            timeValue.SetAttribute("Minute", ((24 * 60 * this._accum) % 60));

            if (this.IsDayOver()) {
                this._heartbeatCnx?.Disconnect();
            }
        })!;
    }

    public IsDayOver(): boolean {
        return this._accum >= (TimeManager.END_TIME / 24);
    }    

    public GetTime(): string {
        return string.format("%02d:%02d", (24 * this._accum) % 24, (24 * 60 * this._accum) % 60);
    }
}