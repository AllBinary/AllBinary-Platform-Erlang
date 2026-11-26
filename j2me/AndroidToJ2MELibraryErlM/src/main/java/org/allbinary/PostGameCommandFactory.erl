% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.configuration.feature.MultiPlayerGameFeatureFactory
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.logic.system.os.GenericOperatingSystem
% import org.allbinary.logic.system.os.OperatingSystemFactory

-module('PostGameCommandFactory').
-allbinary_package('org.allbinary').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PostGameCommandFactory':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('PostGameCommandFactory', instance)).

addCommands(This, Canvas) ->
        OperatingSystemInterface = (fun(Target_N65876) -> (erlang:get({Target_N65876, '$class'})):getOperatingSystemInstance(Target_N65876) end)('OperatingSystemFactory':getInstance()),
        GameCommandsFactory = 'GameCommandsFactory':getInstance(),
        case (not (erlang:get({OperatingSystemInterface, '$class'})):isOverScan(OperatingSystemInterface)) of
            true ->
            (erlang:get({Canvas, '$class'})):addCommand(Canvas, erlang:get({GameCommandsFactory, 'TOGGLE_KEYBOARD'}));
            false -> ok
        end,
        (fun(Target_N66040) -> (erlang:get({Target_N66040, '$class'})):addCommands(Target_N66040, Canvas) end)('MultiPlayerGameFeatureFactory':getInstance()).

