import flixel.addons.display.FlxBackdrop;
import flixel.addons.text.FlxTypeText;
import funkin.menus.ModSwitchMenu;


var digo;
var chao;
var canwalk = false;
var buble;
var texto;
var outside = [];
var inside = [];
var sky;
var buble2;
var buble2t;

var merda = 0.03;
function create(){
    sky = new FunkinSprite().loadGraphic(Paths.image("city"));
    add(sky);
    sky.scrollFactor.set(0.1,0.1);
    sky.scale.set(2,2);
    sky.y -= 200;
    chao = new FlxBackdrop().loadGraphic(Paths.image("grass"));
    // makeGraphic(1,1,0xFF003300);
    chao.repeatAxes = 1;
    // chao.scale.set(100,200);
    chao.scale.set(1,0.5);
    
    chao.y = FlxG.height - chao.height + 140;
    add(chao);


    var diggohouse = new FunkinSprite().loadGraphic(Paths.image("diggohome"));
    add(diggohouse);
    diggohouse.x -= 800;
    diggohouse.y += 170;
    diggohouse.scale.set(1.2,1.2);
    diggohouse.color = 0xFF777777;

    var placa = new FunkinSprite().loadGraphic(Paths.image("placa"));
    add(placa);
    placa.scale.set(0.3,0.3);
    placa.y = 220;
    placa.x = 900;
    

    var ralucohouse = new FunkinSprite().loadGraphic(Paths.image("ralucohouse"));
    add(ralucohouse);
    ralucohouse.scale.set(4,4);
    ralucohouse.x = 1900;
    ralucohouse.y =70;

    ralucohouse.color = 0xFF777777;
    placa.color= 0xFF777777;




    outside.push(chao);
    outside.push(diggohouse);
    outside.push(placa);
    outside.push(ralucohouse);
    //// ralucohouse

                /// 0xFF414141
    
    var window = new FunkinSprite().loadGraphic(Paths.image("window"));
    add(window);
    window.scale.set(0.20,0.15);
    window.y = -200;
    
        var wal1 = new FunkinSprite().makeGraphic(1200,1000, 0xFF414141);
        add(wal1);
        wal1.x -= 620;

        var wal11 = new FunkinSprite().makeGraphic(1000,1000, 0xFF414141);
        add(wal11);
        wal11.x += 820;

        var wal2 = new FunkinSprite().makeGraphic(900,200, 0xFF414141);
        add(wal2);
        wal2.x += 400;
        wal2.y += 530;
        var wal22 = new FunkinSprite().makeGraphic(900,400, 0xFF414141);
        add(wal22);
        wal22.x += 400;
        wal22.y -= 40;

    var flor = new FlxBackdrop().loadGraphic(Paths.image("flor"));
    add(flor);
    flor.scale.set(1,0.3);
    flor.repeatAxes = 1; 
    flor.y = FlxG.height - 200;

    var ralu = new FunkinSprite().loadGraphic(Paths.image("ralu"));
    add(ralu);
    ralu.scale.set(0.2,0.2);
    ralu.updateHitbox();
    ralu.screenCenter();
    ralu.y += 150;
    ralu.x += 400;
    
    inside.push(window);
    inside.push(wal1);
    inside.push(wal11);
    inside.push(wal2);
    inside.push(wal22);
    inside.push(flor);
    inside.push(ralu);

    //// digo and raluca and etc

    digo = new FunkinSprite();
    digo.frames = Paths.getFrames("digo");
    add(digo);

    digo.scale.set(0.5,0.5);
    digo.updateHitbox();
    digo.y = 300;
    digo.x = 100;
    digo.animation.addByPrefix("idle","idle", 1);
    digo.animation.addByPrefix("walk","walk", 1);
    digo.color = 0xFF777777;
    buble = new FunkinSprite().loadGraphic(Paths.image("buble"));
    add(buble);
    buble.scale.set(0.25,0.20);
    buble.updateHitbox();
    buble.x = digo.x + 140;
    buble.y = digo.y;

    buble2 = new FunkinSprite().loadGraphic(Paths.image("buble"));
    add(buble2);
    buble2.scale.set(0.25,0.20);
    buble2.updateHitbox();
    buble2.y = digo.y;
    buble2.visible = false;
    buble2.x = ralu.x + 100; 

    FlxG.camera.follow(digo);
        FlxG.camera.targetOffset.set(100, -235);
    chao.scrollFactor.set(1,1);
    digo.scrollFactor.set(1,1);

    texto = new FlxTypeText(buble.x + 220, buble.y + 30, 210, "a raluca ficou muito maluca depois do incidente do youtube, nao vejo noticias a dias vou na casa dela ver como ela esta", 13);
    add(texto);
    texto.color = 0xFF000000;
    texto.start(merda, true, false, null, function(){
        new FlxTimer().start(1, function(){
            canwalk = true;
            texto.visible = false;
            buble.visible = false;
        });
    });


    buble2t = new FlxTypeText(buble2.x + 80, buble2.y + 50, 210, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA *passa pano de xereca na cara do digo*", 13);
    add(buble2t);
    buble2t.color = 0xFF000000;
    // buble2t.start(0.01, true, false, null, function(){
    //     new FlxTimer().start(1, function(){
    //     });
    // });
    buble2.visible = false;
    buble2t.visible = false;
    digo.y += 30;
    // digo.x = -300;
    digo.x = 0;
    for(i in inside){
        i.visible = false;
    }
}
/// 1815 2014
var ending = false;
var insideralu = false;
function update(elapsed){
    digo.playAnim("idle",true);
    if(canwalk){
        if(FlxG.keys.pressed.D){
        digo.x += 400 * elapsed;
        digo.flipX = false;
        digo.playAnim("walk");
        
    }
    if(FlxG.keys.pressed.A){
        digo.x -= 400 * elapsed;
        digo.flipX = true;
        digo.playAnim("walk");
    }
    }
    digo.animation.callback = function(name, frame, index) {
    switch (name) {
        case "idle":
            digo.offset.set(0, 100);
            digo.scale.set(0.5,0.5);
            case "walk":
            digo.scale.set(0.5,0.5);
            digo.offset.set(0, 200);

    }
}

    if(insideralu)digo.x = FlxMath.bound(digo.x, -100, 900);

    if(FlxG.keys.justPressed.R){
        FlxG.switchState(new ModState("GameState"));
    }
    buble.x = digo.x + 280;
    texto.x = buble.x + 70;

    if(FlxG.keys.justPressed.ENTER || FlxG.keys.justPressed.SPACE){
        if(digo.x >= 1815 && digo.x <= 2014){
            changeScenario();
            trace("entered");
        }
    }
    if(FlxG.keys.justPressed.O){
        changeScenario();
    }

    if(insideralu && digo.x >= 500 && ending == false){
        canwalk = false;
        ending = true;
        buble2t.start(merda, true, false, null, function(){
            new FlxTimer().start(1, function(){
                endshit();
            });
        });
    }

    if(FlxG.keys.justPressed.F4){

		openSubState(new ModSwitchMenu());

    }

}

function endshit(){
        digo.visible = false;
        buble2.visible = false;
        buble2t.visible = false;
        sky.visible = false;
    for(i in outside){
            i.visible = false;
        }
        for(i in inside){
            i.visible =false;
        }

    var theend = new FlxText(0,0,0, "THE END", 40);
    add(theend);
    theend.screenCenter();
    theend.scrollFactor.set(0,0);

    var theend2 = new FlxText(0,0,0, "f4 to change mods", 20);
    add(theend2);
    theend2.screenCenter();
    theend2.scrollFactor.set(0,0);
    theend2.y += 50;
    theend2.alpha = 0.2;

}
function changeScenario(){
        digo.color = 0xFFFFFFFF;
        insideralu = true;
        for(i in outside){
            i.visible = false;
        }
        for(i in inside){
            i.visible = true;
            digo.x = 0;
        }
        buble2.visible = true;
        buble2t.visible = true;
        
}