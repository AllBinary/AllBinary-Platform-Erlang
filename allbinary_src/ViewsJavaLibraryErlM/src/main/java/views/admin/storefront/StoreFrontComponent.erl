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
% package views.admin.storefront
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.context.modules.storefront.StoreFront
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreFrontComponent').
-allbinary_package('views.admin.storefront').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HttpStoreComponentView']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, newStoreFrontInterface, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        erlang:put({This, newStoreFrontInterface}, 'StoreFront':new((fun(Target_N66035) -> (erlang:get({Target_N66035, '$class'})):getRequest(Target_N66035) end)((erlang:get({This, '$class'})):getPageContext(This)))),
        case ((fun(Target_N66083) -> (erlang:get({Target_N66083, '$class'})):getName(Target_N66083) end)(erlang:get({This, newStoreFrontInterface})) =:= undefined) of
            true ->
            (fun(Target_N66114) -> (erlang:get({Target_N66114, '$class'})):setName(Target_N66114, (fun(Target_N66134) -> (erlang:get({Target_N66134, '$class'})):getStoreName(Target_N66134) end)((erlang:get({This, '$class'})):getWeblisketSession(This))) end)(erlang:get({This, newStoreFrontInterface}));
            false -> ok
        end.

% throws Exception
view(This) ->
        try
        try
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66258) -> (erlang:get({Target_N66258, '$class'})):contains(Target_N66258, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66317) -> (erlang:get({Target_N66317, '$class'})):put(Target_N66317, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

