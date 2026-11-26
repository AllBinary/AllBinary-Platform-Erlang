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
% package org.allbinary.game.input.mapping
% import javax.microedition.lcdui.Canvas
% import org.allbinary.game.input.GameKey
% import org.allbinary.game.input.GameKeyFactory
% import org.allbinary.game.input.Input
% import org.allbinary.game.input.InputFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('InputToGameKeyMapping').
-allbinary_package('org.allbinary.game.input.mapping').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['InputMapping']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InputMapping', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, gameKeyFactory}, 'GameKeyFactory':getInstance()),
    erlang:put({This, mappedGameKeys}, array:from_list([erlang:get({erlang:get({This, gameKeyFactory}), 'UP'}), erlang:get({erlang:get({This, gameKeyFactory}), 'DOWN'}), erlang:get({erlang:get({This, gameKeyFactory}), 'LEFT'}), erlang:get({erlang:get({This, gameKeyFactory}), 'RIGHT'})])),
    erlang:put({This, platformToGameKeyMapping}, array:new(erlang:get({'InputFactory':getInstance(), 'MAX'}), {default, undefined})),
    erlang:put({This, negativePlatformToGameKeyMapping}, array:new(0, {default, undefined})),
    ok.


getNullInstance() ->
        case (erlang:get(allbinary_java:static_key('InputToGameKeyMapping', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('InputToGameKeyMapping', instance), 'InputToGameKeyMapping':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('InputToGameKeyMapping', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'InputMapping':'$init'(This),
    init_fields(This),
        (fun(Target_N66508) -> (erlang:get({Target_N66508, '$class'})):putF(Target_N66508, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):clear(This).

clear(This) ->
        lists:foreach(fun(Index) ->
            erlang:put({This, platformToGameKeyMapping}, array:set(Index, erlang:get({erlang:get({This, gameKeyFactory}), 'NONE'}), erlang:get({This, platformToGameKeyMapping})))
        end, lists:seq((array:size(erlang:get({This, platformToGameKeyMapping})) - 1), 0, -1)).

removeAll(This) ->
        'InputMapping':removeAll(This),
        (erlang:get({This, '$class'})):clear(This).

addMapping(This, InputToGameKeyMapping) ->
        lists:foreach(fun(Index) ->
            Input = (erlang:get({InputToGameKeyMapping, '$class'})):getInstance(InputToGameKeyMapping, Index),
            case (Input =/= erlang:get({erlang:get({This, gameKeyFactory}), 'NONE'})) of
                true ->
                (erlang:get({This, '$class'})):addAll(This, Input, (erlang:get({InputToGameKeyMapping, '$class'})):getMappedInput(InputToGameKeyMapping, Input));
                false -> ok
            end
        end, lists:seq(((erlang:get({InputToGameKeyMapping, '$class'})):getMaxMappable(InputToGameKeyMapping) - 1), 0, -1)).

addAll(This, Input, List) ->
        lists:foreach(fun(Index) ->
            MappedToInput = array:get(Index, erlang:get({List, objectArray})),
            (erlang:get({This, '$class'})):add(This, Input, MappedToInput)
        end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)).

add(This, Input, MappedToInput) ->
        'InputMapping':add(This, Input, MappedToInput),
        (erlang:get({This, '$class'})):set(This, Input, MappedToInput).

remove(This, Input, MappedToInput) ->
        (fun(Target_N67574) -> (erlang:get({Target_N67574, '$class'})):putF(Target_N67574, (fun(Target_N67594) -> (erlang:get({Target_N67594, '$class'})):toString(Target_N67594) end)((fun(Target_N67601) -> (erlang:get({Target_N67601, '$class'})):append(Target_N67601, (fun(Target_N67718) -> (erlang:get({Target_N67718, '$class'})):toString(Target_N67718, MappedToInput) end)('StringUtil':getInstance())) end)((fun(Target_N67608) -> (erlang:get({Target_N67608, '$class'})):append(Target_N67608, " == ") end)((fun(Target_N67615) -> (erlang:get({Target_N67615, '$class'})):append(Target_N67615, (fun(Target_N67671) -> (erlang:get({Target_N67671, '$class'})):toString(Target_N67671, Input) end)('StringUtil':getInstance())) end)((fun(Target_N67622) -> (erlang:get({Target_N67622, '$class'})):append(Target_N67622, erlang:get({'CommonLabels':getInstance(), 'START_LABEL'})) end)('StringMaker':new()))))), This, "InputToGameKeyMapping::remove") end)(erlang:get({This, logUtil})),
        'InputMapping':remove(This, Input, MappedToInput),
        (erlang:get({This, '$class'})):set(This, Input, erlang:get({erlang:get({This, gameKeyFactory}), 'NONE'})).

set(This, Input, MappedToInput) ->
        Id = (erlang:get({MappedToInput, '$class'})):getId(MappedToInput),
        case ((Id >= 0) andalso (Id < array:size(erlang:get({This, platformToGameKeyMapping})))) of
            true ->
            erlang:put({This, platformToGameKeyMapping}, array:set(Id, Input, erlang:get({This, platformToGameKeyMapping})));
            false -> ok
        end.

getMaxMappable(This) ->
        array:size(erlang:get({This, platformToGameKeyMapping})).

getReverseInstance(This, Id) when is_integer(Id) ->
        List = 'BasicArrayListD':new(),
        InputFactory = 'InputFactory':getInstance(),
        lists:foreach(fun(Index) ->
            case ((fun(Target_N68293) -> (erlang:get({Target_N68293, '$class'})):getId(Target_N68293) end)(array:get(Index, erlang:get({This, platformToGameKeyMapping}))) =:= Id) of
                true ->
                Input = (erlang:get({InputFactory, '$class'})):getInstanceById(InputFactory, Index),
                case (Input =/= undefined) of
                    true ->
                    (erlang:get({List, '$class'})):add(List, Input);
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, array:size(erlang:get({This, platformToGameKeyMapping})) - 1)),
        List;
getReverseInstance(This, Argument1) ->
    'InputMapping':getReverseInstance(This, Argument1).

% throws Exception
initGameKey(This, Canvas, GameKey) ->
        Key = (erlang:get({Canvas, '$class'})):getKeyCode(Canvas, (erlang:get({GameKey, '$class'})):getId(GameKey)),
        case ((Key < 0) andalso ((-Key) < array:size(erlang:get({This, negativePlatformToGameKeyMapping})))) of
            true ->
            erlang:put({This, negativePlatformToGameKeyMapping}, array:set((-Key), GameKey, erlang:get({This, negativePlatformToGameKeyMapping})));
            false ->
            case (Key > 0) of
            true ->
            case (array:get(Key, erlang:get({This, platformToGameKeyMapping})) =:= erlang:get({erlang:get({This, gameKeyFactory}), 'NONE'})) of
                true ->
                erlang:put({This, platformToGameKeyMapping}, array:set(Key, GameKey, erlang:get({This, platformToGameKeyMapping})));
                false -> ok
            end;
            false ->
            'PreLogUtil':putOE((fun(Target_N68757) -> (erlang:get({Target_N68757, '$class'})):toString(Target_N68757) end)((fun(Target_N68764) -> (erlang:get({Target_N68764, '$class'})):appendint(Target_N68764, Key) end)((fun(Target_N68771) -> (erlang:get({Target_N68771, '$class'})):append(Target_N68771, erlang:get({'CommonSeps':getInstance(), 'COLON_SEP'})) end)((fun(Target_N68778) -> (erlang:get({Target_N68778, '$class'})):append(Target_N68778, (erlang:get({GameKey, '$class'})):toString(GameKey)) end)('StringMaker':new())))), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), {'Exception'})
        end
        end.

% throws Exception
getSmallestCanvasGameKeyCode(This, Canvas) ->
        erlang:put({local, ?MODULE, 'N69125', nextKey}, 0),
        erlang:put({local, ?MODULE, 'N69125', smallestKey}, 0),
        erlang:put({local, ?MODULE, 'N69125', index}, array:size(erlang:get({This, mappedGameKeys}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N69125', index}, erlang:get({local, ?MODULE, 'N69125', index}) - 1), erlang:get({local, ?MODULE, 'N69125', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N69125', nextKey}, (erlang:get({Canvas, '$class'})):getKeyCode(Canvas, (fun(Target_N69227) -> (erlang:get({Target_N69227, '$class'})):getId(Target_N69227) end)(array:get(erlang:get({local, ?MODULE, 'N69125', index}), erlang:get({This, mappedGameKeys}))))),
            case (erlang:get({local, ?MODULE, 'N69125', nextKey}) < erlang:get({local, ?MODULE, 'N69125', smallestKey})) of
                true ->
                erlang:put({local, ?MODULE, 'N69125', smallestKey}, erlang:get({local, ?MODULE, 'N69125', nextKey}));
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N69125', smallestKey}).

init(This, Canvas) ->
        try
            erlang:put({local, ?MODULE, 'N69446', negativePlatformToGameKeyMapping}, array:new(0, {default, undefined})),
            erlang:put({local, ?MODULE, 'N69446', smallestKey}, (erlang:get({This, '$class'})):getSmallestCanvasGameKeyCode(This, Canvas)),
            case (erlang:get({local, ?MODULE, 'N69446', smallestKey}) < 0) of
                true ->
                erlang:put({local, ?MODULE, 'N69446', smallestKey}, erlang:get({local, ?MODULE, 'N69446', smallestKey}) - 1),
                case (erlang:get({local, ?MODULE, 'N69446', smallestKey}) < (-256)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69446', smallestKey}, (-256));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N69446', negativePlatformToGameKeyMapping}, array:new((-erlang:get({local, ?MODULE, 'N69446', smallestKey})), {default, undefined})),
                erlang:put({local, ?MODULE, 'N69446', index}, array:size(erlang:get({local, ?MODULE, 'N69446', negativePlatformToGameKeyMapping}))),
                (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N69446', index}, erlang:get({local, ?MODULE, 'N69446', index}) - 1), erlang:get({local, ?MODULE, 'N69446', index}) end >= 0) of true ->
                    erlang:put({local, ?MODULE, 'N69446', negativePlatformToGameKeyMapping}, array:set(erlang:get({local, ?MODULE, 'N69446', index}), erlang:get({erlang:get({This, gameKeyFactory}), 'NONE'}), erlang:get({local, ?MODULE, 'N69446', negativePlatformToGameKeyMapping}))),
                    Loop();
                false -> ok end end)(),
                erlang:put({This, negativePlatformToGameKeyMapping}, erlang:get({local, ?MODULE, 'N69446', negativePlatformToGameKeyMapping}));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N69446', index}, array:size(erlang:get({This, mappedGameKeys}))),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N69446', index}, erlang:get({local, ?MODULE, 'N69446', index}) - 1), erlang:get({local, ?MODULE, 'N69446', index}) end >= 0) of true ->
                (erlang:get({This, '$class'})):initGameKey(This, Canvas, array:get(erlang:get({local, ?MODULE, 'N69446', index}), erlang:get({This, mappedGameKeys}))),
                Loop();
            false -> ok end end)()
        catch _:T when T =/= '$break', T =/= '$continue', (not is_tuple(T) orelse element(1, T) =/= '$return') ->
            (fun(Target_N70000) -> (erlang:get({Target_N70000, '$class'})):put(Target_N70000, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), T) end)(erlang:get({This, logUtil}))
        end.

getInstanceForCanvas(This, Canvas, Id) when is_integer(Id) ->
        try
        case ((Id >= 0) andalso (Id < array:size(erlang:get({This, platformToGameKeyMapping})))) of
            true ->
            throw({'$return', array:get(Id, erlang:get({This, platformToGameKeyMapping}))});
            false ->
            case ((Id < 0) andalso ((-Id) < array:size(erlang:get({This, negativePlatformToGameKeyMapping})))) of
            true ->
            throw({'$return', array:get((-Id), erlang:get({This, negativePlatformToGameKeyMapping}))});
            false ->
            throw({'$return', erlang:get({erlang:get({This, gameKeyFactory}), 'NONE'})})
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstanceForCanvas(This, Argument1, Argument2) ->
    'InputMapping':getInstanceForCanvas(This, Argument1, Argument2).

getInstance(This, Id) when is_integer(Id) ->
        try
        case ((Id >= 0) andalso (Id < array:size(erlang:get({This, platformToGameKeyMapping})))) of
            true ->
            throw({'$return', array:get(Id, erlang:get({This, platformToGameKeyMapping}))});
            false ->
            case ((Id < 0) andalso ((-Id) < array:size(erlang:get({This, negativePlatformToGameKeyMapping})))) of
            true ->
            throw({'$return', array:get((-Id), erlang:get({This, negativePlatformToGameKeyMapping}))});
            false ->
            throw({'$return', erlang:get({erlang:get({This, gameKeyFactory}), 'NONE'})})
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getInstance(This, Argument1) ->
    'InputMapping':getInstance(This, Argument1).

