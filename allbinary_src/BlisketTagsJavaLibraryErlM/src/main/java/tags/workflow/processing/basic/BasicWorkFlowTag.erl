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
% package tags.workflow.processing.basic
% import javax.servlet.jsp.JspTagException
% import org.allbinary.business.DynamicObjectData
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import tags.StoreWorkFlowTag
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicWorkFlowTag').
-allbinary_package('tags.workflow.processing.basic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['StoreWorkFlowTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('StoreWorkFlowTag', Function, Arguments).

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
    'StoreWorkFlowTag':'$init'(This),
    init_fields(This),
        case (fun(Target_N65889) -> (erlang:get({Target_N65889, '$class'})):contains(Target_N65889, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N65948) -> (erlang:get({Target_N65948, '$class'})):putF(Target_N65948, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (fun(Target_N66048) -> (erlang:get({Target_N66048, '$class'})):contains(Target_N66048, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66107) -> (erlang:get({Target_N66107, '$class'})):putF(Target_N66107, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, tagStrings}), 'DO_START_TAG'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N66174) -> (erlang:get({Target_N66174, '$class'})):put(Target_N66174, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME')), "workflows.template.data.BasicStoreWorkFlow") end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)),
            throw({'$return', 'StoreWorkFlowTag':doStartTag(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('StoreWorkFlowTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

