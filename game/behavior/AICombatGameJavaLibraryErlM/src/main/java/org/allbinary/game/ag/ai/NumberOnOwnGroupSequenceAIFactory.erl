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
% package org.allbinary.game.ag.ai
% import org.allbinary.ai.ArtificialIntelligenceInterface
% import org.allbinary.game.input.GameInput
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('NumberOnOwnGroupSequenceAIFactory').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


% throws Exception
getInstance(This, Hashtable, ArtificialIntelligenceInterface, OwnerLayerInterface, GameInput) when (is_tuple(ArtificialIntelligenceInterface) orelse ArtificialIntelligenceInterface =:= undefined) ->
        IntegerArray = erlang:get({'NumberInSameGroupSequence':getInstance(), 'NUMBER_ON_SAME_TEAM_SEQUENCE'}),
        List = 'BasicArrayListD':new(),
        try lists:foreach(fun(Index) ->
            IntegerCanBeNull = (erlang:get({Hashtable, '$class'})):get(Hashtable, array:get(Index, IntegerArray)),
            case (IntegerCanBeNull =:= undefined) of
                true ->
                throw('$break');
                false -> ok
            end,
            (erlang:get({List, '$class'})):add(List, IntegerCanBeNull)
        end, lists:seq(0, array:size(IntegerArray) - 1)) catch throw:'$break' -> ok end,
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Total AI Properties: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({List, '$class'})):size(List)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " == Total AI: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:size(ArtificialIntelligenceInterface)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " + 1"),
        CommonStrings = 'CommonStrings':getInstance(),
        (fun(Target_N66479) -> (erlang:get({Target_N66479, '$class'})):putF(Target_N66479, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
        case ((array:size(ArtificialIntelligenceInterface) - 1) > (erlang:get({List, '$class'})):size(List)) of
            true ->
            erlang:error({'Exception', "Not enough AI properties."});
            false -> ok
        end,
        case ((array:size(ArtificialIntelligenceInterface) - 1) < (erlang:get({List, '$class'})):size(List)) of
            true ->
            erlang:error({'Exception', "Too Many AI properties."});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N65883', numberOnSameTeam}, array:new((erlang:get({List, '$class'})):size(List), {default, undefined})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65883', numberOnSameTeam}, array:set(Index, array:get(Index, erlang:get({List, objectArray})), erlang:get({local, ?MODULE, 'N65883', numberOnSameTeam})))
        end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N65883', numberOnSameTeam})) - 1)),
        'NumberOnOwnGroupSequenceAI':new(erlang:get({local, ?MODULE, 'N65883', numberOnSameTeam}), ArtificialIntelligenceInterface, OwnerLayerInterface, GameInput).

