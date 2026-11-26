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
% package org.allbinary.graphics.color
% import org.allbinary.logic.string.StringUtil

-module('SmallBasicColorCacheFactory').
-allbinary_package('org.allbinary.graphics.color').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SmallBasicColorCacheFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'SIZE'}, 255),
    erlang:put({This, 'INDEX_TO_COLOR'}, array:new(erlang:get({This, 'SIZE'}), {default, 0})),
    erlang:put({This, 'BASIC_COLOR_ARRAY'}, array:new(erlang:get({This, 'SIZE'}), {default, undefined})),
    erlang:put({This, colorIndex}, 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('SmallBasicColorCacheFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

add(This, BasicDefaultColor) ->
        erlang:put({This, 'BASIC_COLOR_ARRAY'}, array:set(erlang:get({This, colorIndex}), BasicDefaultColor, erlang:get({This, 'BASIC_COLOR_ARRAY'}))),
        erlang:put({This, 'INDEX_TO_COLOR'}, array:set(erlang:get({This, colorIndex}), (erlang:get({BasicDefaultColor, '$class'})):intValue(BasicDefaultColor), erlang:get({This, 'INDEX_TO_COLOR'}))),
        erlang:put({This, colorIndex}, erlang:get({This, colorIndex}) + 1).

getAndOrCreate(This, ColorAsInt) when is_integer(ColorAsInt) ->
        try
        erlang:put({local, ?MODULE, 'N66095', basicColor}, undefined),
        lists:foreach(fun(Index) ->
            case (array:get(Index, erlang:get({This, 'INDEX_TO_COLOR'})) =:= ColorAsInt) of
                true ->
                throw({'$return', array:get(Index, erlang:get({This, 'BASIC_COLOR_ARRAY'}))});
                false -> ok
            end
        end, lists:seq(0, erlang:get({This, 'SIZE'}) - 1)),
        ALPHA_MASK = 16#FF000000,
        erlang:put({local, ?MODULE, 'N66095', basicColor}, (fun(Target_N66338) -> (erlang:get({Target_N66338, '$class'})):createInstanceAN(Target_N66338, (ColorAsInt band ALPHA_MASK), (ColorAsInt band 16#00FFFFFF), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) end)('BasicColorFactory':getInstance())),
        (erlang:get({This, '$class'})):add(This, erlang:get({local, ?MODULE, 'N66095', basicColor})),
        erlang:get({local, ?MODULE, 'N66095', basicColor})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

