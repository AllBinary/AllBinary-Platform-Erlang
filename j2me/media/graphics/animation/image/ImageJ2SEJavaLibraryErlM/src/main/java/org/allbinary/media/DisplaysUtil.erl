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
% package org.allbinary.media
% import java.awt.Dimension
% import java.awt.DisplayMode
% import java.awt.GraphicsDevice
% import java.awt.GraphicsEnvironment
% import java.awt.Toolkit
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle

-module('DisplaysUtil').
-allbinary_package('org.allbinary.media').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DisplaysUtil':new()),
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
        erlang:get(allbinary_java:static_key('DisplaysUtil', instance)).

getPrimaryScreenSize(This) ->
        Dimension = (fun(Target_N65867) -> (erlang:get({Target_N65867, '$class'})):getScreenSize(Target_N65867) end)('Toolkit':getDefaultToolkit()),
        'GameRectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), erlang:get({Dimension, width}), erlang:get({Dimension, height})).

getScreenSizesAsRectangleArray(This) ->
        GraphicsEnvironment = 'GraphicsEnvironment':getLocalGraphicsEnvironment(),
        GraphicsDeviceArray = (erlang:get({GraphicsEnvironment, '$class'})):getScreenDevices(GraphicsEnvironment),
        erlang:put({local, ?MODULE, 'N66006', graphicsDevice}, undefined),
        erlang:put({local, ?MODULE, 'N66006', displayMode}, undefined),
        erlang:put({local, ?MODULE, 'N66006', rectangle}, undefined),
        Size = array:size(GraphicsDeviceArray),
        erlang:put({local, ?MODULE, 'N66006', rectangleArray}, array:new(Size, {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66006', graphicsDevice}, array:get(Index, GraphicsDeviceArray)),
            erlang:put({local, ?MODULE, 'N66006', displayMode}, (fun(Target_N66375) -> (erlang:get({Target_N66375, '$class'})):getDisplayMode(Target_N66375) end)(erlang:get({local, ?MODULE, 'N66006', graphicsDevice}))),
            erlang:put({local, ?MODULE, 'N66006', rectangle}, 'GameRectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), (fun(Target_N66446) -> (erlang:get({Target_N66446, '$class'})):getWidth(Target_N66446) end)(erlang:get({local, ?MODULE, 'N66006', displayMode})), (fun(Target_N66462) -> (erlang:get({Target_N66462, '$class'})):getHeight(Target_N66462) end)(erlang:get({local, ?MODULE, 'N66006', displayMode})))),
            erlang:put({local, ?MODULE, 'N66006', rectangleArray}, array:set(Index, erlang:get({local, ?MODULE, 'N66006', rectangle}), erlang:get({local, ?MODULE, 'N66006', rectangleArray})))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N66006', rectangleArray}).

