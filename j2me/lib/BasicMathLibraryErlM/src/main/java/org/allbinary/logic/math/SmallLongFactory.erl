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
% package org.allbinary.logic.math

-module('SmallLongFactory').
-allbinary_package('org.allbinary.logic.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SmallLongFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NEGATIVE_MAX'}, 500),
    erlang:put({This, 'POSITIVE_MAX'}, 16#2D1),
    erlang:put({This, 'INTEGER_ARRAY'}, array:new((erlang:get({This, 'NEGATIVE_MAX'}) + erlang:get({This, 'POSITIVE_MAX'})), {default, undefined})),
    erlang:put({This, 'STRING_ARRAY'}, array:new((erlang:get({This, 'NEGATIVE_MAX'}) + erlang:get({This, 'POSITIVE_MAX'})), {default, undefined})),
    erlang:put({This, 'MIN'}, 0),
    erlang:put({This, lastMin}, 0),
    erlang:put({This, lastNegativeMin}, 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('SmallLongFactory', instance)).

initWithRange(This, Value, NegativeValue) when is_integer(Value), is_integer(NegativeValue) ->
        lists:foreach(fun(Index) ->
            erlang:put({This, 'INTEGER_ARRAY'}, array:set((Index + erlang:get({This, 'NEGATIVE_MAX'})), Index, erlang:get({This, 'INTEGER_ARRAY'})))
        end, lists:seq((Value - 1), erlang:get({This, lastMin}), -1)),
        lists:foreach(fun(Index) ->
            erlang:put({This, 'INTEGER_ARRAY'}, array:set(Index, (-Index), erlang:get({This, 'INTEGER_ARRAY'})))
        end, lists:seq((NegativeValue - 1), erlang:get({This, lastNegativeMin}), -1)),
        case (erlang:get({This, lastMin}) < Value) of
            true ->
            erlang:put({This, lastMin}, Value),
            erlang:put({This, 'MIN'}, Value);
            false -> ok
        end,
        case (erlang:get({This, lastNegativeMin}) < NegativeValue) of
            true ->
            erlang:put({This, lastNegativeMin}, NegativeValue);
            false -> ok
        end.

init(This) ->
        case (array:get(0, erlang:get({This, 'INTEGER_ARRAY'})) =:= undefined) of
            true ->
            case ((erlang:get({This, lastMin}) < erlang:get({This, 'POSITIVE_MAX'})) orelse (erlang:get({This, lastNegativeMin}) < erlang:get({This, 'NEGATIVE_MAX'}))) of
                true ->
                lists:foreach(fun(Index) ->
                    erlang:put({This, 'INTEGER_ARRAY'}, array:set((Index + erlang:get({This, 'NEGATIVE_MAX'})), Index, erlang:get({This, 'INTEGER_ARRAY'})))
                end, lists:seq((erlang:get({This, 'POSITIVE_MAX'}) - 1), erlang:get({This, lastMin}), -1)),
                lists:foreach(fun(Index) ->
                    erlang:put({This, 'INTEGER_ARRAY'}, array:set(Index, (-Index), erlang:get({This, 'INTEGER_ARRAY'})))
                end, lists:seq((erlang:get({This, 'NEGATIVE_MAX'}) - 1), erlang:get({This, lastNegativeMin}), -1)),
                erlang:put({This, lastMin}, erlang:get({This, 'POSITIVE_MAX'})),
                erlang:put({This, lastNegativeMin}, erlang:get({This, 'NEGATIVE_MAX'}));
                false -> ok
            end;
            false -> ok
        end.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getInstanceNoThrow(This, Index) when is_integer(Index) ->
        try
        case ((Index + erlang:get({This, 'NEGATIVE_MAX'})) > (array:size(erlang:get({This, 'INTEGER_ARRAY'})) - 1)) of
            true ->
            throw({'$return', array:get(((-1) + erlang:get({This, 'NEGATIVE_MAX'})), erlang:get({This, 'INTEGER_ARRAY'}))});
            false -> ok
        end,
        array:get(((Index) + erlang:get({This, 'NEGATIVE_MAX'})), erlang:get({This, 'INTEGER_ARRAY'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getString(This, Index) when is_integer(Index) ->
        I = (Index + erlang:get({This, 'NEGATIVE_MAX'})),
        case (array:get(I, erlang:get({This, 'STRING_ARRAY'})) =:= undefined) of
            true ->
            erlang:put({This, 'STRING_ARRAY'}, array:set(I, (fun(Target_N67421) -> (erlang:get({Target_N67421, '$class'})):toString(Target_N67421) end)(array:get(I, erlang:get({This, 'INTEGER_ARRAY'}))), erlang:get({This, 'STRING_ARRAY'})));
            false -> ok
        end,
        array:get(I, erlang:get({This, 'STRING_ARRAY'})).

