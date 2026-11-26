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
% package org.allbinary.gui.swing.workers
% import javax.swing.SwingWorker
% import javax.swing.JList
% import javax.swing.ListModel

-module('JListSwingWorker').
-allbinary_package('org.allbinary.gui.swing.workers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SwingWorker']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SwingWorker', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jList, undefined),
    allbinary_java:init_field(This, listModel, undefined),
    ok.


new(JList, ListModel) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, JList, ListModel),
    This.

'$init'(This, JList, ListModel) ->
    'SwingWorker':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):setJList(This, JList),
        (erlang:get({This, '$class'})):setListModel(This, ListModel).

doInBackground(This) ->
        undefined.

done(This) ->
        (fun(Target_N65864) -> (erlang:get({Target_N65864, '$class'})):setModel(Target_N65864, (erlang:get({This, '$class'})):getListModel(This)) end)((erlang:get({This, '$class'})):getJList(This)).

getJList(This) ->
        erlang:get({This, jList}).

setJList(This, JList) ->
        erlang:put({This, jList}, JList).

getListModel(This) ->
        erlang:get({This, listModel}).

setListModel(This, ListModel) ->
        erlang:put({This, listModel}, ListModel).

