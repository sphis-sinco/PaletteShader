package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;

class PlayState extends FlxState
{
	public var block:FlxSprite;
	public var dude:FlxSprite;

	override public function create()
	{
		block = new FlxSprite();
		dude = new FlxSprite();

		block.loadGraphic(Assets.getImagePath('block'));
		dude.loadGraphic(Assets.getImagePath('dude'));

		block.scale.set(6, 6);
		dude.scale.set(6, 6);

		block.setPosition(FlxG.random.int(0, FlxG.width), FlxG.random.int(0, FlxG.height));
		dude.setPosition(FlxG.random.int(0, FlxG.width), FlxG.random.int(0, FlxG.height));

		add(block);
		add(dude);

		super.create();
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		if (FlxG.keys.justReleased.R)
			FlxG.resetState();
	}
}
