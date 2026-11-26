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
% package org.allbinary.logic.system.security.crypt
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.tokens.Tokenizer
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('DatabaseEncoder').
-allbinary_package('org.allbinary.logic.system.security.crypt').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

encode(Value) when (is_tuple(Value) orelse Value =:= undefined) ->
        try
        try
            Array = Value,
            StringBuffer = 'StringMaker':new(),
            lists:foreach(fun(Index) ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N65996) -> (erlang:get({Target_N65996, '$class'})):toString(Target_N65996) end)(array:get(Index, Array))),
                case (Index < (array:size(Array) - 1)) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'}));
                    false -> ok
                end
            end, lists:seq(0, array:size(Array) - 1)),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putOE(erlang:get({CommonStrings, 'EXCEPTION'}), "DatabaseEncoder", "decode", E),
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

decode(Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
        try
            Tokenizer = 'Tokenizer':new(erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
            Vector = (erlang:get({Tokenizer, '$class'})):getTokensFromString(Tokenizer, Value, 'BasicArrayListD':new()),
            Size = (erlang:get({Vector, '$class'})):size(Vector),
            erlang:put({local, ?MODULE, 'N66454', decode}, array:new(Size, {default, 0})),
            erlang:put({local, ?MODULE, 'N66454', byteOfData}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66454', byteOfData}, array:get(Index, erlang:get({Vector, objectArray}))),
                erlang:put({local, ?MODULE, 'N66454', decode}, array:set(Index, 'Byte':parseByte(erlang:get({local, ?MODULE, 'N66454', byteOfData})), erlang:get({local, ?MODULE, 'N66454', decode})))
            end, lists:seq(0, Size - 1)),
            throw({'$return', erlang:get({local, ?MODULE, 'N66454', decode})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putSE(erlang:get({CommonStrings, 'EXCEPTION'}), "DatabaseEncoder", "decode", E),
            throw({'$return', erlang:get({'NullUtil':getInstance(), 'NULL_BYTE_ARRAY'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

