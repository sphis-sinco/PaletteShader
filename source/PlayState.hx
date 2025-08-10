package;

import effects.PaletteSwapShader.PaletteSwapEffect;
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

		var effect = new PaletteSwapEffect();
		// PALETTE_FILE is a png with the original palette at x=0, each swap palette at x=1+
		var palettes = PaletteSwapEffect.loadPalettesFromFile(Assets.getAssetPath('images/palettes'));
		var paletteIndex = 1;
		effect.palette = palettes[0];
		effect.swapPalette = palettes[paletteIndex];
		effect.isPaletteSwapActive = true;

		block.shader = effect.shader;

		paletteIndex++;
		effect.swapPalette = palettes[paletteIndex];
		dude.shader = effect.shader;

		super.create();
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		if (FlxG.keys.justReleased.R)
			FlxG.resetState();
	}
}
