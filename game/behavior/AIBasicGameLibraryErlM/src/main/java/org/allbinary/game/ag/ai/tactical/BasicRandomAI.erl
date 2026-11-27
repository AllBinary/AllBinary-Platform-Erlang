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
% import javax.microedition.lcdui.MidpCanvas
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
    erlang:put({This, keyArray}, array:from_list([erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')), erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')), erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')), erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')), erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM7')), erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM9'))])),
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
        case (fun(Target_N66358) -> (erlang:get({Target_N66358, '$class'})):isTime(Target_N66358, erlang:get({'GameTickTimeDelayHelperFactory':getInstance(), startTime})) end)((fun(Target_N66365) -> (erlang:get({Target_N66365, '$class'})):getTimeDelayHelper(Target_N66365) end)(erlang:get({This, inputProbability}))) of
            true ->
            erlang:put({This, i_random}, (fun(Target_N66435) -> (erlang:get({Target_N66435, '$class'})):getAbsoluteNextInt(Target_N66435, (fun(Target_N66455) -> (erlang:get({Target_N66455, '$class'})):getMax(Target_N66455) end)(erlang:get({This, inputProbability}))) end)(erlang:get({This, myRandomFactory}))),
            erlang:put({local, ?MODULE, 'N66347', repeat}, false),
            RepeatLikelyhoodIntegerArray = (fun(Target_N66516) -> (erlang:get({Target_N66516, '$class'})):getRepeatLikelyhoodIntegerArray(Target_N66516) end)(erlang:get({This, inputProbability})),
            case (((erlang:get({This, '$class'})):getLastKey(This) =/= (-1)) andalso ((fun(Target_N66592) -> (erlang:get({Target_N66592, '$class'})):intValue(Target_N66592) end)(array:get((erlang:get({This, '$class'})):getLastKey(This), RepeatLikelyhoodIntegerArray)) >= erlang:get({This, i_random}))) of
                true ->
                erlang:put({local, ?MODULE, 'N66347', repeat}, true);
                false -> ok
            end,
            case (not erlang:get({local, ?MODULE, 'N66347', repeat})) of
                true ->
                LikelyhoodIntegerArray = (fun(Target_N66697) -> (erlang:get({Target_N66697, '$class'})):getLikelyhoodIntegerArray(Target_N66697) end)(erlang:get({This, inputProbability})),
                erlang:put({This, i_random}, (fun(Target_N66760) -> (erlang:get({Target_N66760, '$class'})):getAbsoluteNextInt(Target_N66760, (fun(Target_N66780) -> (erlang:get({Target_N66780, '$class'})):getMax(Target_N66780) end)(erlang:get({This, inputProbability}))) end)(erlang:get({This, myRandomFactory}))),
                Size = array:size(erlang:get({This, keyArray})),
                erlang:put({local, ?MODULE, 'N66347', likelyhoodIntegerKeyArray}, undefined),
                try lists:foreach(fun(Index) ->
                    Key = array:get(Index, erlang:get({This, keyArray})),
                    erlang:put({local, ?MODULE, 'N66347', likelyhoodIntegerKeyArray}, array:get(Key, LikelyhoodIntegerArray)),
                    case ((array:size(LikelyhoodIntegerArray) >= Key) andalso (array:get(0, erlang:get({local, ?MODULE, 'N66347', likelyhoodIntegerKeyArray})) =/= undefined)) of
                        true ->
                        case ((erlang:get({This, i_random}) >= (fun(Target_N67056) -> (erlang:get({Target_N67056, '$class'})):intValue(Target_N67056) end)(array:get(0, erlang:get({local, ?MODULE, 'N66347', likelyhoodIntegerKeyArray})))) andalso (erlang:get({This, i_random}) < (fun(Target_N67096) -> (erlang:get({Target_N67096, '$class'})):intValue(Target_N67096) end)(array:get(1, erlang:get({local, ?MODULE, 'N66347', likelyhoodIntegerKeyArray}))))) of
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
            (fun(Target_N67234) -> (erlang:get({Target_N67234, '$class'})):visit(Target_N67234, This) end)(erlang:get({This, visitor}));
            false -> ok
        end.

