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
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('XmlValidationTransformTag').
-allbinary_package('tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformTag', Function, Arguments).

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
    'TransformTag':'$init'(This),
    init_fields(This),
        ok.

% throws Exception
isValid(This) ->
        try
        try
            HelperClass = erlang:get({(erlang:get({This, '$class'})):getHelper(This), '$class'}),
            Method = 'Class':getMethod(HelperClass, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, (erlang:get({This, '$class'})):getHelper(This), undefined),
            throw({'$return', (erlang:get({Result, '$class'})):booleanValue(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66136) -> (erlang:get({Target_N66136, '$class'})):contains(Target_N66136, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66195) -> (erlang:get({Target_N66195, '$class'})):put(Target_N66195, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            (erlang:get({This, '$class'})):setHelper(This),
            case (erlang:get({This, '$class'})):isValid(This) of
                true ->
                'TransformTag':doStartTag(This),
                throw({'$return', erlang:get({This, 'EVAL_BODY_INCLUDE'})});
                false ->
                'TransformTag':doStartTag(This),
                throw({'$return', erlang:get({This, 'SKIP_BODY'})})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('TransformTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

