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
% package org.allbinary.layer.event
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('ScrollMapEvent').
-allbinary_package('org.allbinary.layer.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryEventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    ok.


new(AnyType) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnyType),
    This.

'$init'(This, AnyType) ->
        'AllBinaryEventObject':'$init'(This, AnyType),
        init_fields(This).

setDx(This, Dx) when is_integer(Dx) ->
        erlang:put({This, dx}, Dx);
setDx(This, Argument1) ->
    'AllBinaryEventObject':setDx(This, Argument1).

getDx(This) ->
        erlang:get({This, dx}).

setDy(This, Dy) when is_integer(Dy) ->
        erlang:put({This, dy}, Dy);
setDy(This, Argument1) ->
    'AllBinaryEventObject':setDy(This, Argument1).

getDy(This) ->
        erlang:get({This, dy}).

setDxDy(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        erlang:put({This, dx}, Dx),
        erlang:put({This, dy}, Dy);
setDxDy(This, Argument1, Argument2) ->
    'AllBinaryEventObject':setDxDy(This, Argument1, Argument2).

