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
% package org.allbinary.graphics.j2me.workarea.tools
% import org.allbinary.graphics.j2me.StatusFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('ToolFactory').
-allbinary_package('org.allbinary.graphics.j2me.workarea.tools').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ToolFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, selectedTool}, undefined),
    erlang:put({This, tool}, undefined),
    erlang:put({This, 'SELECTED_LABEL'}, "Selected: "),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ToolFactory', instance)).

setSelectedTool(This, Tool) when (is_list(Tool) orelse Tool =:= undefined) ->
        try
            (fun(Target_N66018) -> (erlang:get({Target_N66018, '$class'})):setStatus(Target_N66018, allbinary_java:string_concat([erlang:get({This, 'SELECTED_LABEL'}), Tool])) end)('StatusFactory':getInstance()),
            erlang:put({This, tool}, Tool)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66113) -> (erlang:get({Target_N66113, '$class'})):put(Target_N66113, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "setSelectionTool", E) end)(erlang:get({This, logUtil}))
        end.

getSelectedToolFactory(This) ->
        try
        (fun(Target_N66240) -> (erlang:get({Target_N66240, '$class'})):setStatus(Target_N66240, allbinary_java:string_concat(["Tool In Use: ", erlang:get({This, tool})])) end)('StatusFactory':getInstance()),
        case (erlang:get({This, tool}) =/= undefined) of
            true ->
            erlang:put({This, selectedTool}, (fun(Target_N66347) -> (erlang:get({Target_N66347, '$class'})):getInstance(Target_N66347, erlang:get({This, tool})) end)('GraphicItemFactory':getInstance())),
            (fun(Target_N66390) -> (erlang:get({Target_N66390, '$class'})):putF(Target_N66390, allbinary_java:string_concat(["New Tool: ", erlang:get({This, selectedTool})]), This, "getSelectedToolFactory") end)(erlang:get({This, logUtil})),
            throw({'$return', erlang:get({This, selectedTool})});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

