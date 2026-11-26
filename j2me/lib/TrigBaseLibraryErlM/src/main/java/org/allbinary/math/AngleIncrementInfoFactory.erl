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

-module('AngleIncrementInfoFactory').
-allbinary_package('org.allbinary.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AngleIncrementInfoFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, angleIncrementInfo}, array:new(trunc(erlang:get({'AngleFactory':getInstance(), 'TOTAL_ANGLE'})), {default, undefined})),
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
        erlang:get(allbinary_java:static_key('AngleIncrementInfoFactory', instance)).

getAt(This, AngleIncrement) when is_integer(AngleIncrement) ->
        try
        HalfAngleIncrement = ((AngleIncrement bsr 1)),
        erlang:put({local, ?MODULE, 'N65769', angleIncrementInfo}, undefined),
        AngleIncrementInfoCanBeNull = array:get(HalfAngleIncrement, erlang:get({This, angleIncrementInfo})),
        case (AngleIncrementInfoCanBeNull =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N65769', angleIncrementInfo}, 'AngleIncrementInfo':new(AngleIncrement)),
            erlang:put({This, angleIncrementInfo}, array:set(HalfAngleIncrement, erlang:get({local, ?MODULE, 'N65769', angleIncrementInfo}), erlang:get({This, angleIncrementInfo}))),
            throw({'$return', erlang:get({local, ?MODULE, 'N65769', angleIncrementInfo})});
            false ->
            erlang:put({local, ?MODULE, 'N65769', angleIncrementInfo}, AngleIncrementInfoCanBeNull)
        end,
        erlang:get({local, ?MODULE, 'N65769', angleIncrementInfo})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

