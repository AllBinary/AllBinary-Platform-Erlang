% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.graphics

-module('GraphicsStrings').
-allbinary_package('org.allbinary.graphics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GraphicsStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'ANIMATION'}, "animation"),
    erlang:put({This, 'ANGLE'}, "angle"),
    erlang:put({This, 'MOVEMENT_ANGLE'}, "movement_angle"),
    erlang:put({This, 'ROTATION'}, "rotation"),
    erlang:put({This, 'OPACITY'}, "opacity"),
    erlang:put({This, 'HTML'}, "HTML"),
    erlang:put({This, 'WIDTH'}, "width"),
    erlang:put({This, 'HEIGHT'}, "height"),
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
        erlang:get(allbinary_java:static_key('GraphicsStrings', instance)).

