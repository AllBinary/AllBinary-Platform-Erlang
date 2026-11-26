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
% package views.business.context.modules.storefront.customizer.bodies.generic.title
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationComponentInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.customizer.CustomizerUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import views.ValidationOnlyTempUtil

-module('NewTitleBodyValidationView').
-allbinary_package('views.business.context.modules.storefront.customizer.bodies.generic.title').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationComponentInterface
-allbinary_super(['TitleBodyCustomizerView']).
-allbinary_implements(['ValidationComponentInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TitleBodyCustomizerView', Function, Arguments).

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
        'TitleBodyCustomizerView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        case (fun(Target_N66132) -> (erlang:get({Target_N66132, '$class'})):contains(Target_N66132, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66191) -> (erlang:get({Target_N66191, '$class'})):putF(Target_N66191, allbinary_java:string_concat(["View Name: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "NewTitleBodyValidationView()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, titleBody}, 'TitleBodyValidation':new()).

% throws Exception
toXmlDoc(This) ->
        undefined.

isValid(This) ->
        try
        try
            case (fun(Target_N66393) -> (erlang:get({Target_N66393, '$class'})):contains(Target_N66393, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66452) -> (erlang:get({Target_N66452, '$class'})):putF(Target_N66452, allbinary_java:string_concat(["View Name: ", (fun(Target_N66480) -> (erlang:get({Target_N66480, '$class'})):getName(Target_N66480) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))]), This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            begin
                (fun(Target_N66540) -> (erlang:get({Target_N66540, '$class'})):insert(Target_N66540, (erlang:get({This, '$class'})):getTransformInfoInterface(This), erlang:get({This, titleBody})) end)('CustomizerUtil':getInstance())
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66647) -> (erlang:get({Target_N66647, '$class'})):contains(Target_N66647, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66706) -> (erlang:get({Target_N66706, '$class'})):put(Target_N66706, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66905) -> (erlang:get({Target_N66905, '$class'})):validationInfo(Target_N66905) end)(erlang:get({This, titleBody}))),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66962) -> (erlang:get({Target_N66962, '$class'})):contains(Target_N66962, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67021) -> (erlang:get({Target_N67021, '$class'})):put(Target_N67021, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Getting Validation Info"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
view(This) ->
        (fun(Target_N67223) -> (erlang:get({Target_N67223, '$class'})):view(Target_N67223, This) end)('ValidationOnlyTempUtil':getInstance()).

% throws Exception
getTransformInfoInterface(This) ->
        'TitleBodyCustomizerView':getTransformInfoInterface(This).

