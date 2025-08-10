package;

import effects.PaletteSwapShader.PaletteSwapEffect;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.util.FlxColor;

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

		var mario = new PaletteSwapEffect();
		var luigi = new PaletteSwapEffect();

		// PALETTE_FILE is a png with the original palette at x=0, each swap palette at x=1+
		var palettes = PaletteSwapEffect.loadPalettesFromFile(Assets.getImagePath('palettes'));

		mario.palette = palettes[0];
		luigi.palette = palettes[0];

		mario.swapPalette = palettes[0];
		luigi.swapPalette = palettes[1];

		mario.isPaletteSwapActive = true;
		luigi.isPaletteSwapActive = true;

		block.shader = mario.shader;
		dude.shader = luigi.shader;

		super.create();
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		if (FlxG.keys.justReleased.R)
			FlxG.resetState();
	}
}
