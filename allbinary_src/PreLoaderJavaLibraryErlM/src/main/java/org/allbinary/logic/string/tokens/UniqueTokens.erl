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
% import java.util.HashSet
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.regex.replace.Replace
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('UniqueTokens').
-allbinary_package('org.allbinary.logic.string.tokens').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, specialCharacters}, 'BasicArrayListD':new()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (fun(Target_N65840) -> (erlang:get({Target_N65840, '$class'})):add(Target_N65840, "!") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N65870) -> (erlang:get({Target_N65870, '$class'})):add(Target_N65870, "@") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N65900) -> (erlang:get({Target_N65900, '$class'})):add(Target_N65900, erlang:get({'CommonPhoneStrings':getInstance(), 'POUND'})) end)(erlang:get({This, specialCharacters})),
        (fun(Target_N65950) -> (erlang:get({Target_N65950, '$class'})):add(Target_N65950, "$") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N65980) -> (erlang:get({Target_N65980, '$class'})):add(Target_N65980, "%") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66010) -> (erlang:get({Target_N66010, '$class'})):add(Target_N66010, "^") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66040) -> (erlang:get({Target_N66040, '$class'})):add(Target_N66040, erlang:get({'CommonSeps':getInstance(), 'AMPERSAND'})) end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66090) -> (erlang:get({Target_N66090, '$class'})):add(Target_N66090, erlang:get({'CommonPhoneStrings':getInstance(), 'STAR'})) end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66140) -> (erlang:get({Target_N66140, '$class'})):add(Target_N66140, "(") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66170) -> (erlang:get({Target_N66170, '$class'})):add(Target_N66170, ")") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66200) -> (erlang:get({Target_N66200, '$class'})):add(Target_N66200, "-") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66230) -> (erlang:get({Target_N66230, '$class'})):add(Target_N66230, "_") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66260) -> (erlang:get({Target_N66260, '$class'})):add(Target_N66260, "+") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66290) -> (erlang:get({Target_N66290, '$class'})):add(Target_N66290, "=") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66320) -> (erlang:get({Target_N66320, '$class'})):add(Target_N66320, "\\") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66350) -> (erlang:get({Target_N66350, '$class'})):add(Target_N66350, "|") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66380) -> (erlang:get({Target_N66380, '$class'})):add(Target_N66380, erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})) end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66430) -> (erlang:get({Target_N66430, '$class'})):add(Target_N66430, ",") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66460) -> (erlang:get({Target_N66460, '$class'})):add(Target_N66460, "<") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66490) -> (erlang:get({Target_N66490, '$class'})):add(Target_N66490, ">") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66520) -> (erlang:get({Target_N66520, '$class'})):add(Target_N66520, "?") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66550) -> (erlang:get({Target_N66550, '$class'})):add(Target_N66550, "/") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66580) -> (erlang:get({Target_N66580, '$class'})):add(Target_N66580, "~") end)(erlang:get({This, specialCharacters})),
        (fun(Target_N66610) -> (erlang:get({Target_N66610, '$class'})):add(Target_N66610, "`") end)(erlang:get({This, specialCharacters})).

% throws Exception
getWhithoutDashesAndSkipNumberOnlyTokens(This, StringVector) ->
        try
        try
            HashSet = 'HashSet':new(),
            erlang:put({local, ?MODULE, 'N66651', index}, 0),
            CommonSeps = 'CommonSeps':getInstance(),
            (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66651', index}) < (erlang:get({StringVector, '$class'})):size(StringVector)) of true ->
                Keywords = (erlang:get({StringVector, '$class'})):get(StringVector, erlang:get({local, ?MODULE, 'N66651', index})),
                Tokenizer = 'Tokenizer':new(erlang:get({CommonSeps, 'COMMA'})),
                KeywordVector = (erlang:get({Tokenizer, '$class'})):getTokensFromString(Tokenizer, Keywords, 'BasicArrayListD':new()),
                lists:foreach(fun(ForIndex) ->
                    erlang:put({local, ?MODULE, 'N66651', cleanString}, (erlang:get({KeywordVector, '$class'})):get(KeywordVector, ForIndex)),
                    erlang:put({local, ?MODULE, 'N66651', cleanString}, string:trim(erlang:get({local, ?MODULE, 'N66651', cleanString}))),
                    case (allbinary_java:index_of(erlang:get({local, ?MODULE, 'N66651', cleanString}), $-) =/= (-1)) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66651', cleanString}, (fun(Target_N67136) -> (erlang:get({Target_N67136, '$class'})):all(Target_N67136, erlang:get({local, ?MODULE, 'N66651', cleanString})) end)('Replace':new("-", erlang:get({CommonSeps, 'SPACE'}))));
                        false -> ok
                    end,
                    (erlang:get({HashSet, '$class'})):add(HashSet, erlang:get({local, ?MODULE, 'N66651', cleanString})),
                    case (allbinary_java:index_of(erlang:get({local, ?MODULE, 'N66651', cleanString}), $\s) =/= (-1)) of
                        true ->
                        SpaceTokenizer = 'Tokenizer':new(erlang:get({CommonSeps, 'SPACE'})),
                        SubKeywordVector = (erlang:get({SpaceTokenizer, '$class'})):getTokensFromString(SpaceTokenizer, erlang:get({local, ?MODULE, 'N66651', cleanString}), 'BasicArrayListD':new()),
                        lists:foreach(fun(SpaceIndex) ->
                            SubCleanString = (erlang:get({SubKeywordVector, '$class'})):get(SubKeywordVector, SpaceIndex),
                            case ((not (erlang:get({This, '$class'})):isSpecialCharacter(This, SubCleanString)) andalso (not (erlang:get({This, '$class'})):numberOnly(This, SubCleanString))) of
                                true ->
                                (erlang:get({HashSet, '$class'})):add(HashSet, SubCleanString);
                                false -> ok
                            end
                        end, lists:seq(0, (erlang:get({SubKeywordVector, '$class'})):size(SubKeywordVector) - 1));
                        false -> ok
                    end
                end, lists:seq(0, (erlang:get({KeywordVector, '$class'})):size(KeywordVector) - 1)),
                erlang:put({local, ?MODULE, 'N66651', index}, erlang:get({local, ?MODULE, 'N66651', index}) + 1),
                Loop();
            false -> ok end end)(),
            throw({'$return', HashSet})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

numberOnly(This, SubCleaningString) when (is_list(SubCleaningString) orelse SubCleaningString =:= undefined) ->
        try
        try
            list_to_integer(SubCleaningString),
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isSpecialCharacter(This, SubCleaningString) when (is_list(SubCleaningString) orelse SubCleaningString =:= undefined) ->
        try
        lists:foreach(fun(Index) ->
            case ((erlang:get({SubCleaningString, '$class'})):compareTo(SubCleaningString, (fun(Target_N68058) -> (erlang:get({Target_N68058, '$class'})):get(Target_N68058, Index) end)(erlang:get({This, specialCharacters}))) =:= 0) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(0, (fun(Target_N68127) -> (erlang:get({Target_N68127, '$class'})):size(Target_N68127) end)(erlang:get({This, specialCharacters})) - 1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

