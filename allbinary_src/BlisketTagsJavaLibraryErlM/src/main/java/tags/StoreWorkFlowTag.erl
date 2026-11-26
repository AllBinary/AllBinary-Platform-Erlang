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
% package tags
% import java.lang.reflect.Method
% import javax.servlet.jsp.JspTagException
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import taghelpers.StoreTagWorkFlowHelperFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreWorkFlowTag').
-allbinary_package('tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HelperTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HelperTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, viewName, undefined),
    allbinary_java:init_field(This, viewFile, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'HelperTag':'$init'(This, 'StoreTagWorkFlowHelperFactory':new()),
        init_fields(This),
        case (fun(Target_N66034) -> (erlang:get({Target_N66034, '$class'})):contains(Target_N66034, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66093) -> (erlang:get({Target_N66093, '$class'})):putF(Target_N66093, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, viewName}, Value),
        (fun(Target_N66213) -> (erlang:get({Target_N66213, '$class'})):put(Target_N66213, erlang:get({'TransformInfoData':getInstance(), 'NAME'}), erlang:get({This, viewName})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This));
setName(This, Argument1) ->
    'HelperTag':setName(This, Argument1).

% throws Exception
process(This) ->
        try
        try
            case (fun(Target_N66327) -> (erlang:get({Target_N66327, '$class'})):contains(Target_N66327, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66386) -> (erlang:get({Target_N66386, '$class'})):putF(Target_N66386, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            HelperClass = erlang:get({(erlang:get({This, '$class'})):getHelper(This), '$class'}),
            Method = 'Class':getMethod(HelperClass, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, (erlang:get({This, '$class'})):getHelper(This), undefined),
            throw({'$return', (erlang:get({Result, '$class'})):intValue(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66671) -> (erlang:get({Target_N66671, '$class'})):contains(Target_N66671, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66730) -> (erlang:get({Target_N66730, '$class'})):put(Target_N66730, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (fun(Target_N66891) -> (erlang:get({Target_N66891, '$class'})):contains(Target_N66891, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66950) -> (erlang:get({Target_N66950, '$class'})):putF(Target_N66950, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (erlang:get({This, '$class'})):setHelper(This),
            throw({'$return', (erlang:get({This, '$class'})):process(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('HelperTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

