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
% import org.allbinary.graphics.Rectangle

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
        Dimension = (fun(Target_N65866) -> (erlang:get({Target_N65866, '$class'})):getScreenSize(Target_N65866) end)('Toolkit':getDefaultToolkit()),
        'Rectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), erlang:get({Dimension, width}), erlang:get({Dimension, height})).

getScreenSizesAsRectangleArray(This) ->
        GraphicsEnvironment = 'GraphicsEnvironment':getLocalGraphicsEnvironment(),
        GraphicsDeviceArray = (erlang:get({GraphicsEnvironment, '$class'})):getScreenDevices(GraphicsEnvironment),
        erlang:put({local, ?MODULE, 'N66003', graphicsDevice}, undefined),
        erlang:put({local, ?MODULE, 'N66003', displayMode}, undefined),
        erlang:put({local, ?MODULE, 'N66003', rectangle}, undefined),
        Size = array:size(GraphicsDeviceArray),
        erlang:put({local, ?MODULE, 'N66003', rectangleArray}, array:new(Size, {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66003', graphicsDevice}, array:get(Index, GraphicsDeviceArray)),
            erlang:put({local, ?MODULE, 'N66003', displayMode}, (fun(Target_N66369) -> (erlang:get({Target_N66369, '$class'})):getDisplayMode(Target_N66369) end)(erlang:get({local, ?MODULE, 'N66003', graphicsDevice}))),
            erlang:put({local, ?MODULE, 'N66003', rectangle}, 'Rectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), (fun(Target_N66439) -> (erlang:get({Target_N66439, '$class'})):getWidth(Target_N66439) end)(erlang:get({local, ?MODULE, 'N66003', displayMode})), (fun(Target_N66455) -> (erlang:get({Target_N66455, '$class'})):getHeight(Target_N66455) end)(erlang:get({local, ?MODULE, 'N66003', displayMode})))),
            erlang:put({local, ?MODULE, 'N66003', rectangleArray}, array:set(Index, erlang:get({local, ?MODULE, 'N66003', rectangle}), erlang:get({local, ?MODULE, 'N66003', rectangleArray})))
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N66003', rectangleArray}).

