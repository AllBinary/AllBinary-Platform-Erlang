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
% package org.allbinary.logic.communication.java.vm.stats
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('JvmStatisticsView').
-allbinary_package('org.allbinary.logic.communication.java.vm.stats').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['JvmStatisticsMapping']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JvmStatisticsMapping', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'JvmStatisticsMapping':'$init'(This),
        init_fields(This).

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (erlang:get({This, '$class'})):toHashMap(This),
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('JvmStatisticsData', 'NAME')), HashMap),
        Node.

