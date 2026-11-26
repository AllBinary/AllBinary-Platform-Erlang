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
% package org.allbinary.math
% import jsinterop.annotations.JsType
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsProperty

-module('PositionStrings').
-allbinary_package('org.allbinary.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PositionStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'X'}, "x"),
    erlang:put({This, 'Y'}, "y"),
    erlang:put({This, 'X_LABEL'}, "x: "),
    erlang:put({This, 'Y_LABEL'}, "y: "),
    erlang:put({This, 'Z_LABEL'}, "z: "),
    erlang:put({This, 'DX_LABEL'}, "dx: "),
    erlang:put({This, 'DY_LABEL'}, "dy: "),
    erlang:put({This, 'DZ_LABEL'}, "dz: "),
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
        erlang:get(allbinary_java:static_key('PositionStrings', instance)).

