using Sandbox;
using System;
public sealed class AddGlow : Component
{
	[Property, Range( 1, 1000 )]
	private int Count;
	[Property]
	public List<GameObject> objectsToGlow = new();

	[Property]
	private readonly GameObject center = null;

	[Property]
	private GameObject parent;

	[Property]
	private CameraComponent camera;
	  
	protected override void OnStart()
	{
		GlowOutline glowOutline = camera.GetComponent<GlowOutline>();

		for ( int i = 0; i < Count; i++ )
		{
			int random = Random.Shared.Next( 0, objectsToGlow.Count );

			GameObject gameObject = objectsToGlow[random].Clone();
			gameObject.Parent = parent;
			gameObject.WorldPosition = center.WorldPosition + Random.Shared.VectorInSphere( 500);
			gameObject.WorldRotation = Rotation.Random;

			glowOutline.Add( gameObject, new Color( Random.Shared.Float( 1.0f ), Random.Shared.Float(1.0f), Random.Shared.Float(1.0f) ) );
		}
	}
}
