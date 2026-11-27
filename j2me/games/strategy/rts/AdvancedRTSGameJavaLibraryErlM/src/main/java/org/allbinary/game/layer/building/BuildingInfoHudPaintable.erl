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
% import javax.microedition.lcdui.MidpFont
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
% import org.allbinary.game.layer.building.BuildingInfoHudPaintable.BuildingNumberHud
% import org.allbinary.game.layer.building.BuildingLayer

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
        erlang:put({local, ?MODULE, 'N66474', productivityHud}, erlang:get({NumberStringHudFactory, 'NULL_NUMBER_STRING_HUD'})),
        erlang:put({local, ?MODULE, 'N66474', efficiencyHud}, erlang:get({NumberStringHudFactory, 'NULL_NUMBER_STRING_HUD'})),
        erlang:put({local, ?MODULE, 'N66474', healthHud}, erlang:get({NumberStringHudFactory, 'NULL_NUMBER_STRING_HUD'})),
        erlang:put({local, ?MODULE, 'N66474', maxHealthHud}, erlang:get({NumberStringHudFactory, 'NULL_NUMBER_STRING_HUD'})),
        try
            BasicHudFactory = 'BasicHudFactory':getInstance(),
            BasicColor = (erlang:get({This, '$class'})):getBasicColorP(This),
            TextX = erlang:get({This, textX}),
            Y = erlang:get({This, y}),
            erlang:put({local, ?MODULE, 'N66474', productivityHud}, 'BuildingNumberHud':new("Productivity:", 999, BasicHudFactory, BasicColor, TextX, Y, 1, 0, true)),
            erlang:put({local, ?MODULE, 'N66474', efficiencyHud}, 'BuildingNumberHud':new("Efficiency:", 999, BasicHudFactory, BasicColor, TextX, Y, 2, 0, false)),
            erlang:put({local, ?MODULE, 'N66474', healthHud}, 'BuildingNumberHud':new(erlang:get({This, 'HEALTH'}), 99999, BasicHudFactory, BasicColor, TextX, Y, 3, 0, true)),
            erlang:put({local, ?MODULE, 'N66474', maxHealthHud}, 'BuildingNumberHud':new("/ ", 99999, BasicHudFactory, BasicColor, TextX, Y, 3, (string:length(erlang:get({This, 'HEALTH'})) + 1), false))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N67321) -> (erlang:get({Target_N67321, '$class'})):put(Target_N67321, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:put({This, productivityHud}, erlang:get({local, ?MODULE, 'N66474', productivityHud})),
        erlang:put({This, efficiencyHud}, erlang:get({local, ?MODULE, 'N66474', efficiencyHud})),
        erlang:put({This, healthHud}, erlang:get({local, ?MODULE, 'N66474', healthHud})),
        erlang:put({This, maxHealthHud}, erlang:get({local, ?MODULE, 'N66474', maxHealthHud})).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        TotalLength = (string:length(erlang:get({This, 'HEALTH'})) + (fun(Target_N67635) -> (erlang:get({Target_N67635, '$class'})):getTotalDigits(Target_N67635, erlang:get({This, currentHealth})) end)('MathUtil':getInstance())),
        (fun(Target_N67689) -> (erlang:get({Target_N67689, '$class'})):setX(Target_N67689, (erlang:get({This, textX}) + 'MyFontProcessor':defaultStringWidth(Font, TotalLength))) end)(erlang:get({This, maxHealthHud})),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

setBasicColorP(This, BasicColor) ->
        'SelectionHudPaintable':setBasicColorP(This, BasicColor),
        (fun(Target_N67891) -> (erlang:get({Target_N67891, '$class'})):setBasicColorP(Target_N67891, BasicColor) end)(erlang:get({This, productivityHud})),
        (fun(Target_N67925) -> (erlang:get({Target_N67925, '$class'})):setBasicColorP(Target_N67925, BasicColor) end)(erlang:get({This, efficiencyHud})),
        (fun(Target_N67959) -> (erlang:get({Target_N67959, '$class'})):setBasicColorP(Target_N67959, BasicColor) end)(erlang:get({This, healthHud})),
        (fun(Target_N67993) -> (erlang:get({Target_N67993, '$class'})):setBasicColorP(Target_N67993, BasicColor) end)(erlang:get({This, maxHealthHud})).

paint(This, Graphics) ->
        'SelectionHudPaintable':paint(This, Graphics),
        (fun(Target_N68109) -> (erlang:get({Target_N68109, '$class'})):process(Target_N68109, Graphics) end)(erlang:get({This, myFontProcessor})),
        (fun(Target_N68143) -> (erlang:get({Target_N68143, '$class'})):paint(Target_N68143, Graphics) end)(erlang:get({This, productivityHud})),
        (fun(Target_N68177) -> (erlang:get({Target_N68177, '$class'})):paint(Target_N68177, Graphics) end)(erlang:get({This, efficiencyHud})),
        (fun(Target_N68211) -> (erlang:get({Target_N68211, '$class'})):paint(Target_N68211, Graphics) end)(erlang:get({This, healthHud})),
        (fun(Target_N68245) -> (erlang:get({Target_N68245, '$class'})):paint(Target_N68245, Graphics) end)(erlang:get({This, maxHealthHud})),
        (fun(Target_N68279) -> (erlang:get({Target_N68279, '$class'})):paintXY(Target_N68279, Graphics, erlang:get({This, imageX}), erlang:get({This, y})) end)((erlang:get({This, '$class'})):getAnimationInterface(This)).

updateSelectionInfo(This) ->
        BuildingLayer = erlang:get({This, rtsLayer}),
        (erlang:get({This, '$class'})):setName(This, (erlang:get({BuildingLayer, '$class'})):getName(BuildingLayer)),
        (erlang:get({This, '$class'})):setAnimationInterface(This, (erlang:get({BuildingLayer, '$class'})):getVerticleBuildAnimationInterface(BuildingLayer)),
        (fun(Target_N68516) -> (erlang:get({Target_N68516, '$class'})):set(Target_N68516, (erlang:get({BuildingLayer, '$class'})):getProductivity(BuildingLayer)) end)(erlang:get({This, productivityHud})),
        (fun(Target_N68558) -> (erlang:get({Target_N68558, '$class'})):set(Target_N68558, allbinary_java:divide((erlang:get({BuildingLayer, '$class'})):getEfficiency(BuildingLayer), 100)) end)(erlang:get({This, efficiencyHud})),
        erlang:put({This, currentHealth}, (fun(Target_N68624) -> (erlang:get({Target_N68624, '$class'})):getHealth(Target_N68624) end)((erlang:get({BuildingLayer, '$class'})):getHealthInterface(BuildingLayer))),
        (fun(Target_N68653) -> (erlang:get({Target_N68653, '$class'})):set(Target_N68653, erlang:get({This, currentHealth})) end)(erlang:get({This, healthHud})),
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
        (fun(Target_N68721) -> (erlang:get({Target_N68721, '$class'})):set(Target_N68721, (fun(Target_N68741) -> (erlang:get({Target_N68741, '$class'})):getMaxHealth(Target_N68741) end)((erlang:get({BuildingLayer, '$class'})):getHealthInterface(BuildingLayer))) end)(erlang:get({This, maxHealthHud})).

setRtsLayer(This, RtsLayer) ->
        erlang:put({This, rtsLayer}, RtsLayer).

