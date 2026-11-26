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
% package org.allbinary.game.score
% import java.io.ByteArrayInputStream
% import java.io.DataInputStream
% import java.io.EOFException
% import java.io.IOException
% import javax.microedition.rms.RecordComparator
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('ScoreComparator').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RecordComparator
-allbinary_implements(['RecordComparator']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, isHighestBest, false),
    ok.


new(IsHighestBest) when is_boolean(IsHighestBest) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, IsHighestBest),
    This.

'$init'(This, IsHighestBest) when is_boolean(IsHighestBest) ->
    init_fields(This),
        erlang:put({This, isHighestBest}, IsHighestBest).

getBestScore(This) ->
        case erlang:get({This, isHighestBest}) of true -> 'Long':'MAX_VALUE'(); false -> 0 end.

compare(This, RecordOne, RecordTwo) when (is_tuple(RecordOne) orelse RecordOne =:= undefined), (is_tuple(RecordTwo) orelse RecordTwo =:= undefined) ->
        try
        ByteArrayInputStreamOne = 'ByteArrayInputStream':new(RecordOne),
        InputStreamOne = 'DataInputStream':new(ByteArrayInputStreamOne),
        ByteArrayInputStreamTwo = 'ByteArrayInputStream':new(RecordTwo),
        InputStreamTwo = 'DataInputStream':new(ByteArrayInputStreamTwo),
        erlang:put({local, ?MODULE, 'N65985', scoreOne}, 0),
        erlang:put({local, ?MODULE, 'N65985', scoreTwo}, 0),
        try
            (erlang:get({InputStreamOne, '$class'})):readUTF(InputStreamOne),
            (erlang:get({InputStreamTwo, '$class'})):readUTF(InputStreamTwo),
            erlang:put({local, ?MODULE, 'N65985', scoreOne}, (erlang:get({InputStreamOne, '$class'})):readLong(InputStreamOne)),
            erlang:put({local, ?MODULE, 'N65985', scoreTwo}, (erlang:get({InputStreamTwo, '$class'})):readLong(InputStreamTwo))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N65985', commonStrings}, 'CommonStrings':getInstance()),
            (fun(Target_N66454) -> (erlang:get({Target_N66454, '$class'})):put(Target_N66454, erlang:get({erlang:get({local, ?MODULE, 'N65985', commonStrings}), 'EXCEPTION'}), This, "compare", E) end)(erlang:get({This, logUtil}))
        end,
        case erlang:get({This, isHighestBest}) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):getHighTooLow(This, erlang:get({local, ?MODULE, 'N65985', scoreOne}), erlang:get({local, ?MODULE, 'N65985', scoreTwo}))});
            false ->
            throw({'$return', (erlang:get({This, '$class'})):getLowTooHigh(This, erlang:get({local, ?MODULE, 'N65985', scoreOne}), erlang:get({local, ?MODULE, 'N65985', scoreTwo}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getHighTooLow(This, ScoreOne, ScoreTwo) when is_integer(ScoreOne), is_integer(ScoreTwo) ->
        try
        case (ScoreOne > ScoreTwo) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('RecordComparator', 'PRECEDES'))});
            false ->
            case (ScoreOne < ScoreTwo) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('RecordComparator', 'FOLLOWS'))});
            false ->
            throw({'$return', erlang:get(allbinary_java:static_key('RecordComparator', 'EQUIVALENT'))})
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getLowTooHigh(This, ScoreOne, ScoreTwo) when is_integer(ScoreOne), is_integer(ScoreTwo) ->
        try
        case (ScoreOne < ScoreTwo) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('RecordComparator', 'PRECEDES'))});
            false ->
            case (ScoreOne > ScoreTwo) of
            true ->
            throw({'$return', erlang:get(allbinary_java:static_key('RecordComparator', 'FOLLOWS'))});
            false ->
            throw({'$return', erlang:get(allbinary_java:static_key('RecordComparator', 'EQUIVALENT'))})
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

