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
% package org.allbinary.game.paint.help
% import org.allbinary.game.input.GameKey
% import org.allbinary.game.input.GameKeyFactory
% import org.allbinary.game.input.Input
% import org.allbinary.game.input.PlatformInputMappingFactory
% import org.allbinary.game.input.mapping.GameInputMapping
% import org.allbinary.game.input.mapping.PersistentInputMapping
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList

-module('BasicInputMappingHelpPaintable').
-allbinary_package('org.allbinary.game.paint.help').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HelpPaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HelpPaintable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, gameInputMappingArray, undefined),
    erlang:put({This, 'NONE'}, erlang:get({'GameKeyFactory':getInstance(), 'NONE'})),
    ok.


new(GameInputMappingArray, BasicColor) when (is_tuple(GameInputMappingArray) orelse GameInputMappingArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameInputMappingArray, BasicColor),
    This.

'$init'(This, GameInputMappingArray, BasicColor) when (is_tuple(GameInputMappingArray) orelse GameInputMappingArray =:= undefined) ->
        'HelpPaintable':'$init'(This, "Help Screen", erlang:get({'BasicColorFactory':getInstance(), 'BLACK'}), BasicColor),
        init_fields(This),
        erlang:put({This, gameInputMappingArray}, GameInputMappingArray),
        (erlang:get({This, '$class'})):update(This, erlang:get({This, 'NONE'}), erlang:get({This, 'NONE'})).

update(This, SelectedGameKey, SelectedInput) ->
        GameKeyMapping = (fun(Target_N66238) -> (erlang:get({Target_N66238, '$class'})):getPersistentInputMappingInstance(Target_N66238) end)('PlatformInputMappingFactory':getInstance()),
        EQUAL = " = ",
        StringMaker = 'StringMaker':new(),
        Size = array:size(erlang:get({This, gameInputMappingArray})),
        erlang:put({local, ?MODULE, 'N66212', keyInfo}, array:new(Size, {default, undefined})),
        erlang:put({local, ?MODULE, 'N66212', gameInputMapping}, undefined),
        erlang:put({local, ?MODULE, 'N66212', gameKey}, undefined),
        erlang:put({local, ?MODULE, 'N66212', list}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66212', gameInputMapping}, array:get(Index, erlang:get({This, gameInputMappingArray}))),
            erlang:put({local, ?MODULE, 'N66212', gameKey}, (fun(Target_N66621) -> (erlang:get({Target_N66621, '$class'})):getGameKey(Target_N66621) end)(erlang:get({local, ?MODULE, 'N66212', gameInputMapping}))),
            erlang:put({local, ?MODULE, 'N66212', list}, (fun(Target_N66654) -> (erlang:get({Target_N66654, '$class'})):getMappedInput(Target_N66654, erlang:get({local, ?MODULE, 'N66212', gameKey})) end)((erlang:get({GameKeyMapping, '$class'})):getInputMapping(GameKeyMapping))),
            (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
            erlang:put({local, ?MODULE, 'N66212', keyInfo}, array:set(Index, (fun(Target_N66761) -> (erlang:get({Target_N66761, '$class'})):toString(Target_N66761) end)((fun(Target_N66768) -> (erlang:get({Target_N66768, '$class'})):append(Target_N66768, (erlang:get({This, '$class'})):get(This, erlang:get({local, ?MODULE, 'N66212', list}))) end)((fun(Target_N66775) -> (erlang:get({Target_N66775, '$class'})):append(Target_N66775, EQUAL) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, (fun(Target_N66799) -> (erlang:get({Target_N66799, '$class'})):getName(Target_N66799) end)(erlang:get({local, ?MODULE, 'N66212', gameInputMapping})))))), erlang:get({local, ?MODULE, 'N66212', keyInfo})))
        end, lists:seq(0, Size - 1)),
        'HelpPaintable':setInputInfoP(This, erlang:get({local, ?MODULE, 'N66212', keyInfo})).

get(This, KeyList) ->
        CommonSeps = 'CommonSeps':getInstance(),
        StringBuffer = 'StringMaker':new(),
        AND = "and ",
        erlang:put({local, ?MODULE, 'N67018', key}, undefined),
        Size = (erlang:get({KeyList, '$class'})):size(KeyList),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67018', key}, array:get(Index, erlang:get({KeyList, objectArray}))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67318) -> (erlang:get({Target_N67318, '$class'})):getName(Target_N67318) end)(erlang:get({local, ?MODULE, 'N67018', key}))),
            case ((Index + 1) < (erlang:get({KeyList, '$class'})):size(KeyList)) of
                true ->
                case ((erlang:get({KeyList, '$class'})):size(KeyList) =:= 2) of
                    true ->
                    (fun(Target_N67595) -> (erlang:get({Target_N67595, '$class'})):append(Target_N67595, AND) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})));
                    false ->
                    case ((Index + 2) =:= (erlang:get({KeyList, '$class'})):size(KeyList)) of
                        true ->
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COMMA_SEP'})),
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, AND);
                        false ->
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COMMA_SEP'}))
                    end
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

