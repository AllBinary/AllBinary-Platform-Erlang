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

-module('TouchButtonsListBuilder').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseTouchInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseTouchInput', Function, Arguments).

init_fields(This) ->
    erlang:put({This, baseTouchInputList}, 'BasicArrayListD':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseTouchInput':'$init'(This),
    init_fields(This).


addList(This, List) ->
        Size = (fun(Target_N65721) -> (erlang:get({Target_N65721, '$class'})):size(Target_N65721) end)(erlang:get({This, baseTouchInputList})),
        erlang:put({local, ?MODULE, 'N65695', baseTouchInput}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65695', baseTouchInput}, (fun(Target_N65805) -> (erlang:get({Target_N65805, '$class'})):get(Target_N65805, Index) end)(erlang:get({This, baseTouchInputList}))),
            (erlang:get({List, '$class'})):addAllList(List, (fun(Target_N65866) -> (erlang:get({Target_N65866, '$class'})):getList(Target_N65866) end)(erlang:get({local, ?MODULE, 'N65695', baseTouchInput})))
        end, lists:seq(0, Size - 1)).

add(This, BaseTouchInput) ->
        (fun(Target_N66006) -> (erlang:get({Target_N66006, '$class'})):add(Target_N66006, BaseTouchInput) end)(erlang:get({This, baseTouchInputList})).

