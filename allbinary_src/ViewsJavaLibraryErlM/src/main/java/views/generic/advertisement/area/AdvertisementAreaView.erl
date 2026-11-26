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
% package views.generic.advertisement.area
% import org.allbinary.business.advertisement.area.AdvertisementAreaData
% import org.allbinary.business.advertisement.area.AdvertisementAreaInterface
% import org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntityFactory
% import org.allbinary.data.tables.advertisement.areas.AdvertisementAreasEntityInterface
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AdvertisementAreaView').
-allbinary_package('views.generic.advertisement.area').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, advertisementAreaName, undefined),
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
        erlang:put({This, advertisementAreaName}, (fun(Target_N66173) -> (erlang:get({Target_N66173, '$class'})):get(Target_N66173, erlang:get({'AdvertisementAreaData':getInstance(), 'NAME'})) end)((erlang:get({This, '$class'})):getPropertiesHashMap(This))).

% throws Exception
toXmlNode(This, Document) ->
        try
        try
            AdvertisementAreasEntityInterface = 'AdvertisementAreasEntityFactory':getInstance(),
            AdvertisementAreaInterface = (erlang:get({AdvertisementAreasEntityInterface, '$class'})):get(AdvertisementAreasEntityInterface, (fun(Target_N66366) -> (erlang:get({Target_N66366, '$class'})):getStoreName(Target_N66366) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)), erlang:get({This, advertisementAreaName})),
            throw({'$return', undefined})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66440) -> (erlang:get({Target_N66440, '$class'})):contains(Target_N66440, erlang:get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66499) -> (erlang:get({Target_N66499, '$class'})):put(Target_N66499, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addDomNodeInterfaces(This) ->
        (erlang:get({This, '$class'})):addDomNodeInterface(This, This).

% throws Exception
view(This) ->
        try
        try
            (erlang:get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66765) -> (erlang:get({Target_N66765, '$class'})):contains(Target_N66765, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66824) -> (erlang:get({Target_N66824, '$class'})):put(Target_N66824, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

