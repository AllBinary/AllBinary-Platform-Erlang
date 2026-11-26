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
% package tags.generic
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.InputOutputTypeData
% import tags.TransformTag
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('GenericViewTag').
-allbinary_package('tags.generic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, output, undefined),
    allbinary_java:init_field(This, file, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'TransformTag':'$init'(This),
    init_fields(This),
        case (fun(Target_N65879) -> (erlang:get({Target_N65879, '$class'})):contains(Target_N65879, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N65938) -> (erlang:get({Target_N65938, '$class'})):putF(Target_N65938, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

setOutput(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, output}, Value),
        (fun(Target_N66058) -> (erlang:get({Target_N66058, '$class'})):put(Target_N66058, erlang:get({'InputOutputTypeData':getInstance(), 'NAME'}), erlang:get({This, output})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setOutput(This, Argument1) ->
    'TransformTag':setOutput(This, Argument1).

setFile(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, file}, Value),
        (fun(Target_N66192) -> (erlang:get({Target_N66192, '$class'})):put(Target_N66192, erlang:get({'InputOutputTypeData':getInstance(), 'FILE'}), erlang:get({This, file})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setFile(This, Argument1) ->
    'TransformTag':setFile(This, Argument1).

