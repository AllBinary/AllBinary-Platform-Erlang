% 
% AllBinary Open License Version 1 
% Copyright (c) 2007 AllBinary 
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
% package org.allbinary.input.motion.button
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil
% import org.allbinary.logic.communication.log.LogUtil

-module('EndLevelTouchButtonsBuilder').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TouchButtonsListBuilder']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TouchButtonsListBuilder', Function, Arguments).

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
    'TouchButtonsListBuilder':'$init'(This),
    init_fields(This).


getList(This) ->
        try
        try
            (fun(Target_N65778) -> (erlang:get({Target_N65778, '$class'})):putF(Target_N65778, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            List = 'BasicArrayListD':new(),
            (erlang:get({List, '$class'})):addAllList(List, (fun(Target_N65908) -> (erlang:get({Target_N65908, '$class'})):getList(Target_N65908) end)('BasicTouchButtonsBuilder':new())),
            (erlang:get({List, '$class'})):addAllList(List, (fun(Target_N65951) -> (erlang:get({Target_N65951, '$class'})):getList(Target_N65951) end)('BuildingScrollTouchButtonsBuilder':new())),
            (erlang:get({List, '$class'})):addAllList(List, (fun(Target_N65994) -> (erlang:get({Target_N65994, '$class'})):getList(Target_N65994) end)('UpgradeDowngradeTouchButtonsBuilder':new())),
            (erlang:get({This, '$class'})):addList(This, List),
            throw({'$return', List})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66070) -> (erlang:get({Target_N66070, '$class'})):put(Target_N66070, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', (fun(Target_N66145) -> (erlang:get({Target_N66145, '$class'})):getImmutableInstance(Target_N66145) end)('BasicArrayListUtil':getInstance())})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

