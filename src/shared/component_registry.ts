import { IComponent } from "./icomponent"

export class ComponentRegistry {
    private _pairs: Map<string, Array<IComponent>>;

    constructor() {
        this._pairs = new Map();
    }

    public Register(name: string, component: IComponent): void {
        if (this._pairs.get(name)) {
            const comps = this._pairs.get(name);
            comps?.push(component);
        } else {
            const comps = [component];
            this._pairs.set(name, comps);
        }
    }
}