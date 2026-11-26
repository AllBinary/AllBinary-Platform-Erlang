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
% package org.allbinary.logic.system.loader

-module('NativeLibraryClassLoader').
-allbinary_package('org.allbinary.logic.system.loader').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ClassLoader']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ClassLoader', Function, Arguments).

init_fields(This) ->
    erlang:put({This, message}, "This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries"),
    ok.


new(Parent) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Parent),
    This.

'$init'(This, Parent) ->
        'ClassLoader':'$init'(This, Parent),
        init_fields(This).

