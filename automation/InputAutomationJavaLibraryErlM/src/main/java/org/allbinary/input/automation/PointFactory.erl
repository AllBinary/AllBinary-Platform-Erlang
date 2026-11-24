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
% package org.allbinary.input.automation
% import java.awt.Point

-module('PointFactory').
-allbinary_package('org.allbinary.input.automation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, pointArray}, array:new(3000, {default, array:new(3000, {default, undefined})})),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstance(X, Y) when is_integer(X), is_integer(Y) ->
        put({local, point}, array:get(Y, array:get(X, get(allbinary_java:static_key('PointFactory', pointArray))))),
        case (get({local, point}) =:= undefined) of
            true ->
            put(allbinary_java:static_key('PointFactory', pointArray), array:set(X, array:set(Y, 'Point':new(X, Y), array:get(X, get(allbinary_java:static_key('PointFactory', pointArray)))), get(allbinary_java:static_key('PointFactory', pointArray)))),
            put({local, point}, array:get(Y, array:get(X, get(allbinary_java:static_key('PointFactory', pointArray)))));
            false -> ok
        end,
        get({local, point}).

