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
% import admin.taghelpers.PaymentGatewayHelperFactory
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('PaymentGatewayTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TableTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TableTag', Function, Arguments).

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
    'TableTag':'$init'(This),
    init_fields(This),
        (get({This, '$class'})):setTagHelperFactory(This, 'PaymentGatewayHelperFactory':new()),
        (get({This, '$class'})):setTagRequestHelperFactory(This, 'PaymentGatewayHelperFactory':new()).

% throws LicensingException, Exception
process(This) ->
        try
        try
            AnyType = (fun(Target_N66043) -> (get({Target_N66043, '$class'})):getInstance(Target_N66043, (get({This, '$class'})):getPropertiesHashMap(This), get({This, pageContext})) end)('PaymentGatewayHelperFactory':new()),
            HelperClass = get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, get({get({This, commonStrings}), 'PROCESS'}), undefined),
            Result = (get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "LicensingException", This, get({get({This, commonStrings}), 'PROCESS'}), E),
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (get({This, '$class'})):isEnabled(This) of
                true ->
                case ((((fun(Target_N66667) -> (get({Target_N66667, '$class'})):compareTo(Target_N66667, get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEORDEREVALBODYONERROR'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) orelse ((fun(Target_N66714) -> (get({Target_N66714, '$class'})):compareTo(Target_N66714, get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEORDERANDEVALBODY'))) end)((get({This, '$class'})):getCommand(This)) =:= 0)) orelse ((fun(Target_N66762) -> (get({Target_N66762, '$class'})):compareTo(Target_N66762, get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEFORMEVALBODYONERROR'))) end)((get({This, '$class'})):getCommand(This)) =:= 0)) of
                    true ->
                    Output = (get({This, '$class'})):process(This),
                    begin
                        (fun(Target_N66887) -> (get({Target_N66887, '$class'})):print(Target_N66887, allbinary_java:string_concat([Output, "<br />"])) end)((get({get({This, pageContext}), '$class'})):getOut(get({This, pageContext})))
                    end,
                    case ((fun(Target_N66944) -> (get({Target_N66944, '$class'})):compareTo(Target_N66944, get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEORDEREVALBODYONERROR'))) end)((get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        throw({'$return', get({This, 'SKIP_BODY'})});
                        false ->
                        throw({'$return', get({This, 'EVAL_BODY_INCLUDE'})})
                    end;
                    false ->
                    throw({'$return', 'TableTag':doStartTag(This)})
                end;
                false -> ok
            end,
            throw({'$return', get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagRedirect(get({This, pageContext}), E),
            throw({'$return', get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

