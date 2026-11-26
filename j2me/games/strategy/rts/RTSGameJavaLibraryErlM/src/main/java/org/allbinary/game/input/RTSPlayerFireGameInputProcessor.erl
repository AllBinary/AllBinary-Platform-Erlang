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
% package org.allbinary.game.input
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.layer.AllBinaryLayerManager

-module('RTSPlayerFireGameInputProcessor').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RTSPlayerGameInputProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RTSPlayerGameInputProcessor', Function, Arguments).

init_fields(This) ->
    ok.


new(RtsPlayerGameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RtsPlayerGameInput),
    This.

'$init'(This, RtsPlayerGameInput) ->
        'RTSPlayerGameInputProcessor':'$init'(This, RtsPlayerGameInput),
        init_fields(This).

% throws Exception
processEvent(This, AllbinaryLayerManager, GameKeyEvent) ->
        (fun(Target_N65723) -> (erlang:get({Target_N65723, '$class'})):addForRemoval(Target_N65723, GameKeyEvent) end)(erlang:get({This, rtsPlayerGameInput})).

