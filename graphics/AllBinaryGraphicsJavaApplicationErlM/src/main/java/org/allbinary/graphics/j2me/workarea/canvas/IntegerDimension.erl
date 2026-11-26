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
% package org.allbinary.graphics.j2me.workarea.canvas

-module('IntegerDimension').
-allbinary_package('org.allbinary.graphics.j2me.workarea.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, width, 0),
    allbinary_java:init_field(This, height, 0),
    ok.


new(Width, Height) when is_integer(Width), is_integer(Height) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Width, Height),
    This.

'$init'(This, Width, Height) when is_integer(Width), is_integer(Height) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setWidth(This, Width),
        (erlang:get({This, '$class'})):setHeight(This, Height).

getWidth(This) ->
        erlang:get({This, width}).

setWidth(This, Width) when is_integer(Width) ->
        erlang:put({This, width}, Width).

getHeight(This) ->
        erlang:get({This, height}).

setHeight(This, Height) when is_integer(Height) ->
        erlang:put({This, height}, Height).

