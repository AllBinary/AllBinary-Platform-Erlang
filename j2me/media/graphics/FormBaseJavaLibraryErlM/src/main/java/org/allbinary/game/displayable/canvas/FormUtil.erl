%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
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
% package org.allbinary.game.displayable.canvas
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.logic.communication.log.LogUtil

-module('FormUtil').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'FormUtil':new()),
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
        erlang:get(allbinary_java:static_key('FormUtil', instance)).

createFormRectangle(This) ->
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        PointFactory = 'PointFactory':getInstance(),
        Rectangle = 'GameRectangle':new((erlang:get({PointFactory, '$class'})):createXY(PointFactory, 30, 10), ((erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo) - 30), ((erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo) - 35)),
        Rectangle.

