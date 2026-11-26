% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% package org.allbinary.game.layer
% import javax.microedition.lcdui.Graphics
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.logic.string.StringMaker

-module('RTSLayerCompositePaintable').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Paintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, upgradeCost}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, downGradeCost}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, 'UPGRADE'}, "Up: $"),
    erlang:put({This, 'DOWNGRADE'}, "Down: $-"),
    allbinary_java:init_field(This, upgradableRTSLayerHudPaintable, undefined),
    ok.


new(UpgradableRTSLayerHudPaintable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, UpgradableRTSLayerHudPaintable),
    This.

'$init'(This, UpgradableRTSLayerHudPaintable) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, upgradableRTSLayerHudPaintable}, UpgradableRTSLayerHudPaintable).

update(This, RtsLayer) ->
        case (erlang:get({RtsLayer, '$class'})):isUpgradeable(RtsLayer) of
            true ->
            (erlang:get({This, '$class'})):setUpgradeCost(This, (fun(Target_N66093) -> (erlang:get({Target_N66093, '$class'})):toString(Target_N66093) end)((fun(Target_N66100) -> (erlang:get({Target_N66100, '$class'})):appendint(Target_N66100, trunc((erlang:get({RtsLayer, '$class'})):getUpgradeCost(RtsLayer))) end)((fun(Target_N66107) -> (erlang:get({Target_N66107, '$class'})):append(Target_N66107, erlang:get({This, 'UPGRADE'})) end)('StringMaker':new()))));
            false ->
            (erlang:get({This, '$class'})):setUpgradeCost(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
        end,
        case (erlang:get({RtsLayer, '$class'})):isDowngradeable(RtsLayer) of
            true ->
            (erlang:get({This, '$class'})):setDownGradeCost(This, (fun(Target_N66256) -> (erlang:get({Target_N66256, '$class'})):toString(Target_N66256) end)((fun(Target_N66263) -> (erlang:get({Target_N66263, '$class'})):appendint(Target_N66263, trunc((erlang:get({RtsLayer, '$class'})):getDowngradeCost(RtsLayer))) end)((fun(Target_N66270) -> (erlang:get({Target_N66270, '$class'})):append(Target_N66270, erlang:get({This, 'DOWNGRADE'})) end)('StringMaker':new()))));
            false ->
            (erlang:get({This, '$class'})):setDownGradeCost(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))
        end.

paint(This, Graphics) ->
        (erlang:get({Graphics, '$class'})):drawString(Graphics, (erlang:get({This, '$class'})):getDownGradeCost(This), erlang:get({erlang:get({This, upgradableRTSLayerHudPaintable}), textX}), erlang:get({erlang:get({This, upgradableRTSLayerHudPaintable}), costY1}), 0),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, (erlang:get({This, '$class'})):getUpgradeCost(This), erlang:get({erlang:get({This, upgradableRTSLayerHudPaintable}), textX}), erlang:get({erlang:get({This, upgradableRTSLayerHudPaintable}), costY}), 0).

setUpgradeCost(This, UpgradeCost) when (is_list(UpgradeCost) orelse UpgradeCost =:= undefined) ->
        erlang:put({This, upgradeCost}, UpgradeCost);
setUpgradeCost(This, Argument1) ->
    'Paintable':setUpgradeCost(This, Argument1).

getUpgradeCost(This) ->
        erlang:get({This, upgradeCost}).

setDownGradeCost(This, DownGradeCost) when (is_list(DownGradeCost) orelse DownGradeCost =:= undefined) ->
        erlang:put({This, downGradeCost}, DownGradeCost);
setDownGradeCost(This, Argument1) ->
    'Paintable':setDownGradeCost(This, Argument1).

getDownGradeCost(This) ->
        erlang:get({This, downGradeCost}).

