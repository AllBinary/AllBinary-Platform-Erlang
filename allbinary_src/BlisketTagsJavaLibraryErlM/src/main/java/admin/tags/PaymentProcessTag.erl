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
% package admin.tags
% import java.lang.reflect.Method
% import javax.servlet.jsp.JspTagException
% import admin.taghelpers.PaymentProcessHelperFactory
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import tags.StoreValidationTransformTag
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentProcessTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['StoreValidationTransformTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('StoreValidationTransformTag', Function, Arguments).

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
    'StoreValidationTransformTag':'$init'(This),
    init_fields(This),
        ok.

% throws LicensingException, Exception
process(This) ->
        try
        try
            AnyType = (fun(Target_N65994) -> (erlang:get({Target_N65994, '$class'})):getInstance(Target_N65994, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)('PaymentProcessHelperFactory':new()),
            HelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66259) -> (erlang:get({Target_N66259, '$class'})):contains(Target_N66259, erlang:get({'LogConfigTypeFactory':getInstance(), 'LICENSINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66318) -> (erlang:get({Target_N66318, '$class'})):put(Target_N66318, "LicensingException", This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case ((((fun(Target_N66661) -> (erlang:get({Target_N66661, '$class'})):compareTo(Target_N66661, erlang:get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEORDEREVALBODYONERROR'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) orelse ((fun(Target_N66708) -> (erlang:get({Target_N66708, '$class'})):compareTo(Target_N66708, erlang:get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEORDERANDEVALBODY'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0)) orelse ((fun(Target_N66756) -> (erlang:get({Target_N66756, '$class'})):compareTo(Target_N66756, erlang:get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEFORMEVALBODYONERROR'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0)) of
                true ->
                (fun(Target_N66842) -> (erlang:get({Target_N66842, '$class'})):print(Target_N66842, allbinary_java:string_concat([(erlang:get({This, '$class'})):process(This), "<br />"])) end)((fun(Target_N66849) -> (erlang:get({Target_N66849, '$class'})):getOut(Target_N66849) end)(erlang:get({This, pageContext}))),
                case ((fun(Target_N66900) -> (erlang:get({Target_N66900, '$class'})):compareTo(Target_N66900, erlang:get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEORDEREVALBODYONERROR'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    throw({'$return', erlang:get({This, 'SKIP_BODY'})});
                    false ->
                    throw({'$return', erlang:get({This, 'EVAL_BODY_INCLUDE'})})
                end;
                false ->
                erlang:error({'Exception', "No Such Payment Processing Command"})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('StoreValidationTransformTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

