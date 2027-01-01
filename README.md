My attempt to re-create the glow outline effect you see in the Left 4 Dead games.

If you don't have it you can download the library in the S&Box Editor by clicking on the "Library Manager" tab and clicking "sbox.game" and typing glow outline and look for one by bopcomapny or just the files from here and drag it into your scene.

This repository contains the library code and a scene if you want to see how it's used etc.

In order to use it drag the script onto the camera. You should see something similar to the image below.

<img width="375" height="337" alt="image" src="https://github.com/user-attachments/assets/487e9531-0eb6-4a8a-b0c8-94277410cffd" />

To add an object click the second tab "Objects to Glow" and it should look like this:

<img width="375" height="136" alt="image" src="https://github.com/user-attachments/assets/24554e84-22ed-4cf1-a067-7bdf62e3176a" />

To add an object click the "+" symbol then either drag the object you want to glow on the bar, or hover over the bar and click the eyedrop image which will allow you to select a GameObject that is in your scene.

<img width="451" height="191" alt="image" src="https://github.com/user-attachments/assets/6cdc2573-8572-4ee7-90bc-b07cbef65718" />

Once the object is dragged onto the bar you can either leave the color how it is and it will choose the default color in the other tab, or you can select a color. If done correctly it should look something like this (There is no default anti aliasing in the engine so it might be blocky):

This is an example of rendering the outline only on objects behind another object.
<img width="1905" height="926" alt="image" src="https://github.com/user-attachments/assets/97941396-5ae7-4b08-ac4b-3e302902b6d7" />

This is an example of rendering the outline only on objects that are visible.
<img width="1901" height="915" alt="image" src="https://github.com/user-attachments/assets/a5b08cac-838b-4d87-935a-d79f2077cfa4" />

The rest of the images below render always.

<img width="631" height="344" alt="image" src="https://github.com/user-attachments/assets/18261743-3910-48ee-a828-f849add33a5e" />
<img width="631" height="344" alt="image" src="https://github.com/user-attachments/assets/9f43a04e-509e-4441-9fa2-62d69986e006" />


Includes just regular outlines without the glow on it:

<img width="631" height="344" alt="image" src="https://github.com/user-attachments/assets/50a65ae7-e3d5-4169-9ae2-1005bbc71455" />



Documentation:

`void Add(GameObject item)`

Adds a GameObject with the default glow outline.

`void Add(GameObject item, Color color)`

Adds a GameObject with a specific glow outline and renderer.

`bool TryAdd(GameObject item)`

Adds the object only if it doesn't already exist. Uses default outline color.

`bool TryAdd(GameObject item, Color color)`

Adds the object only if it doesn't already exist. Uses provided color.

`void SetGlowColor(GameObject item, Color color)`

Changes the outline color of a specific object.

`public void SetVisibility( GameObject item, Visibility visibility )`

Changes the visibility of the outline on a specific object.

`GlowSettings GetGlowObject(GameObject item)`

Gets the GlowSettings for the given object. Returns default if not found.

`bool Contains(GameObject item)`

Checks whether a GameObject is in the list.

`void Remove(GameObject item)`

Removes the GameObject if it exists.

`void RemoveAt(int index)`

Removes the object at a specific index.

`void Clear()`

Clears the entire list of glowing objects.

`List<GlowSettings> GlowingObjects()`

Returns the full list of current glowing objects.
