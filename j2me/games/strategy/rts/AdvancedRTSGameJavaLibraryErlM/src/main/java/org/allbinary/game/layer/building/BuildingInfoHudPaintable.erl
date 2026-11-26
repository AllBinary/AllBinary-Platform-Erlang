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
    erlang:put({?MODULE, instance}, 'BuildingInfoHudPaintable':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'HEALTH'}, "Health:"),
    allbinary_java:init_field(This, productivityHud, undefined),
    allbinary_java:init_field(This, efficiencyHud, undefined),
    allbinary_java:init_field(This, healthHud, undefined),
    allbinary_java:init_field(This, maxHealthHud, undefined),
    erlang:put({This, rtsLayer}, erlang:get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'))),
    erlang:put({This, currentHealth}, 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('BuildingInfoHudPaintable', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'SelectionHudPaintable':'$init'(This),
    init_fields(This),
        NumberStringHudFactory = 'NumberStringHudFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N66426', productivityHud}, erlang:get({NumberStringHudFactory, 'NULL_NUMBER_STRING_HUD'})),
        erlang:put({local, ?MODULE, 'N66426', efficiencyHud}, erlang:get({NumberStringHudFactory, 'NULL_NUMBER_STRING_HUD'})),
        erlang:put({local, ?MODULE, 'N66426', healthHud}, erlang:get({NumberStringHudFactory, 'NULL_NUMBER_STRING_HUD'})),
        erlang:put({local, ?MODULE, 'N66426', maxHealthHud}, erlang:get({NumberStringHudFactory, 'NULL_NUMBER_STRING_HUD'})),
        try
            BasicHudFactory = 'BasicHudFactory':getInstance(),
            BasicColor = (erlang:get({This, '$class'})):getBasicColorP(This),
            TextX = erlang:get({This, textX}),
            Y = erlang:get({This, y}),
            erlang:put({local, ?MODULE, 'N66426', productivityHud}, 'BuildingNumberHud':new("Productivity:", 999, BasicHudFactory, BasicColor, TextX, Y, 1, 0, true)),
            erlang:put({local, ?MODULE, 'N66426', efficiencyHud}, 'BuildingNumberHud':new("Efficiency:", 999, BasicHudFactory, BasicColor, TextX, Y, 2, 0, false)),
            erlang:put({local, ?MODULE, 'N66426', healthHud}, 'BuildingNumberHud':new(erlang:get({This, 'HEALTH'}), 99999, BasicHudFactory, BasicColor, TextX, Y, 3, 0, true)),
            erlang:put({local, ?MODULE, 'N66426', maxHealthHud}, 'BuildingNumberHud':new("/ ", 99999, BasicHudFactory, BasicColor, TextX, Y, 3, (string:length(erlang:get({This, 'HEALTH'})) + 1), false))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N67273) -> (erlang:get({Target_N67273, '$class'})):put(Target_N67273, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:put({This, productivityHud}, erlang:get({local, ?MODULE, 'N66426', productivityHud})),
        erlang:put({This, efficiencyHud}, erlang:get({local, ?MODULE, 'N66426', efficiencyHud})),
        erlang:put({This, healthHud}, erlang:get({local, ?MODULE, 'N66426', healthHud})),
        erlang:put({This, maxHealthHud}, erlang:get({local, ?MODULE, 'N66426', maxHealthHud})).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        TotalLength = (string:length(erlang:get({This, 'HEALTH'})) + (fun(Target_N68542) -> (erlang:get({Target_N68542, '$class'})):getTotalDigits(Target_N68542, erlang:get({This, currentHealth})) end)('MathUtil':getInstance())),
        (fun(Target_N68596) -> (erlang:get({Target_N68596, '$class'})):setX(Target_N68596, (erlang:get({This, textX}) + 'MyFontProcessor':defaultStringWidth(Font, TotalLength))) end)(erlang:get({This, maxHealthHud})),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

setBasicColorP(This, BasicColor) ->
        'SelectionHudPaintable':setBasicColorP(This, BasicColor),
        (fun(Target_N68798) -> (erlang:get({Target_N68798, '$class'})):setBasicColorP(Target_N68798, BasicColor) end)(erlang:get({This, productivityHud})),
        (fun(Target_N68832) -> (erlang:get({Target_N68832, '$class'})):setBasicColorP(Target_N68832, BasicColor) end)(erlang:get({This, efficiencyHud})),
        (fun(Target_N68866) -> (erlang:get({Target_N68866, '$class'})):setBasicColorP(Target_N68866, BasicColor) end)(erlang:get({This, healthHud})),
        (fun(Target_N68900) -> (erlang:get({Target_N68900, '$class'})):setBasicColorP(Target_N68900, BasicColor) end)(erlang:get({This, maxHealthHud})).

paint(This, Graphics) ->
        'SelectionHudPaintable':paint(This, Graphics),
        (fun(Target_N69016) -> (erlang:get({Target_N69016, '$class'})):process(Target_N69016, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N69050) -> (erlang:get({Target_N69050, '$class'})):paint(Target_N69050, Graphics) end)(erlang:get({This, productivityHud})),
        (fun(Target_N69084) -> (erlang:get({Target_N69084, '$class'})):paint(Target_N69084, Graphics) end)(erlang:get({This, efficiencyHud})),
        (fun(Target_N69118) -> (erlang:get({Target_N69118, '$class'})):paint(Target_N69118, Graphics) end)(erlang:get({This, healthHud})),
        (fun(Target_N69152) -> (erlang:get({Target_N69152, '$class'})):paint(Target_N69152, Graphics) end)(erlang:get({This, maxHealthHud})),
        (fun(Target_N69186) -> (erlang:get({Target_N69186, '$class'})):paintXY(Target_N69186, Graphics, erlang:get({This, imageX}), erlang:get({This, y})) end)((erlang:get({This, '$class'})):getAnimationInterface(This)).

updateSelectionInfo(This) ->
        BuildingLayer = erlang:get({This, rtsLayer}),
        (erlang:get({This, '$class'})):setName(This, (erlang:get({BuildingLayer, '$class'})):getName(BuildingLayer)),
        (erlang:get({This, '$class'})):setAnimationInterface(This, (erlang:get({BuildingLayer, '$class'})):getVerticleBuildAnimationInterface(BuildingLayer)),
        (fun(Target_N69423) -> (erlang:get({Target_N69423, '$class'})):set(Target_N69423, (erlang:get({BuildingLayer, '$class'})):getProductivity(BuildingLayer)) end)(erlang:get({This, productivityHud})),
        (fun(Target_N69465) -> (erlang:get({Target_N69465, '$class'})):set(Target_N69465, allbinary_java:divide((erlang:get({BuildingLayer, '$class'})):getEfficiency(BuildingLayer), 100)) end)(erlang:get({This, efficiencyHud})),
        erlang:put({This, currentHealth}, (fun(Target_N69531) -> (erlang:get({Target_N69531, '$class'})):getHealth(Target_N69531) end)((erlang:get({BuildingLayer, '$class'})):getHealthInterface(BuildingLayer))),
        (fun(Target_N69560) -> (erlang:get({Target_N69560, '$class'})):set(Target_N69560, erlang:get({This, currentHealth})) end)(erlang:get({This, healthHud})),
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
        (fun(Target_N69628) -> (erlang:get({Target_N69628, '$class'})):set(Target_N69628, (fun(Target_N69648) -> (erlang:get({Target_N69648, '$class'})):getMaxHealth(Target_N69648) end)((erlang:get({BuildingLayer, '$class'})):getHealthInterface(BuildingLayer))) end)(erlang:get({This, maxHealthHud})).

setRtsLayer(This, RtsLayer) ->
        erlang:put({This, rtsLayer}, RtsLayer).
% Java nested class BuildingNumberHud: move it to its own module 'BuildingNumberHud'

