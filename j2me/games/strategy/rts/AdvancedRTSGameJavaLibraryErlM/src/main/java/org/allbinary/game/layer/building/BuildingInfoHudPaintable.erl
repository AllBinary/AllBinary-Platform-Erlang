% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot 
%   
% Generated Code Do Not Modify
% package org.allbinary.game.layer.building
% import javax.microedition.lcdui.Font
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.ag.layer.hud.basic.NumberStringHud
% import org.allbinary.game.ag.layer.hud.basic.NumberStringHudFactory
% import org.allbinary.game.layer.SelectionHudPaintable
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.game.graphics.hud.BasicHudFactory
% import org.allbinary.game.layer.NullPathFindingLayer
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.logic.math.MathUtil

-module('BuildingInfoHudPaintable').
-allbinary_package('org.allbinary.game.layer.building').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SelectionHudPaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SelectionHudPaintable', Function, Arguments).

static_init() ->
    put({?MODULE, instance}, 'BuildingInfoHudPaintable':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, 'HEALTH'}, "Health:"),
    allbinary_java:init_field(This, productivityHud, undefined),
    allbinary_java:init_field(This, efficiencyHud, undefined),
    allbinary_java:init_field(This, healthHud, undefined),
    allbinary_java:init_field(This, maxHealthHud, undefined),
    put({This, rtsLayer}, get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'))),
    put({This, currentHealth}, 0),
    ok.


getInstance() ->
        get(allbinary_java:static_key('BuildingInfoHudPaintable', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'SelectionHudPaintable':'$init'(This),
    init_fields(This),
        NumberStringHudFactory = 'NumberStringHudFactory':getInstance(),
        put({local, productivityHud}, get({NumberStringHudFactory, 'NULL_NUMBER_STRING_HUD'})),
        put({local, efficiencyHud}, get({NumberStringHudFactory, 'NULL_NUMBER_STRING_HUD'})),
        put({local, healthHud}, get({NumberStringHudFactory, 'NULL_NUMBER_STRING_HUD'})),
        put({local, maxHealthHud}, get({NumberStringHudFactory, 'NULL_NUMBER_STRING_HUD'})),
        try
            BasicHudFactory = 'BasicHudFactory':getInstance(),
            BasicColor = (get({This, '$class'})):getBasicColorP(This),
            TextX = get({This, textX}),
            Y = get({This, y}),
            put({local, productivityHud}, 'BuildingNumberHud':new("Productivity:", 999, BasicHudFactory, BasicColor, TextX, Y, 1, 0, true)),
            put({local, efficiencyHud}, 'BuildingNumberHud':new("Efficiency:", 999, BasicHudFactory, BasicColor, TextX, Y, 2, 0, false)),
            put({local, healthHud}, 'BuildingNumberHud':new(get({This, 'HEALTH'}), 99999, BasicHudFactory, BasicColor, TextX, Y, 3, 0, true)),
            put({local, maxHealthHud}, 'BuildingNumberHud':new("/ ", 99999, BasicHudFactory, BasicColor, TextX, Y, 3, (string:length(get({This, 'HEALTH'})) + 1), false))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, get({CommonStrings, 'CONSTRUCTOR'}), E)
        end,
        put({This, productivityHud}, get({local, productivityHud})),
        put({This, efficiencyHud}, get({local, efficiencyHud})),
        put({This, healthHud}, get({local, healthHud})),
        put({This, maxHealthHud}, get({local, maxHealthHud})).

updateMeasurement(This, Graphics) ->
        Font = (get({Graphics, '$class'})):getFont(Graphics),
        TotalLength = (string:length(get({This, 'HEALTH'})) + (fun(Target_N68542) -> (get({Target_N68542, '$class'})):getTotalDigits(Target_N68542, get({This, currentHealth})) end)('MathUtil':getInstance())),
        (get({get({This, maxHealthHud}), '$class'})):setX(get({This, maxHealthHud}), (get({This, textX}) + 'MyFontProcessor':defaultStringWidth(Font, TotalLength))),
        put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

setBasicColorP(This, BasicColor) ->
        'SelectionHudPaintable':setBasicColorP(This, BasicColor),
        (get({get({This, productivityHud}), '$class'})):setBasicColorP(get({This, productivityHud}), BasicColor),
        (get({get({This, efficiencyHud}), '$class'})):setBasicColorP(get({This, efficiencyHud}), BasicColor),
        (get({get({This, healthHud}), '$class'})):setBasicColorP(get({This, healthHud}), BasicColor),
        (get({get({This, maxHealthHud}), '$class'})):setBasicColorP(get({This, maxHealthHud}), BasicColor).

paint(This, Graphics) ->
        'SelectionHudPaintable':paint(This, Graphics),
        (get({get({This, myFontProcessor}), '$class'})):process(get({This, myFontProcessor}), Graphics),
        (get({get({This, productivityHud}), '$class'})):paint(get({This, productivityHud}), Graphics),
        (get({get({This, efficiencyHud}), '$class'})):paint(get({This, efficiencyHud}), Graphics),
        (get({get({This, healthHud}), '$class'})):paint(get({This, healthHud}), Graphics),
        (get({get({This, maxHealthHud}), '$class'})):paint(get({This, maxHealthHud}), Graphics),
        (fun(Target_N69186) -> (get({Target_N69186, '$class'})):paintXY(Target_N69186, Graphics, get({This, imageX}), get({This, y})) end)((get({This, '$class'})):getAnimationInterface(This)).

updateSelectionInfo(This) ->
        BuildingLayer = get({This, rtsLayer}),
        (get({This, '$class'})):setName(This, (get({BuildingLayer, '$class'})):getName(BuildingLayer)),
        (get({This, '$class'})):setAnimationInterface(This, (get({BuildingLayer, '$class'})):getVerticleBuildAnimationInterface(BuildingLayer)),
        (get({get({This, productivityHud}), '$class'})):set(get({This, productivityHud}), (get({BuildingLayer, '$class'})):getProductivity(BuildingLayer)),
        (get({get({This, efficiencyHud}), '$class'})):set(get({This, efficiencyHud}), ((get({BuildingLayer, '$class'})):getEfficiency(BuildingLayer) / 100)),
        put({This, currentHealth}, (fun(Target_N69531) -> (get({Target_N69531, '$class'})):getHealth(Target_N69531) end)((get({BuildingLayer, '$class'})):getHealthInterface(BuildingLayer))),
        (get({get({This, healthHud}), '$class'})):set(get({This, healthHud}), get({This, currentHealth})),
        put({This, myFontProcessor}, get({This, updateMyFontProcessor})),
        (get({get({This, maxHealthHud}), '$class'})):set(get({This, maxHealthHud}), (fun(Target_N69648) -> (get({Target_N69648, '$class'})):getMaxHealth(Target_N69648) end)((get({BuildingLayer, '$class'})):getHealthInterface(BuildingLayer))).

setRtsLayer(This, RtsLayer) ->
        put({This, rtsLayer}, RtsLayer).
% Java nested class BuildingNumberHud: move it to its own module 'BuildingNumberHud'

