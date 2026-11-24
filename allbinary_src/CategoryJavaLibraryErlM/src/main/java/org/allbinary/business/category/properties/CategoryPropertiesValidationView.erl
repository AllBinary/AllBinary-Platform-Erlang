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
% package org.allbinary.business.category.properties
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.validate.ValidationInterface
% import org.allbinary.logic.string.StringMaker
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CategoryPropertiesValidationView').
-allbinary_package('org.allbinary.business.category.properties').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ValidationInterface
-allbinary_super(['CategoryPropertiesView']).
-allbinary_implements(['ValidationInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CategoryPropertiesView', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(CategoryPropertiesInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, CategoryPropertiesInterface),
    This.

'$init'(This, CategoryPropertiesInterface) ->
        'CategoryPropertiesView':'$init'(This, CategoryPropertiesInterface),
        init_fields(This).

% throws Exception
isValid(This) ->
        (get({get({This, categoryPropertiesInterface}), '$class'})):isValid(get({This, categoryPropertiesInterface})).

% throws Exception
validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, (get({get({This, categoryPropertiesInterface}), '$class'})):validationInfo(get({This, categoryPropertiesInterface}))),
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66154) -> (get({Target_N66154, '$class'})):contains(Target_N66154, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation info error", This, "validationInfo()", E);
                false -> ok
            end,
            throw({'$return', "Error Validating Data"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
toValidationInfoDoc(This) ->
        undefined.

% throws Exception
toValidationInfoNode(This, Document) ->
        undefined.

