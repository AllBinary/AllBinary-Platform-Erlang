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
% package views.generic.order
% import org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory
% import org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('ValidationView').
-allbinary_package('views.generic.order').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['OrderView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('OrderView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'OrderView':'$init'(This, TransformInfoInterface),
        init_fields(This).

isValid(This) ->
        try
        try
            Valid = true,
            case ((fun(Target_N66160) -> (erlang:get({Target_N66160, '$class'})):isIdValid(Target_N66160) end)(erlang:get({This, order})) =:= false) of
                true ->
                throw({'$return', false});
                false ->
                erlang:put({This, orderHistory}, 'OrderHistoryFactory':getInstance((fun(Target_N66236) -> (erlang:get({Target_N66236, '$class'})):getId(Target_N66236) end)(erlang:get({This, order})))),
                case ((erlang:get({This, orderHistory}) =:= undefined) orelse ((fun(Target_N66289) -> (erlang:get({Target_N66289, '$class'})):isValid(Target_N66289) end)(erlang:get({This, orderHistory})) =:= false)) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end,
                OrderItems = 'OrderItemsEntity':new(),
                erlang:put({This, basketReview}, (erlang:get({OrderItems, '$class'})):getBasketReview(OrderItems, (fun(Target_N66428) -> (erlang:get({Target_N66428, '$class'})):getId(Target_N66428) end)(erlang:get({This, order})))),
                case ((erlang:get({This, basketReview}) =:= undefined) orelse ((fun(Target_N66481) -> (erlang:get({Target_N66481, '$class'})):isValid(Target_N66481) end)(erlang:get({This, basketReview})) =:= false)) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end
            end,
            throw({'$return', Valid})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66603) -> (erlang:get({Target_N66603, '$class'})):contains(Target_N66603, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66662) -> (erlang:get({Target_N66662, '$class'})):put(Target_N66662, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((fun(Target_N66848) -> (erlang:get({Target_N66848, '$class'})):isIdValid(Target_N66848) end)(erlang:get({This, order})) =:= false) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67515) -> (erlang:get({Target_N67515, '$class'})):getIdValidationInfo(Target_N67515) end)(erlang:get({This, order})));
                false ->
                erlang:put({This, orderHistory}, 'OrderHistoryFactory':getInstance((fun(Target_N66924) -> (erlang:get({Target_N66924, '$class'})):getId(Target_N66924) end)(erlang:get({This, order})))),
                case ((erlang:get({This, orderHistory}) =:= undefined) orelse ((fun(Target_N66977) -> (erlang:get({Target_N66977, '$class'})):isValid(Target_N66977) end)(erlang:get({This, orderHistory})) =:= false)) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Order History data error for: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67066) -> (erlang:get({Target_N67066, '$class'})):getId(Target_N67066) end)(erlang:get({This, order}))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br />");
                    false -> ok
                end,
                OrderItems = 'OrderItemsEntity':new(),
                erlang:put({This, basketReview}, (erlang:get({OrderItems, '$class'})):getBasketReview(OrderItems, (fun(Target_N67192) -> (erlang:get({Target_N67192, '$class'})):getId(Target_N67192) end)(erlang:get({This, order})))),
                case (erlang:get({This, basketReview}) =:= undefined) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Order Items data error - does not exist for: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67436) -> (erlang:get({Target_N67436, '$class'})):getId(Target_N67436) end)(erlang:get({This, order}))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br />");
                    false ->
                    case ((fun(Target_N67244) -> (erlang:get({Target_N67244, '$class'})):isValid(Target_N67244) end)(erlang:get({This, basketReview})) =:= false) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Order Items data error - not valid for: "),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67332) -> (erlang:get({Target_N67332, '$class'})):getId(Target_N67332) end)(erlang:get({This, order}))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "<br />");
                    false -> ok
                end
                end
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67575) -> (erlang:get({Target_N67575, '$class'})):contains(Target_N67575, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67634) -> (erlang:get({Target_N67634, '$class'})):put(Target_N67634, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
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
getTransformInfoInterface(This) ->
        'OrderView':getTransformInfoInterface(This).

