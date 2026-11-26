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
% package org.allbinary.util
% import jsinterop.annotations.JsType
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsConstructor
% import jsinterop.annotations.JsProperty

-module('CircularIndexUtil').
-allbinary_package('org.allbinary.util').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_CIRCULAR_INDEX_UTIL'}, 'CircularIndexUtil':new(0, 0)),
    ok.

init_fields(This) ->
    erlang:put({This, index}, 0),
    erlang:put({This, lastIndex}, 0),
    erlang:put({This, size}, 0),
    ok.


new(Index, Size) when is_integer(Index), is_integer(Size) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Index, Size),
    This.

'$init'(This, Index, Size) when is_integer(Index), is_integer(Size) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setSize(This, Size),
        (erlang:get({This, '$class'})):setIndex(This, Index).

next(This) ->
        case (erlang:get({This, index}) >= erlang:get({This, lastIndex})) of
            true ->
            erlang:put({This, index}, 0);
            false ->
            erlang:put({This, index}, erlang:get({This, index}) + 1)
        end,
        erlang:get({This, index}).

previous(This) ->
        case (erlang:get({This, index}) < 1) of
            true ->
            erlang:put({This, index}, erlang:get({This, lastIndex}));
            false ->
            erlang:put({This, index}, erlang:get({This, index}) - 1)
        end,
        erlang:get({This, index}).

setIndex(This, Index) when is_integer(Index) ->
        try
        case (Index > erlang:get({This, lastIndex})) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        erlang:put({This, index}, Index)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getIndex(This) ->
        erlang:get({This, index}).

createInstance(Max) when is_integer(Max) ->
        'CircularIndexUtil':new(0, Max).

createInstanceAt(Index, Max) when is_integer(Index), is_integer(Max) ->
        'CircularIndexUtil':new(Index, Max).

setSize(This, Size) when is_integer(Size) ->
        erlang:put({This, size}, Size),
        erlang:put({This, lastIndex}, (Size - 1)),
        erlang:put({This, index}, 0).

getSize(This) ->
        erlang:get({This, size}).

toString(This) ->
        (fun(Target_N66850) -> (erlang:get({Target_N66850, '$class'})):toString(Target_N66850) end)((fun(Target_N66857) -> (erlang:get({Target_N66857, '$class'})):appendint(Target_N66857, erlang:get({This, size})) end)((fun(Target_N66864) -> (erlang:get({Target_N66864, '$class'})):append(Target_N66864, "size: ") end)((fun(Target_N66871) -> (erlang:get({Target_N66871, '$class'})):appendint(Target_N66871, erlang:get({This, lastIndex})) end)((fun(Target_N66878) -> (erlang:get({Target_N66878, '$class'})):append(Target_N66878, "lastIndex: ") end)((fun(Target_N66885) -> (erlang:get({Target_N66885, '$class'})):appendint(Target_N66885, erlang:get({This, index})) end)((fun(Target_N66892) -> (erlang:get({Target_N66892, '$class'})):append(Target_N66892, erlang:get({'CommonLabels':getInstance(), 'INDEX_LABEL'})) end)('StringMaker':new()))))))).

