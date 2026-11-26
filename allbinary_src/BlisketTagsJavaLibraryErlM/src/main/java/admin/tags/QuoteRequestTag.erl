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
% import admin.taghelpers.QuoteHelperFactory
% import admin.taghelpers.QuoteRequestHelperFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.logic.communication.http.request.AbResponseHandler
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('QuoteRequestTag').
-allbinary_package('admin.tags').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TableTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TableTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, storeName, undefined),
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
        (erlang:get({This, '$class'})):setTagHelperFactory(This, 'QuoteHelperFactory':new()),
        (erlang:get({This, '$class'})):setTagRequestHelperFactory(This, 'QuoteRequestHelperFactory':new()).

setStoreName(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        erlang:put({This, storeName}, StoreName);
setStoreName(This, Argument1) ->
    'TableTag':setStoreName(This, Argument1).

% throws LicensingException
email(This) ->
        try
        try
            AnyType = (fun(Target_N66181) -> (erlang:get({Target_N66181, '$class'})):getInstance(Target_N66181, (erlang:get({This, '$class'})):getPropertiesHashMap(This), erlang:get({This, pageContext})) end)('QuoteHelperFactory':new()),
            HelperClass = erlang:get({AnyType, '$class'}),
            Method = 'Class':getMethod(HelperClass, "email", undefined),
            Result = (erlang:get({Method, '$class'})):invoke(Method, AnyType, undefined),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws JspTagException
doStartTag(This) ->
        try
        try
            case ((erlang:get({This, '$class'})):getCommand(This) =/= undefined) of
                true ->
                (fun(Target_N66734) -> (erlang:get({Target_N66734, '$class'})):put(Target_N66734, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), erlang:get({This, storeName})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This)),
                case ((fun(Target_N66799) -> (erlang:get({Target_N66799, '$class'})):compareTo(Target_N66799, "EMAIL") end)((erlang:get({This, '$class'})):getCommand(This)) =:= 0) of
                    true ->
                    (erlang:get({This, '$class'})):email(This),
                    throw({'$return', erlang:get({This, 'EVAL_BODY_INCLUDE'})});
                    false ->
                    throw({'$return', 'TableTag':doStartTag(This)})
                end;
                false -> ok
            end,
            throw({'$return', erlang:get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'AbResponseHandler':sendJspTagLicensingRedirect(erlang:get({This, pageContext}), E),
            throw({'$return', erlang:get(allbinary_java:static_key('TableTag', 'SKIP_BODY'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

