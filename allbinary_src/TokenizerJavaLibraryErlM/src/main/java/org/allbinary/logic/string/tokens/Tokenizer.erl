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
% package org.allbinary.logic.string.tokens
% import org.allbinary.TsUtil
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('Tokenizer').
-allbinary_package('org.allbinary.logic.string.tokens').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, sep, undefined),
    erlang:put({This, endSep}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    ok.


new(Sep) when (is_list(Sep) orelse Sep =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Sep),
    This.

'$init'(This, Sep) when (is_list(Sep) orelse Sep =:= undefined) ->
    init_fields(This),
        case ((fun(Target_N65837) -> (erlang:get({Target_N65837, '$class'})):compareTo(Target_N65837, Sep, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) end)('TsUtil':getInstance()) =:= 0) of
            true ->
            erlang:error({'Exception', "Sep provided is not valid"});
            false -> ok
        end,
        erlang:put({This, sep}, Sep).

setSep(This, Sep) when (is_list(Sep) orelse Sep =:= undefined) ->
        erlang:put({This, sep}, Sep).

setEndSep(This, EndSep) when (is_list(EndSep) orelse EndSep =:= undefined) ->
        erlang:put({This, endSep}, EndSep).

getInsideSep(This, String) when (is_list(String) orelse String =:= undefined) ->
        TokenList = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N66155', index}, 0),
        Size = string:length(String),
        try (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66155', index}) < Size) of true ->
            erlang:put({local, ?MODULE, 'N66155', index}, (erlang:get({String, '$class'})):indexOf(String, erlang:get({This, sep}), erlang:get({local, ?MODULE, 'N66155', index}))),
            case (erlang:get({local, ?MODULE, 'N66155', index}) =/= (-1)) of
                true ->
                End = (erlang:get({String, '$class'})):indexOf(String, erlang:get({This, endSep}), (erlang:get({local, ?MODULE, 'N66155', index}) + string:length(erlang:get({This, sep})))),
                case (End =/= (-1)) of
                    true ->
                    (erlang:get({TokenList, '$class'})):add(TokenList, string:slice(String, (erlang:get({local, ?MODULE, 'N66155', index}) + string:length(erlang:get({This, sep}))), ((End - ((string:length(erlang:get({This, endSep})) - 1)))) - ((erlang:get({local, ?MODULE, 'N66155', index}) + string:length(erlang:get({This, sep})))))),
                    erlang:put({local, ?MODULE, 'N66155', index}, (End + string:length(erlang:get({This, endSep}))));
                    false ->
                    ok
                end;
                false ->
                throw('$break')
            end,
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        TokenList.

getTokensFromString(This, String, TokenVector) when (is_list(String) orelse String =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66757', index}, 0),
        erlang:put({local, ?MODULE, 'N66757', 'end'}, 0),
        try (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66757', index}) < string:length(String)) of true ->
            erlang:put({local, ?MODULE, 'N66757', 'end'}, (erlang:get({String, '$class'})):indexOf(String, erlang:get({This, sep}), erlang:get({local, ?MODULE, 'N66757', index}))),
            case (erlang:get({local, ?MODULE, 'N66757', 'end'}) =/= (-1)) of
                true ->
                (erlang:get({TokenVector, '$class'})):add(TokenVector, string:slice(String, erlang:get({local, ?MODULE, 'N66757', index}), (erlang:get({local, ?MODULE, 'N66757', 'end'})) - (erlang:get({local, ?MODULE, 'N66757', index})))),
                erlang:put({local, ?MODULE, 'N66757', index}, (erlang:get({local, ?MODULE, 'N66757', 'end'}) + string:length(erlang:get({This, sep}))));
                false ->
                (erlang:get({TokenVector, '$class'})):add(TokenVector, string:slice(String, erlang:get({local, ?MODULE, 'N66757', index}), (string:length(String)) - (erlang:get({local, ?MODULE, 'N66757', index})))),
                throw('$break')
            end,
            Loop();
        false -> ok end end)() catch throw:'$break' -> ok end,
        TokenVector.

getTokens(This, StringVector) ->
        TokenHashtable = (fun(Target_N67228) -> (erlang:get({Target_N67228, '$class'})):createHashtable(Target_N67228) end)('StdUtil':getInstance()),
        erlang:put({local, ?MODULE, 'N67209', string}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        erlang:put({local, ?MODULE, 'N67209', 'end'}, 0),
        Size = (erlang:get({StringVector, '$class'})):size(StringVector),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67209', string}, array:get(Index, erlang:get({StringVector, objectArray}))),
            erlang:put({local, ?MODULE, 'N67209', 'end'}, allbinary_java:index_of(erlang:get({local, ?MODULE, 'N67209', string}), erlang:get({This, sep}))),
            case (erlang:get({local, ?MODULE, 'N67209', 'end'}) >= 0) of
                true ->
                (erlang:get({TokenHashtable, '$class'})):put(TokenHashtable, string:slice(erlang:get({local, ?MODULE, 'N67209', string}), 0, (erlang:get({local, ?MODULE, 'N67209', 'end'})) - (0)), string:slice(erlang:get({local, ?MODULE, 'N67209', string}), (erlang:get({local, ?MODULE, 'N67209', 'end'}) + 1), (string:length(erlang:get({local, ?MODULE, 'N67209', string}))) - ((erlang:get({local, ?MODULE, 'N67209', 'end'}) + 1))));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        TokenHashtable.

