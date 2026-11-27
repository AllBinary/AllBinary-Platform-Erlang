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
% package org.allbinary.logic.visual.dhtml.style.css.property
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('CssPropertyView').
-allbinary_package('org.allbinary.logic.visual.dhtml.style.css.property').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, cssProperty, undefined),
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This;
new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, cssProperty}, 'CssProperty':new(Name));
'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'CssProperty')), '$ctor_N65985'}, {false, undefined}]) of
        {true, AllBinaryCtor_N65889} -> apply(?MODULE, AllBinaryCtor_N65889, [This, Node]);
        false ->
    init_fields(This),
        erlang:put({This, cssProperty}, 'CssProperty':new(Node))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N65985'(This, CssProperty) ->
    init_fields(This),
        erlang:put({This, cssProperty}, CssProperty).



getProperty(This) ->
        erlang:get({This, cssProperty}).

% throws Exception
toXmlNode(This, Document) ->
        (fun(Target_N66119) -> (erlang:get({Target_N66119, '$class'})):toXmlNode(Target_N66119, Document) end)(erlang:get({This, cssProperty})).

