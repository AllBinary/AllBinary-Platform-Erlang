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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GameInputProcessorComposite').
-allbinary_package('org.allbinary.game.input').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PlayerGameInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlayerGameInput', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, gameInputProcessorInterface, undefined),
    erlang:put({This, 'NAME_LABEL'}, " GameInputProcessorInterface: "),
    ok.


new(Name, GameInputProcessorInterface) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, GameInputProcessorInterface),
    This.

'$init'(This, Name, GameInputProcessorInterface) when (is_list(Name) orelse Name =:= undefined) ->
        'PlayerGameInput':'$init'(This, 'BasicArrayListD':new(), 'BasicArrayListD':new(), (-1)),
        init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, gameInputProcessorInterface}, GameInputProcessorInterface).

update(This) ->
        try
            List = (erlang:get({This, '$class'})):getGameKeyEventList(This),
            (fun(Target_N65990) -> (erlang:get({Target_N65990, '$class'})):onInput(Target_N65990, List) end)(erlang:get({This, gameInputProcessorInterface}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66036) -> (erlang:get({Target_N66036, '$class'})):put(Target_N66036, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'UPDATE'}), E) end)(erlang:get({This, logUtil}))
        end.

toString(This) ->
        (fun(Target_N66211) -> (erlang:get({Target_N66211, '$class'})):toString(Target_N66211) end)((fun(Target_N66218) -> (erlang:get({Target_N66218, '$class'})):append(Target_N66218, erlang:get({This, name})) end)((fun(Target_N66225) -> (erlang:get({Target_N66225, '$class'})):append(Target_N66225, erlang:get({This, 'NAME_LABEL'})) end)((fun(Target_N66232) -> (erlang:get({Target_N66232, '$class'})):append(Target_N66232, 'PlayerGameInput':toString(This)) end)('StringMaker':new())))).

