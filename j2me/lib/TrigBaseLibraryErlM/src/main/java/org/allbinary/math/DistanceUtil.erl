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
% import org.allbinary.logic.math.MathUtil

-module('DistanceUtil').
-allbinary_package('org.allbinary.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DistanceUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, mathUtil}, 'MathUtil':getInstance()),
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
        erlang:get(allbinary_java:static_key('DistanceUtil', instance)).

getDistance(This, X1, Y1, X2, Y2) when is_integer(X1), is_integer(Y1), is_integer(X2), is_integer(Y2) ->
        Dx = (X1 - X2),
        Dy = (Y1 - Y2),
        trunc((fun(Target_N65882) -> (erlang:get({Target_N65882, '$class'})):sqrt(Target_N65882, (((Dx * Dx)) + ((Dy * Dy)))) end)(erlang:get({This, mathUtil}))).

