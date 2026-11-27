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

-module('RepaintBehavior').
-allbinary_package('org.allbinary.game.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'RepaintBehavior':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'NAME'}, "RepaintBehavior"),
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
        erlang:get(allbinary_java:static_key('RepaintBehavior', instance)).

repaint(This, Canvas) ->
        ok.

onChangeRepaint(This, Canvas) ->
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        case (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL'})) of
            true ->
            (fun(Target_N66302) -> (erlang:get({Target_N66302, '$class'})):process(Target_N66302) end)('DisplayInfoSingleton':getInstance());
            false ->
            Thread = 'Thread':new('RepaintRunnable':new(Canvas), erlang:get({This, 'NAME'})),
            (erlang:get({Thread, '$class'})):start(Thread)
        end.

