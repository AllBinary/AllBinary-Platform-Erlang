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
% package org.allbinary.game.displayable
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.NullRunnable

-module('AlwaysRepaintBehavior').
-allbinary_package('org.allbinary.game.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RepaintBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RepaintBehavior', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'AlwaysRepaintBehavior':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NAME'}, "AlwaysRepaintBehavior"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'RepaintBehavior':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('AlwaysRepaintBehavior', instanceC)).

repaint(This, Canvas) ->
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL'})) of
            true ->
            (fun(Target_N66214) -> (erlang:get({Target_N66214, '$class'})):process(Target_N66214) end)('DisplayInfoSingleton':getInstance());
            false ->
            Thread = 'Thread':new('RepaintRunnable':new(Canvas), erlang:get({This, 'NAME'})),
            (erlang:get({Thread, '$class'})):start(Thread)
        end.

onChangeRepaint(This, Canvas) ->
        ok.

