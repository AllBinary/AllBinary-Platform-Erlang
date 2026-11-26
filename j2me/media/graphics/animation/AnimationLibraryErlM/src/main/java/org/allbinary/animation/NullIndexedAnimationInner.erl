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
% package org.allbinary.animation
% import javax.microedition.lcdui.Graphics

-module('NullIndexedAnimationInner').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['NullIndexedAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('NullIndexedAnimation', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'NullIndexedAnimation':'$init'(This, 'IndexedAnimationBehavior':new(1, 250)),
        init_fields(This).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        ok;
paintXY(This, Argument1, Argument2, Argument3) ->
    'NullIndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

