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
% package org.allbinary.logic.visual.transform.info.objectConfig.generator
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicGenerator').
-allbinary_package('org.allbinary.logic.visual.transform.info.objectConfig.generator').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformInfoObjectConfigGenerator']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformInfoObjectConfigGenerator', Function, Arguments).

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
    'TransformInfoObjectConfigGenerator':'$init'(This),
    init_fields(This),
        ok.

process(This, Input) when (is_list(Input) orelse Input =:= undefined) ->
        case (fun(Target_N65818) -> (erlang:get({Target_N65818, '$class'})):contains(Target_N65818, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N65877) -> (erlang:get({Target_N65877, '$class'})):putF(Target_N65877, "Processing", This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Input;
process(This, Argument1) ->
    'TransformInfoObjectConfigGenerator':process(This, Argument1).

