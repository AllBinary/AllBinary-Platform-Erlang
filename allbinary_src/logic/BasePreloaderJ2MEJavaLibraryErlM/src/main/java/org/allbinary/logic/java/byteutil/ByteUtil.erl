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
% package org.allbinary.logic.java.byteutil

-module('ByteUtil').
-allbinary_package('org.allbinary.logic.java.byteutil').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ByteUtil':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ByteUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

'xor'(This, Array, Mask) when (is_tuple(Array) orelse Array =:= undefined), is_integer(Mask) ->
        erlang:put({local, ?MODULE, 'N65711', bytes}, array:new(array:size(Array), {default, 0})),
        Size = array:size(Array),
        erlang:put({local, ?MODULE, 'N65711', index}, 0),
        erlang:put({local, ?MODULE, 'N65711', currentByte}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N65711', index}) < Size) of true ->
            erlang:put({local, ?MODULE, 'N65711', currentByte}, array:get(erlang:get({local, ?MODULE, 'N65711', index}), Array)),
            erlang:put({local, ?MODULE, 'N65711', bytes}, array:set(erlang:get({local, ?MODULE, 'N65711', index}), ((erlang:get({local, ?MODULE, 'N65711', currentByte}) bxor Mask)), erlang:get({local, ?MODULE, 'N65711', bytes}))),
            erlang:put({local, ?MODULE, 'N65711', index}, erlang:get({local, ?MODULE, 'N65711', index}) + 1),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N65711', bytes}).

'not'(This, Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66120', bytes}, array:new(array:size(Array), {default, 0})),
        Size = array:size(Array),
        erlang:put({local, ?MODULE, 'N66120', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66120', index}) < Size) of true ->
            erlang:put({local, ?MODULE, 'N66120', bytes}, array:set(erlang:get({local, ?MODULE, 'N66120', index}), (bnot array:get(erlang:get({local, ?MODULE, 'N66120', index}), Array)), erlang:get({local, ?MODULE, 'N66120', bytes}))),
            erlang:put({local, ?MODULE, 'N66120', index}, erlang:get({local, ?MODULE, 'N66120', index}) + 1),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N66120', bytes}).

xorByte(This, Array, Index) when (is_tuple(Array) orelse Array =:= undefined), is_integer(Index) ->
        erlang:put({local, ?MODULE, 'N66441', mask}, 0),
        case (Index =:= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66441', mask}, 1);
            false -> ok
        end,
        case (Index =:= 1) of
            true ->
            erlang:put({local, ?MODULE, 'N66441', mask}, 2);
            false -> ok
        end,
        case (Index =:= 2) of
            true ->
            erlang:put({local, ?MODULE, 'N66441', mask}, 4);
            false -> ok
        end,
        case (Index =:= 3) of
            true ->
            erlang:put({local, ?MODULE, 'N66441', mask}, 8);
            false -> ok
        end,
        case (Index =:= 4) of
            true ->
            erlang:put({local, ?MODULE, 'N66441', mask}, 16);
            false -> ok
        end,
        case (Index =:= 5) of
            true ->
            erlang:put({local, ?MODULE, 'N66441', mask}, 32);
            false -> ok
        end,
        case (Index =:= 6) of
            true ->
            erlang:put({local, ?MODULE, 'N66441', mask}, 64);
            false -> ok
        end,
        case (Index =:= 7) of
            true ->
            erlang:put({local, ?MODULE, 'N66441', mask}, (-127));
            false -> ok
        end,
        (erlang:get({This, '$class'})):'xor'(This, Array, erlang:get({local, ?MODULE, 'N66441', mask})).

compare(This, NewByteArray, OldByteArray) when (is_tuple(NewByteArray) orelse NewByteArray =:= undefined), (is_tuple(OldByteArray) orelse OldByteArray =:= undefined) ->
        try
        case (array:size(NewByteArray) =/= array:size(OldByteArray)) of
            true ->
            throw({'$return', false});
            false ->
            ok
        end,
        Size = array:size(NewByteArray),
        lists:foreach(fun(Index) ->
            case (array:get(Index, NewByteArray) =/= array:get(Index, OldByteArray)) of
                true ->
                throw({'$return', false});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

compareWithStats(This, NewByteArray, NewSize, OldByteArray, Stats) when (is_tuple(NewByteArray) orelse NewByteArray =:= undefined), is_integer(NewSize), (is_tuple(OldByteArray) orelse OldByteArray =:= undefined), (is_tuple(Stats) orelse Stats =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67252', stats}, Stats),
        try
        case (NewSize =/= array:size(OldByteArray)) of
            true ->
            erlang:put({local, ?MODULE, 'N67252', stats}, array:set(0, (-1), erlang:get({local, ?MODULE, 'N67252', stats}))),
            erlang:put({local, ?MODULE, 'N67252', stats}, array:set(2, NewSize, erlang:get({local, ?MODULE, 'N67252', stats}))),
            erlang:put({local, ?MODULE, 'N67252', stats}, array:set(3, array:size(OldByteArray), erlang:get({local, ?MODULE, 'N67252', stats}))),
            throw({'$return', false});
            false ->
            erlang:put({local, ?MODULE, 'N67252', stats}, array:set(0, NewSize, erlang:get({local, ?MODULE, 'N67252', stats})))
        end,
        erlang:put({local, ?MODULE, 'N67252', stats}, array:set(1, 0, erlang:get({local, ?MODULE, 'N67252', stats}))),
        Size = NewSize,
        lists:foreach(fun(Index) ->
            case (array:get(Index, NewByteArray) =/= array:get(Index, OldByteArray)) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67252', stats}, array:set(1, array:get(1, erlang:get({local, ?MODULE, 'N67252', stats})) + 1, erlang:get({local, ?MODULE, 'N67252', stats})))
        end, lists:seq(0, Size - 1)),
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue
        after
            allbinary_java:publish_array_update(Stats, erlang:get({local, ?MODULE, 'N67252', stats})),
            ok end.

