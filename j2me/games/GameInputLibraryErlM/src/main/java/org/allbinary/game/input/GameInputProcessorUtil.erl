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

-module('GameInputProcessorUtil').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


init(InputProcessorArray) when (is_tuple(InputProcessorArray) orelse InputProcessorArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65580', inputProcessorArray}, InputProcessorArray),
        try
        NoInputProcessor = 'GameInputProcessor':getInstance(),
        Total = erlang:get({'InputFactory':getInstance(), 'MAX'}),
        lists:foreach(fun(Index) ->
            InputProcessorCanBeNull = array:get(Index, erlang:get({local, ?MODULE, 'N65580', inputProcessorArray})),
            case (InputProcessorCanBeNull =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N65580', inputProcessorArray}, array:set(Index, NoInputProcessor, erlang:get({local, ?MODULE, 'N65580', inputProcessorArray})));
                false -> ok
            end
        end, lists:seq(0, Total - 1))
        after
            allbinary_java:publish_array_update(InputProcessorArray, erlang:get({local, ?MODULE, 'N65580', inputProcessorArray})),
            ok end.

