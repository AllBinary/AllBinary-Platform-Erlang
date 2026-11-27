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
% package org.allbinary.business.time.modified
% import org.allbinary.business.entry.EntryData
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('TimeLastModifiedView').
-allbinary_package('org.allbinary.business.time.modified').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, timeLastModified, undefined),
    ok.


new(TimeLastModified) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TimeLastModified),
    This.

'$init'(This, TimeLastModified) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(TimeLastModified, 'Node')), '$ctor_N65882'}, {false, undefined}]) of
        {true, AllBinaryCtor_N65814} -> apply(?MODULE, AllBinaryCtor_N65814, [This, TimeLastModified]);
        false ->
    init_fields(This),
        (erlang:get({This, '$class'})):setTimeLastModified(This, TimeLastModified)
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N65882'(This, Node) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setTimeLastModified(This, 'TimeLastModified':new('DomNodeHelper':getTextNodeValue(Node))).


% throws Exception
toXmlNode(This, Document) ->
        'ModDomHelper':createTextNode(Document, erlang:get({'EntryData':getInstance(), 'TIMECREATED'}), (fun(Target_N66044) -> (erlang:get({Target_N66044, '$class'})):toString(Target_N66044) end)((erlang:get({This, '$class'})):getTimeLastModified(This))).

getTimeLastModified(This) ->
        erlang:get({This, timeLastModified}).

setTimeLastModified(This, TimeLastModified) ->
        erlang:put({This, timeLastModified}, TimeLastModified).

