var curSelected = 0;
var ops:Array = [];
var shouldstartnow = false;
var cu;
function create(){
    var logo = new FunkinSprite().loadGraphic(Paths.image("logo"));
    add(logo);
    logo.x = (FlxG.width / 2) - (logo.width / 2) - 20;
    logo.y -= 60;
    cu = new FlxText(0,0,0, "Riddle Level", 30);
    add(cu);

    cu.screenCenter();
    cu.y -= 60;
    cu.x -= 70;
    var asd = 1;
    for(i in ["EASY", "NORMAL", "HARD", "EXPERT", "I LIKE SPENDING 89126741 HOURS"]){
        var thing = new FlxText(cu.x + 20, cu.y + (30*asd) + 20,0, i, 20);
        add(thing);
        ops.push(thing);
        asd++;
    }
}
function changethething(){
    cu.text = "Action Level";
}
function update(){
    if(FlxG.keys.justPressed.ENTER){
        if(shouldstartnow){
            FlxG.switchState(new ModState("GameState"));
            return;
        }
        changethething();
        shouldstartnow = true;

    }
    if(FlxG.keys.justPressed.S){ curSelected++;} 
    if(FlxG.keys.justPressed.W){ curSelected-=1;} 

    curSelected = FlxMath.bound(curSelected, 0, 4);
    for(i in 0...ops.length){
        if(i == curSelected) ops[i].color = 0xFFFFFFFF; else ops[i].color = 0xFF777777;
    }

}