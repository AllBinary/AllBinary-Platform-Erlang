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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'TableTag':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):setTagHelperFactory(This, 'PaymentGatewayHelperFactory':new()),
        (erlang:get({This, '$class'})):setTagRequestHelperFactory(This, 'PaymentGatewayHelperFactory':new()).

% throws LicensingException, Exception
process(This) ->
        try
        try
            AnyType = (fun(Target_N66043) -> (erlang:get({Target_N66043, '$class'})):getInstance(Target_N66043, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)('PaymentGatewayHelperFactory':new()),
            HelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66308) -> (erlang:get({Target_N66308, '$class'})):put(Target_N66308, "LicensingException", This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E) end)(erlang:get({This, logUtil})),
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case (erlang:get({This, '$class'})):isEnabled(This) of
                true ->
                case ((((fun(Target_N66667) -> (erlang:get({Target_N66667, '$class'})):compareTo(Target_N66667, erlang:get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEORDEREVALBODYONERROR'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) orelse ((fun(Target_N66714) -> (erlang:get({Target_N66714, '$class'})):compareTo(Target_N66714, erlang:get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEORDERANDEVALBODY'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0)) orelse ((fun(Target_N66762) -> (erlang:get({Target_N66762, '$class'})):compareTo(Target_N66762, erlang:get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEFORMEVALBODYONERROR'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0)) of
                    true ->
                    Output = (erlang:get({This, '$class'})):process(This),
                    begin
                        (fun(Target_N66887) -> (erlang:get({Target_N66887, '$class'})):print(Target_N66887, allbinary_java:string_concat([Output, "<br />"])) end)((fun(Target_N66894) -> (erlang:get({Target_N66894, '$class'})):getOut(Target_N66894) end)(erlang:get({This, pageContext})))
                    end,
                    case ((fun(Target_N66944) -> (erlang:get({Target_N66944, '$class'})):compareTo(Target_N66944, erlang:get(allbinary_java:static_key('GLOBALS2', 'AUTHORIZEORDEREVALBODYONERROR'))) end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                        true ->
                        throw({'$return', erlang:get({This, 'SKIP_BODY'})});
                        false ->
                        throw({'$return', erlang:get({This, 'EVAL_BODY_INCLUDE'})})
                    end;
                    false ->
                    throw({'$return', 'TableTag':doStartTag(This)})
                end;
                false -> ok
            end,
            throw({'$return', erlang:get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

