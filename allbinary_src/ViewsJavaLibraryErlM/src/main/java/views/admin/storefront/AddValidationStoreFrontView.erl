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
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.HttpContextView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import views.ValidationOnlyTempUtil

-module('AddValidationStoreFrontView').
-allbinary_package('views.admin.storefront').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['HttpContextView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpContextView', Function, Arguments).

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
        'HttpContextView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        erlang:put({This, newStoreFrontInterface}, 'StoreFront':new((fun(Target_N66356) -> (erlang:get({Target_N66356, '$class'})):getRequest(Target_N66356) end)((erlang:get({This, '$class'})):getPageContext(This)))),
        case ((fun(Target_N66404) -> (erlang:get({Target_N66404, '$class'})):getName(Target_N66404) end)(erlang:get({This, newStoreFrontInterface})) =:= undefined) of
            true ->
            (fun(Target_N66430) -> (erlang:get({Target_N66430, '$class'})):setName(Target_N66430, (fun(Target_N66450) -> (erlang:get({Target_N66450, '$class'})):getStoreName(Target_N66450) end)((erlang:get({This, '$class'})):getWeblisketSession(This))) end)(erlang:get({This, newStoreFrontInterface}));
            false -> ok
        end.

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N66522', valid}, true),
            case ((fun(Target_N66588) -> (erlang:get({Target_N66588, '$class'})):isValid(Target_N66588) end)(erlang:get({This, newStoreFrontInterface})) =:= false) of
                true ->
                erlang:put({local, ?MODULE, 'N66522', valid}, false);
                false -> ok
            end,
            case ('StoreFrontFactory':getInstance((fun(Target_N66689) -> (erlang:get({Target_N66689, '$class'})):getName(Target_N66689) end)(erlang:get({This, newStoreFrontInterface}))) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N66522', valid}, false);
                false -> ok
            end,
            case (fun(Target_N66758) -> (erlang:get({Target_N66758, '$class'})):isFile(Target_N66758) end)('AbFile':createAbFileFromAbPath('AbPath':new((erlang:get({This, '$class'})):getStoreViewsPath(This), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})))) of
                true ->
                erlang:put({local, ?MODULE, 'N66522', valid}, false);
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N66522', valid})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66903) -> (erlang:get({Target_N66903, '$class'})):contains(Target_N66903, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66962) -> (erlang:get({Target_N66962, '$class'})):put(Target_N66962, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getStoreViewsPath(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'URLGLOBALS':getMainPath()),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'FREEBLISKET_PATH_GLOBALS':getInstance(), 'XSLPATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67239) -> (erlang:get({Target_N67239, '$class'})):getName(Target_N67239) end)(erlang:get({This, newStoreFrontInterface}))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((fun(Target_N67376) -> (erlang:get({Target_N67376, '$class'})):isValid(Target_N67376) end)(erlang:get({This, newStoreFrontInterface})) =:= false) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67437) -> (erlang:get({Target_N67437, '$class'})):validationInfo(Target_N67437) end)(erlang:get({This, newStoreFrontInterface})));
                false -> ok
            end,
            case ('StoreFrontFactory':getInstance((fun(Target_N67486) -> (erlang:get({Target_N67486, '$class'})):getName(Target_N67486) end)(erlang:get({This, newStoreFrontInterface}))) =/= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Store name already used<br/>");
                false -> ok
            end,
            case (fun(Target_N67549) -> (erlang:get({Target_N67549, '$class'})):isFile(Target_N67549) end)('AbFile':createAbFileFromAbPath('AbPath':new((erlang:get({This, '$class'})):getStoreViewsPath(This), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Store name clashes with template name<br/>");
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67696) -> (erlang:get({Target_N67696, '$class'})):contains(Target_N67696, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67755) -> (erlang:get({Target_N67755, '$class'})):put(Target_N67755, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
view(This) ->
        (fun(Target_N67957) -> (erlang:get({Target_N67957, '$class'})):view(Target_N67957, This) end)('ValidationOnlyTempUtil':getInstance()).

% throws Exception
getTransformInfoInterface(This) ->
        'HttpContextView':getTransformInfoInterface(This).

