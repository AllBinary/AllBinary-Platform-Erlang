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
% import org.allbinary.string.CommonSeps
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('UpgradableWideRTSLayerPaintable').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RTSLayerCompositePaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RTSLayerCompositePaintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, cost}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


new(UpgradableRTSLayerHudPaintable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, UpgradableRTSLayerHudPaintable),
    This.

'$init'(This, UpgradableRTSLayerHudPaintable) ->
        'RTSLayerCompositePaintable':'$init'(This, UpgradableRTSLayerHudPaintable),
        init_fields(This).

update(This, RtsLayer) ->
        'RTSLayerCompositePaintable':update(This, RtsLayer),
        (erlang:get({This, '$class'})):setCost(This, (fun(Target_N65865) -> (erlang:get({Target_N65865, '$class'})):toString(Target_N65865) end)((fun(Target_N65872) -> (erlang:get({Target_N65872, '$class'})):append(Target_N65872, (erlang:get({This, '$class'})):getDownGradeCost(This)) end)((fun(Target_N65879) -> (erlang:get({Target_N65879, '$class'})):append(Target_N65879, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N65886) -> (erlang:get({Target_N65886, '$class'})):append(Target_N65886, (erlang:get({This, '$class'})):getUpgradeCost(This)) end)('StringMaker':new()))))).

paint(This, Graphics) ->
        (erlang:get({Graphics, '$class'})):drawString(Graphics, (erlang:get({This, '$class'})):getCost(This), erlang:get({erlang:get({This, upgradableRTSLayerHudPaintable}), textX}), erlang:get({erlang:get({This, upgradableRTSLayerHudPaintable}), costY}), 0).

setCost(This, Cost) when (is_list(Cost) orelse Cost =:= undefined) ->
        erlang:put({This, cost}, Cost);
setCost(This, Argument1) ->
    'RTSLayerCompositePaintable':setCost(This, Argument1).

getCost(This) ->
        erlang:get({This, cost}).

