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
% package org.allbinary.game.ag.ai.tactical
% import javax.microedition.lcdui.Canvas
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.game.ag.ai.InputProbability
% import org.allbinary.game.input.GameInput
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.util.visitor.Visitor
% import org.allbinary.time.GameTickTimeDelayHelperFactory

-module('BasicRandomAI').
-allbinary_package('org.allbinary.game.ag.ai.tactical').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicAI', Function, Arguments).

init_fields(This) ->
    erlang:put({This, i_random}, 0),
    allbinary_java:init_field(This, inputProbability, undefined),
    allbinary_java:init_field(This, visitor, undefined),
    erlang:put({This, keyArray}, array:from_list([erlang:get(allbinary_java:static_key('Canvas', 'UP')), erlang:get(allbinary_java:static_key('Canvas', 'DOWN')), erlang:get(allbinary_java:static_key('Canvas', 'LEFT')), erlang:get(allbinary_java:static_key('Canvas', 'RIGHT')), erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM1')), erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM7')), erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM9'))])),
    erlang:put({This, myRandomFactory}, 'MyRandomFactory':getInstance()),
    ok.


new(OwnerLayerInterface, GameInput, InputProbability, Visitor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerLayerInterface, GameInput, InputProbability, Visitor),
    This.

'$init'(This, OwnerLayerInterface, GameInput, InputProbability, Visitor) ->
        'BasicAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This),
        erlang:put({This, inputProbability}, InputProbability),
        erlang:put({This, visitor}, Visitor).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        case (fun(Target_N66350) -> (erlang:get({Target_N66350, '$class'})):isTime(Target_N66350, erlang:get({'GameTickTimeDelayHelperFactory':getInstance(), startTime})) end)((fun(Target_N66357) -> (erlang:get({Target_N66357, '$class'})):getTimeDelayHelper(Target_N66357) end)(erlang:get({This, inputProbability}))) of
            true ->
            erlang:put({This, i_random}, (fun(Target_N66427) -> (erlang:get({Target_N66427, '$class'})):getAbsoluteNextInt(Target_N66427, (fun(Target_N66447) -> (erlang:get({Target_N66447, '$class'})):getMax(Target_N66447) end)(erlang:get({This, inputProbability}))) end)(erlang:get({This, myRandomFactory}))),
            erlang:put({local, ?MODULE, 'N66339', repeat}, false),
            RepeatLikelyhoodIntegerArray = (fun(Target_N66508) -> (erlang:get({Target_N66508, '$class'})):getRepeatLikelyhoodIntegerArray(Target_N66508) end)(erlang:get({This, inputProbability})),
            case (((erlang:get({This, '$class'})):getLastKey(This) =/= (-1)) andalso ((fun(Target_N66584) -> (erlang:get({Target_N66584, '$class'})):intValue(Target_N66584) end)(array:get((erlang:get({This, '$class'})):getLastKey(This), RepeatLikelyhoodIntegerArray)) >= erlang:get({This, i_random}))) of
                true ->
                erlang:put({local, ?MODULE, 'N66339', repeat}, true);
                false -> ok
            end,
            case (not erlang:get({local, ?MODULE, 'N66339', repeat})) of
                true ->
                LikelyhoodIntegerArray = (fun(Target_N66689) -> (erlang:get({Target_N66689, '$class'})):getLikelyhoodIntegerArray(Target_N66689) end)(erlang:get({This, inputProbability})),
                erlang:put({This, i_random}, (fun(Target_N66752) -> (erlang:get({Target_N66752, '$class'})):getAbsoluteNextInt(Target_N66752, (fun(Target_N66772) -> (erlang:get({Target_N66772, '$class'})):getMax(Target_N66772) end)(erlang:get({This, inputProbability}))) end)(erlang:get({This, myRandomFactory}))),
                Size = array:size(erlang:get({This, keyArray})),
                erlang:put({local, ?MODULE, 'N66339', likelyhoodIntegerKeyArray}, undefined),
                try lists:foreach(fun(Index) ->
                    Key = array:get(Index, erlang:get({This, keyArray})),
                    erlang:put({local, ?MODULE, 'N66339', likelyhoodIntegerKeyArray}, array:get(Key, LikelyhoodIntegerArray)),
                    case ((array:size(LikelyhoodIntegerArray) >= Key) andalso (array:get(0, erlang:get({local, ?MODULE, 'N66339', likelyhoodIntegerKeyArray})) =/= undefined)) of
                        true ->
                        case ((erlang:get({This, i_random}) >= (fun(Target_N67048) -> (erlang:get({Target_N67048, '$class'})):intValue(Target_N67048) end)(array:get(0, erlang:get({local, ?MODULE, 'N66339', likelyhoodIntegerKeyArray})))) andalso (erlang:get({This, i_random}) < (fun(Target_N67088) -> (erlang:get({Target_N67088, '$class'})):intValue(Target_N67088) end)(array:get(1, erlang:get({local, ?MODULE, 'N66339', likelyhoodIntegerKeyArray}))))) of
                            true ->
                            (erlang:get({This, '$class'})):setLastKey(This, Key),
                            throw('$break');
                            false -> ok
                        end;
                        false -> ok
                    end
                end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end;
                false -> ok
            end,
            (fun(Target_N67226) -> (erlang:get({Target_N67226, '$class'})):visit(Target_N67226, This) end)(erlang:get({This, visitor}));
            false -> ok
        end.

