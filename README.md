# Space Nebula Skybox — Free Sample (Unity)

One seamless 360° deep-space nebula skybox, **Copper Rose** (8192 × 4096 equirectangular panorama), from the **Space Nebula Skybox Pack**. This is the free sample published on Fab.

![Copper Rose panorama](Assets/SpaceNebulaSkybox_Free/Textures/SpaceNebula_CopperRose_Panorama.png)

## What's included

| Path | Description |
| --- | --- |
| `SpaceNebulaSkybox_FreeSample_Unity_Signed.unitypackage` | Signed Unity package, the same file uploaded to Fab |
| `Assets/SpaceNebulaSkybox_Free/` | The same free sample as a Unity asset folder |
| `Assets/SpaceNebulaSkybox_Free/Textures/SpaceNebula_CopperRose_Panorama.png` | 8192 × 4096 RGB panorama |
| `Assets/SpaceNebulaSkybox_Free/Materials/Skybox_CopperRose.mat` | Ready-to-use skybox material |
| `Assets/SpaceNebulaSkybox_Free/Shaders/SpaceNebulaFreeSkybox.shader` | Panoramic skybox shader (`SpaceNebula Free/Skybox Panoramic`) |
| `Assets/SpaceNebulaSkybox_Free/Demo/FreeSkyboxDemo.unity` | Demo scene with the skybox already assigned |
| `Assets/SpaceNebulaSkybox_Free/Documentation/SpaceNebulaSkybox_FreeSample_Documentation.pdf` | Documentation v1.1.0 |
| `Assets/SpaceNebulaSkybox_Free/README.txt` | Short setup notes shipped with the sample |

## Features

- One seamless 360° deep-space nebula skybox (Copper Rose, 8192 × 4096).
- Custom panoramic (equirectangular) shader with two subshaders: **Universal Render Pipeline** and **Built-in Render Pipeline**. The mapping matches Unity's built-in Skybox/Panoramic shader.
- Material controls: **Tint Color**, **Exposure** (0–8), and **Rotation** (0–360) to turn the sky.
- Stereo / single-pass instanced rendering support.
- Demo scene `Demo/FreeSkyboxDemo.unity`.
- All content is original and procedurally generated.

## Requirements

- Unity 6 (6000.0) or newer.
- URP or the Built-in Render Pipeline. HDRP is supported through an HDRI Sky volume (see below).

## Install

**Option A — import the package**

1. Open your Unity project.
2. **Assets > Import Package > Custom Package…**
3. Choose `SpaceNebulaSkybox_FreeSample_Unity_Signed.unitypackage` and import it.

**Option B — copy the asset folder**

Copy the `Assets/SpaceNebulaSkybox_Free` folder (including the `.meta` files) into your project's `Assets` folder.

## Quick start

1. Open `Demo/FreeSkyboxDemo.unity`, or
2. Go to **Window > Rendering > Lighting > Environment > Skybox Material** and choose `Materials/Skybox_CopperRose`.
3. Change **Rotation** on the material to turn the sky.

The documentation PDF refers to the material as `Skybox_10_CopperRose`. In this sample the material file is `Skybox_CopperRose`.

## HDRP

Set the panorama texture's **Texture Shape** to **Cube** (Latitude-Longitude layout), then use it in a Volume with **HDRI Sky**.

## License

Free for use in personal and commercial projects under the store's standard licence. Contact: shanshuyao@gmail.com

## Full packs

- **Space Nebula Skybox Pack**: 10 skyboxes, lighting presets, demo scene, and Unreal Engine and Blender versions.
- **Space Nebula 3D**: skyboxes plus a 3D parallax starfield.
- **Space Nebula Volumetric**: fly-through 3D nebulas and a black hole.

More 3D assets by Shanshu Yao:

- Fab: https://www.fab.com/sellers/shanshuyao
- CGTrader: https://www.cgtrader.com/designers/shanshuyao
- itch.io: https://shanshuyao.itch.io/
















































