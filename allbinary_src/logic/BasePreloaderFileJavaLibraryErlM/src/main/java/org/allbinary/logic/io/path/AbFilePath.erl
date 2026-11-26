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
% package org.allbinary.logic.io.path
% import org.allbinary.logic.string.StringUtil

-module('AbFilePath').
-allbinary_package('org.allbinary.logic.io.path').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbPath']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbPath', Function, Arguments).

init_fields(This) ->
    ok.


new(APath) when (is_list(APath) orelse APath =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, APath),
    This.

'$init'(This, APath) when (is_list(APath) orelse APath =:= undefined) ->
        'AbPath':'$init'(This, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        init_fields(This),
        PathData = 'AbPathData':getInstance(),
        AbPathUtil = 'PathUtil':getInstance(),
        erlang:put({This, schema}, (erlang:get({This, '$class'})):getSchema(This, APath)),
        (erlang:get({This, '$class'})):setName(This, (erlang:get({PathData, '$class'})):getNameFromPath(PathData, APath)),
        (erlang:get({This, '$class'})):setPath(This, (erlang:get({AbPathUtil, '$class'})):adjust(AbPathUtil, (erlang:get({This, '$class'})):getPathFromPath(This, (fun(Target_N65924) -> (erlang:get({Target_N65924, '$class'})):toString(Target_N65924) end)((erlang:get({AbPathUtil, '$class'})):removeNameFromPath(AbPathUtil, APath))))).

