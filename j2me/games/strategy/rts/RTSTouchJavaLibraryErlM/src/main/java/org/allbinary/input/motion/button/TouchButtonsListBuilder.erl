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
    put({This, baseTouchInputList}, 'BasicArrayListD':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseTouchInput':'$init'(This),
    init_fields(This).


addList(This, List) ->
        Size = (get({get({This, baseTouchInputList}), '$class'})):size(get({This, baseTouchInputList})),
        put({local, baseTouchInput}, undefined),
        lists:foreach(fun(Index) ->
            put({local, baseTouchInput}, (get({get({This, baseTouchInputList}), '$class'})):get(get({This, baseTouchInputList}), Index)),
            (get({List, '$class'})):addAllList(List, (get({get({local, baseTouchInput}), '$class'})):getList(get({local, baseTouchInput})))
        end, lists:seq(0, Size - 1)).

add(This, BaseTouchInput) ->
        (get({get({This, baseTouchInputList}), '$class'})):add(get({This, baseTouchInputList}), BaseTouchInput).

