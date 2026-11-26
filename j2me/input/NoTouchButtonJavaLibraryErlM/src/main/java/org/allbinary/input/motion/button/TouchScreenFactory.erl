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
% package org.allbinary.input.motion.button

-module('TouchScreenFactory').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'TouchScreenFactory':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, multiTouch, false),
    allbinary_java:init_field(This, touch, false),
    erlang:put({This, touchScreenType}, erlang:get({'TouchScreenTypesFactory':getInstance(), 'NOTOUCH'})),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance() ->
        erlang:get(allbinary_java:static_key('TouchScreenFactory', 'SINGLETON')).

isMultiTouch(This) ->
        erlang:get({This, multiTouch}).

setTouch(This, Touch) when is_boolean(Touch) ->
        ok.

isTouch(This) ->
        erlang:get({This, touch}).

getTouchScreenType(This) ->
        erlang:get({This, touchScreenType}).

