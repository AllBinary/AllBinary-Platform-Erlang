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
% package org.allbinary.graphics.displayable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil

-module('CanvasStrings').
-allbinary_package('org.allbinary.graphics.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'CanvasStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'CONSTRUCTOR'}, "MyCanvas::MyCanvas"),
    erlang:put({This, 'PAUSE'}, "MyCanvas::pause"),
    erlang:put({This, 'UN_PAUSE'}, "MyCanvas::unPause"),
    erlang:put({This, 'SET_FULL_SCREEN_MODE'}, "setFullScreenMode"),
    erlang:put({This, 'SIZE_CHANGED'}, "sizeChanged"),
    erlang:put({This, 'SCALED_IMAGES'}, "scaledImages"),
    erlang:put({This, 'PAINT'}, "paint"),
    erlang:put({This, 'ON_DISPLAY_CHANGE_EVENT'}, "onDisplayChangeEvent"),
    erlang:put({This, 'UPDATE_MEASUREMENT'}, "updateMeasurement"),
    erlang:put({This, 'FD_WIDTH'}, " font/display width: "),
    erlang:put({This, 'FD_HEIGHT'}, " font/display height: "),
    erlang:put({This, 'EMPTY_CHILD_NAME_LIST'}, (fun(Target_N66182) -> (erlang:get({Target_N66182, '$class'})):getImmutableInstance(Target_N66182) end)('BasicArrayListUtil':getInstance())),
    erlang:put({This, 'ABOUT'}, "About"),
    erlang:put({This, 'OPTIONS'}, "Options"),
    erlang:put({This, 'FONT_ATLAS'}, "/font.png"),
    erlang:put({This, 'OBJ_MODEL'}, "_obj"),
    erlang:put({This, 'MD2_MODEL'}, "_md2"),
    erlang:put({This, '_PNG'}, ".png"),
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
        erlang:get(allbinary_java:static_key('CanvasStrings', instance)).

