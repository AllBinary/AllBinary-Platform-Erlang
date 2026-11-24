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
% package org.allbinary.graphics

-module('CustomGPoint').
-allbinary_package('org.allbinary.graphics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GPoint']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GPoint', Function, Arguments).

static_init() ->
    put({?MODULE, 'NULL_CUSTOM_POINT'}, 'CustomGPoint':new(0, 0, 0)),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, cx, 0),
    allbinary_java:init_field(This, cy, 0),
    allbinary_java:init_field(This, cz, 0),
    ok.


getInstance(Point) ->
        'CustomGPoint':new((get({Point, '$class'})):getX(Point), (get({Point, '$class'})):getY(Point), (get({Point, '$class'})):getZ(Point)).

getInstance3(X, Y) when is_integer(X), is_integer(Y) ->
        'CustomGPoint':new(X, Y, 3);
getInstance3(Argument1, Argument2) ->
    'GPoint':getInstance3(Argument1, Argument2).

new(X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, X, Y, Z),
    This.

'$init'(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        'GPoint':'$init'(This, X, Y, Z),
        init_fields(This).

setX(This, X) when is_integer(X) ->
        put({This, cx}, X);
setX(This, Argument1) ->
    'GPoint':setX(This, Argument1).

getX(This) ->
        get({This, cx}).

setY(This, Y) when is_integer(Y) ->
        put({This, cy}, Y);
setY(This, Argument1) ->
    'GPoint':setY(This, Argument1).

getY(This) ->
        get({This, cy}).

setZ(This, Z) when is_integer(Z) ->
        put({This, cz}, Z);
setZ(This, Argument1) ->
    'GPoint':setZ(This, Argument1).

getZ(This) ->
        get({This, cz}).

