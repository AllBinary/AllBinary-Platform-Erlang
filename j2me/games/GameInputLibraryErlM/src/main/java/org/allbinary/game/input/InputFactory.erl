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
% package org.allbinary.game.input
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings

-module('InputFactory').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, 'KEY_CODE_LABEL'}, "KeyCode: "),
    erlang:put({This, 'DEVICE_ID_LABEL'}, "DeviceId: "),
    erlang:put({This, 'MAX'}, (fun(Target_N66144) -> (erlang:get({Target_N66144, '$class'})):getMin(Target_N66144) end)('SmallIntegerSingletonFactory':getInstance())),
    erlang:put({This, inputIntegerArray}, array:new(erlang:get({This, 'MAX'}), {default, undefined})),
    erlang:put({This, 'NO_INPUT'}, 'Input':new(0, erlang:get({erlang:get({This, commonStrings}), 'UNKNOWN'}))),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('InputFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('InputFactory', instance), 'InputFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('InputFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        Size = array:size(erlang:get({This, inputIntegerArray})),
        lists:foreach(fun(Index) ->
            erlang:put({This, inputIntegerArray}, array:set(Index, erlang:get({This, 'NO_INPUT'}), erlang:get({This, inputIntegerArray})))
        end, lists:seq(0, Size - 1)).

add(This, Id, Input) when is_integer(Id) ->
        erlang:put({This, inputIntegerArray}, array:set(Id, Input, erlang:get({This, inputIntegerArray}))).

getInstanceById(This, Id) when is_integer(Id) ->
        erlang:put({local, ?MODULE, 'N66614', id}, Id),
        try
        case (erlang:get({local, ?MODULE, 'N66614', id}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66614', id}, (-erlang:get({local, ?MODULE, 'N66614', id})));
            false -> ok
        end,
        case (erlang:get({local, ?MODULE, 'N66614', id}) > array:size(erlang:get({This, inputIntegerArray}))) of
            true ->
            (fun(Target_N66723) -> (erlang:get({Target_N66723, '$class'})):putF(Target_N66723, (fun(Target_N66743) -> (erlang:get({Target_N66743, '$class'})):toString(Target_N66743) end)((fun(Target_N66750) -> (erlang:get({Target_N66750, '$class'})):appendint(Target_N66750, erlang:get({local, ?MODULE, 'N66614', id})) end)((fun(Target_N66757) -> (erlang:get({Target_N66757, '$class'})):append(Target_N66757, "Warning id: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'GET_INSTANCE'})) end)(erlang:get({This, logUtil})),
            throw({'$return', erlang:get({This, 'NO_INPUT'})});
            false -> ok
        end,
        array:get(erlang:get({local, ?MODULE, 'N66614', id}), erlang:get({This, inputIntegerArray}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

