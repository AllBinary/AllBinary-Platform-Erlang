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
% package org.allbinary.logic.visual.theme
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.control.validate.Validation
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('ThemesValidation').
-allbinary_package('org.allbinary.logic.visual.theme').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['Validation']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Validation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, themeVector, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Validation':'$init'(This),
    init_fields(This),
        erlang:put({This, themeVector}, 'BasicArrayListD':new()).

new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'HashMap')), '$ctor_N65958'}, {false, undefined}]) of
        {true, AllBinaryCtor_N65909} -> apply(?MODULE, AllBinaryCtor_N65909, [This, Node]);
        false ->
    'Validation':'$init'(This),
    init_fields(This),
        ok
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N65958'(This, HashMap) ->
    'Validation':'$init'(This),
    init_fields(This),
        ok.


isValid(This) ->
        true.

validationInfo(This) ->
        undefined.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

% throws Exception
toXmlNode(This, Document) ->
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({'ThemesData':getInstance(), 'NAME'})),
        Size = (fun(Target_N66277) -> (erlang:get({Target_N66277, '$class'})):size(Target_N66277) end)(erlang:get({This, themeVector})),
        lists:foreach(fun(I) ->
            ThemeDomNodeInterface = (fun(Target_N66330) -> (erlang:get({Target_N66330, '$class'})):get(Target_N66330, I) end)(erlang:get({This, themeVector})),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({ThemeDomNodeInterface, '$class'})):toXmlNode(ThemeDomNodeInterface, Document))
        end, lists:seq(0, Size - 1)),
        Node.

