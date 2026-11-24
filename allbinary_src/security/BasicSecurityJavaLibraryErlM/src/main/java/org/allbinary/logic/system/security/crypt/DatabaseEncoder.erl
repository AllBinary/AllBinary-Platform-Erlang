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
    put({This, '$class'}, ?MODULE),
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
                (get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N65996) -> (get({Target_N65996, '$class'})):toString(Target_N65996) end)(array:get(Index, Array))),
                case (Index < (array:size(Array) - 1)) of
                    true ->
                    (get({StringBuffer, '$class'})):append(StringBuffer, get({'CommonSeps':getInstance(), 'SPACE'}));
                    false -> ok
                end
            end, lists:seq(0, array:size(Array) - 1)),
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putOE(get({CommonStrings, 'EXCEPTION'}), "DatabaseEncoder", "decode", E),
            throw({'$return', get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

decode(Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
        try
            Tokenizer = 'Tokenizer':new(get({'CommonSeps':getInstance(), 'SPACE'})),
            Vector = (get({Tokenizer, '$class'})):getTokensFromString(Tokenizer, Value, 'BasicArrayListD':new()),
            Size = (get({Vector, '$class'})):size(Vector),
            Decode = array:new(Size, {default, 0}),
            put({local, byteOfData}, undefined),
            lists:foreach(fun(Index) ->
                put({local, byteOfData}, array:get(Index, get({Vector, objectArray}))),
                array:set(Index, 'Byte':parseByte(get({local, byteOfData})), Decode)
            end, lists:seq(0, Size - 1)),
            throw({'$return', Decode})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putSE(get({CommonStrings, 'EXCEPTION'}), "DatabaseEncoder", "decode", E),
            throw({'$return', get({'NullUtil':getInstance(), 'NULL_BYTE_ARRAY'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

