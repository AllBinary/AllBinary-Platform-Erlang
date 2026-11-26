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
% package org.allbinary.graphics.j2me.workarea.color
% import java.awt.BorderLayout
% import javax.swing.JColorChooser
% import javax.swing.JPanel

-module('ColorChooser').
-allbinary_package('org.allbinary.graphics.j2me.workarea.color').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jColorChooser1, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (erlang:get({This, '$class'})):initComponents(This).

initComponents(This) ->
        erlang:put({This, jColorChooser1}, 'JColorChooser':new()),
        (erlang:get({This, '$class'})):setLayout(This, 'BorderLayout':new()),
        (erlang:get({This, '$class'})):add(This, erlang:get({This, jColorChooser1}), erlang:get(allbinary_java:static_key('BorderLayout', 'CENTER'))).

