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
% package org.allbinary.game.layer.waypoint
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.layer.NullPathFindingLayer
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.game.layer.RTSLayer
% import org.allbinary.game.layer.SelectionHudPaintable
% import org.allbinary.graphics.draw.KeyValueDrawString

-module('WaypointInfoHudPaintable').
-allbinary_package('org.allbinary.game.layer.waypoint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SelectionHudPaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SelectionHudPaintable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, keyvalueDrawString, undefined),
    erlang:put({This, rtsLayerP}, erlang:get(allbinary_java:static_key('NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'))),
    allbinary_java:init_field(This, textLine2Y, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'SelectionHudPaintable':'$init'(This),
    init_fields(This),
        erlang:put({This, keyvalueDrawString}, 'KeyValueDrawString':new("Owner: ", erlang:get({This, textX}))).

updateMeasurement(This, Graphics) ->
        'SelectionHudPaintable':updateMeasurement(This, Graphics),
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, textLine2Y}, ((erlang:get({This, y}) + (erlang:get({Font, '$class'})):getHeight(Font)))).

updateSelectionInfo(This) ->
        RtsLayer = erlang:get({This, rtsLayerP}),
        (erlang:get({This, '$class'})):setName(This, (erlang:get({RtsLayer, '$class'})):getName(RtsLayer)),
        (erlang:get({This, '$class'})):setAnimationInterface(This, (erlang:get({RtsLayer, '$class'})):getVerticleBuildAnimationInterface(RtsLayer)),
        (fun(Target_N66322) -> (erlang:get({Target_N66322, '$class'})):update(Target_N66322, (fun(Target_N66342) -> (erlang:get({Target_N66342, '$class'})):getName(Target_N66342) end)((erlang:get({RtsLayer, '$class'})):getParentLayer(RtsLayer))) end)(erlang:get({This, keyvalueDrawString})).

setRtsLayer(This, RtsLayer) ->
        erlang:put({This, rtsLayerP}, RtsLayer).

getRtsLayer(This) ->
        erlang:get({This, rtsLayerP}).

paint(This, Graphics) ->
        'SelectionHudPaintable':paint(This, Graphics),
        (fun(Target_N66552) -> (erlang:get({Target_N66552, '$class'})):paint(Target_N66552, Graphics, erlang:get({This, textLine2Y})) end)(erlang:get({This, keyvalueDrawString})),
        (fun(Target_N66597) -> (erlang:get({Target_N66597, '$class'})):paintXY(Target_N66597, Graphics, erlang:get({This, imageX}), erlang:get({This, y})) end)((erlang:get({This, '$class'})):getAnimationInterface(This)).

