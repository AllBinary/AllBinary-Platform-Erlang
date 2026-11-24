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
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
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
            AnyType = (fun(Target_N65994) -> (get({Target_N65994, '$class'})):getInstance(Target_N65994, (get({This, '$class'})):getPropertiesHashMap(This), get({This, pageContext})) end)('PaymentProcessHelperFactory':new()),
            HelperClass = get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, get({get({This, commonStrings}), 'PROCESS'}), undefined),
            Result = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66259) -> (get({Target_N66259, '$class'})):contains(Target_N66259, get({'LogConfigTypeFactory':getInstance(), 'LICENSINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "LicensingException", This, get({get({This, commonStrings}), 'PROCESS'}), E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case ((((fun(Target_N66661) -> (get({Target_N66661, '$class'})):compareTo(Target_N66661, get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEORDEREVALBODYONERROR'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) orelse ((fun(Target_N66708) -> (get({Target_N66708, '$class'})):compareTo(Target_N66708, get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEORDERANDEVALBODY'))) end)((get({This, '$class'})):getCommand(This)) =:= 0)) orelse ((fun(Target_N66756) -> (get({Target_N66756, '$class'})):compareTo(Target_N66756, get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEFORMEVALBODYONERROR'))) end)((get({This, '$class'})):getCommand(This)) =:= 0)) of
                true ->
                (fun(Target_N66842) -> (get({Target_N66842, '$class'})):print(Target_N66842, allbinary_java:string_concat([(get({This, '$class'})):process(This), "<br />"])) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext}))),
                case ((fun(Target_N66900) -> (get({Target_N66900, '$class'})):compareTo(Target_N66900, get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEORDEREVALBODYONERROR'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    throw({'$return', get({This, 'SKIP_BODY'})});
                    false ->
                    throw({'$return', get({This, 'EVAL_BODY_INCLUDE'})})
                end;
                false ->
                erlang:error({'Exception', "No Such Payment Processing Command"})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagRedirect(get({This, pageContext}), E),
            throw({'$return', get(allbinary_java:static_key('StoreValidationTransformTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

