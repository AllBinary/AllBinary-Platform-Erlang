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
% import org.allbinary.graphics.paint.InitUpdatePaintable
% import org.allbinary.graphics.paint.NullInitUpdatePaintable

-module('RTSLayerInfoPaintable').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['InitUpdatePaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InitUpdatePaintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, initUpdatePaintable}, 'NullInitUpdatePaintable':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'InitUpdatePaintable':'$init'(This),
    init_fields(This),
        ok.

update(This) ->
        (fun(Target_N65769) -> (erlang:get({Target_N65769, '$class'})):update(Target_N65769) end)(erlang:get({This, initUpdatePaintable})).

paint(This, Graphics) ->
        (fun(Target_N65828) -> (erlang:get({Target_N65828, '$class'})):paint(Target_N65828, Graphics) end)(erlang:get({This, initUpdatePaintable})).

updateRTSLayerInfoInit(This, HudPaintable) ->
        erlang:put({This, initUpdatePaintable}, HudPaintable).

updateRTSLayerInfoSelection(This, HudPaintable) ->
        (erlang:get({HudPaintable, '$class'})):updateSelectionInfo(HudPaintable),
        erlang:put({This, initUpdatePaintable}, HudPaintable).

