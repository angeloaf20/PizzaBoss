import { TweenService } from "@rbxts/services";
import { ComponentRegistry } from "shared/component_registry";
import { IComponent } from "shared/icomponent";

type DoorModel = {
    model: BasePart,
    hinge: BasePart,
}

export class Door {
    private _model: DoorModel;
    private _proximityPrompt: ProximityPrompt;
    private _isTweening: boolean;
    private _isOpen: boolean;
    private _openTween: Tween;
    private _closeTween: Tween;

    constructor(model: Model) {
        this._model = {
            model: model.FindFirstChild("Door") as BasePart,
            hinge: model.FindFirstChild("HingePart") as BasePart
        };

        this._proximityPrompt = new Instance("ProximityPrompt");
        this._proximityPrompt.Parent = this._model.model;
        this._proximityPrompt.RequiresLineOfSight = false;
        this._proximityPrompt.MaxActivationDistance = 10

        this._isTweening = false;
        this._isOpen = false;

        this._openTween = TweenService.Create(
            this._model.hinge, 
            new TweenInfo(0.25), 
            {
                CFrame: this._model.hinge.CFrame.mul(CFrame.fromAxisAngle(Vector3.yAxis, math.rad(90)))
            }
        );

        this._closeTween = TweenService.Create(
            this._model.hinge, 
            new TweenInfo(0.25), 
            {
                CFrame: this._model.hinge.CFrame.mul(CFrame.fromAxisAngle(Vector3.yAxis, math.rad(-90)))
            }
        );

        this._openTween.Completed.Connect(_ => {
            this._isTweening = false;
        });

        this._closeTween.Completed.Connect(_ => {
            this._isTweening = false;
        });
    }

    public Init(): void {
        this._proximityPrompt.Triggered.Connect((playerWhoTriggered: Player) => {
            if (this._isTweening) {
                return;
            }
            
            this._isTweening = true;

            if (this._isOpen) {
                this._isOpen = false;
                this._openTween.Play();
            } else {
                this._isOpen = true;
                this._closeTween.Play();
            }
        });
    }
}