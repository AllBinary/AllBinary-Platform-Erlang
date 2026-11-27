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
% package org.allbinary.logic.io
% import java.io.DataInputStream
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('LineReader').
-allbinary_package('org.allbinary.logic.io').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, fileName, undefined),
    allbinary_java:init_field(This, string, undefined),
    erlang:put({This, index}, 0),
    allbinary_java:init_field(This, idFile, undefined),
    allbinary_java:init_field(This, idData, undefined),
    ok.


new(FileName) when (is_list(FileName) orelse FileName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, FileName),
    This.

'$init'(This, FileName) when (is_list(FileName) orelse FileName =:= undefined) ->
    init_fields(This),
        try
            erlang:put({local, ?MODULE, 'N65938', bytes}, array:new(100000, {default, 0})),
            erlang:put({This, fileName}, FileName),
            erlang:put({This, idFile}, 'AbFileInputStream':new(FileName)),
            (fun(Target_N66075) -> (erlang:get({Target_N66075, '$class'})):read(Target_N66075, erlang:get({local, ?MODULE, 'N65938', bytes})) end)(erlang:get({This, idFile})),
            erlang:put({This, string}, allbinary_java:to_string(erlang:get({local, ?MODULE, 'N65938', bytes})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66164) -> (erlang:get({Target_N66164, '$class'})):put(Target_N66164, allbinary_java:string_concat(["File: ", FileName]), This, "LineReader", E) end)(erlang:get({This, logUtil})),
            begin
                ok
            end
        end.

hasNext(This) ->
        try
        try
            NextIndex = (fun(Target_N66324) -> (erlang:get({Target_N66324, '$class'})):indexOf(Target_N66324, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'}), erlang:get({This, index})) end)(erlang:get({This, string})),
            case (NextIndex =:= (-1)) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66454) -> (erlang:get({Target_N66454, '$class'})):put(Target_N66454, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "hasNext", E) end)(erlang:get({This, logUtil})),
            begin
                ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
next(This) ->
        try
        try
            NextIndex = (fun(Target_N66598) -> (erlang:get({Target_N66598, '$class'})):indexOf(Target_N66598, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'}), erlang:get({This, index})) end)(erlang:get({This, string})),
            case (NextIndex =:= (-1)) of
                true ->
                erlang:error({'Exception', "next() should have been called first"});
                false -> ok
            end,
            Temp = string:slice(erlang:get({This, string}), erlang:get({This, index}), (NextIndex) - (erlang:get({This, index}))),
            erlang:put({This, index}, (NextIndex + 1)),
            throw({'$return', Temp})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66853) -> (erlang:get({Target_N66853, '$class'})):put(Target_N66853, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "next", E) end)(erlang:get({This, logUtil})),
            begin
                ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

