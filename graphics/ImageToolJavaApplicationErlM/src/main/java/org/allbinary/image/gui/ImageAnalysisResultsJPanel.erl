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
% package org.allbinary.image.gui
% import org.allbinary.media.image.analysis.ImageAnalysisResults
% import org.allbinary.media.image.analysis.ImageColorRangeResults
% import org.allbinary.media.image.analysis.ImageColorResults
% import org.allbinary.string.CommonPhoneStrings
% import javax.swing.DefaultComboBoxModel
% import javax.swing.GroupLayout
% import javax.swing.JComboBox
% import javax.swing.JLabel
% import javax.swing.JPanel
% import javax.swing.JTextField
% import javax.swing.LayoutStyle

-module('ImageAnalysisResultsJPanel').
-allbinary_package('org.allbinary.image.gui').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['JPanel']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('JPanel', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, avgBlueJTextField, undefined),
    allbinary_java:init_field(This, avgGreenJTextField, undefined),
    allbinary_java:init_field(This, avgRedJTextField, undefined),
    allbinary_java:init_field(This, jComboBox1, undefined),
    allbinary_java:init_field(This, jLabel1, undefined),
    allbinary_java:init_field(This, jLabel10, undefined),
    allbinary_java:init_field(This, jLabel11, undefined),
    allbinary_java:init_field(This, jLabel12, undefined),
    allbinary_java:init_field(This, jLabel13, undefined),
    allbinary_java:init_field(This, jLabel2, undefined),
    allbinary_java:init_field(This, jLabel3, undefined),
    allbinary_java:init_field(This, jLabel4, undefined),
    allbinary_java:init_field(This, jLabel5, undefined),
    allbinary_java:init_field(This, jLabel6, undefined),
    allbinary_java:init_field(This, jLabel7, undefined),
    allbinary_java:init_field(This, jLabel8, undefined),
    allbinary_java:init_field(This, jLabel9, undefined),
    allbinary_java:init_field(This, matchingPixelsJTextField, undefined),
    allbinary_java:init_field(This, maxBlueJTextField, undefined),
    allbinary_java:init_field(This, maxGreenJTextField, undefined),
    allbinary_java:init_field(This, maxRedJTextField, undefined),
    allbinary_java:init_field(This, minBlueJTextField, undefined),
    allbinary_java:init_field(This, minGreenJTextField, undefined),
    allbinary_java:init_field(This, minRedJTextField, undefined),
    allbinary_java:init_field(This, percentMatchingJTextField, undefined),
    allbinary_java:init_field(This, totalPixelsJTextField, undefined),
    ok.


new(ImageAnalysisResultsArray) when (is_tuple(ImageAnalysisResultsArray) orelse ImageAnalysisResultsArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, ImageAnalysisResultsArray),
    This.

'$init'(This, ImageAnalysisResultsArray) when (is_tuple(ImageAnalysisResultsArray) orelse ImageAnalysisResultsArray =:= undefined) ->
    'JPanel':'$init'(This),
    init_fields(This),
        (get({This, '$class'})):initComponents(This),
        ImageAnalysisResults = array:get(0, ImageAnalysisResultsArray),
        (get({This, '$class'})):updateImageColorRangeResults(This, ImageAnalysisResults).

initComponents(This) ->
        put({This, jLabel1}, 'JLabel':new()),
        put({This, jLabel2}, 'JLabel':new()),
        put({This, jLabel3}, 'JLabel':new()),
        put({This, percentMatchingJTextField}, 'JTextField':new()),
        put({This, totalPixelsJTextField}, 'JTextField':new()),
        put({This, matchingPixelsJTextField}, 'JTextField':new()),
        put({This, jComboBox1}, 'JComboBox':new()),
        put({This, jLabel4}, 'JLabel':new()),
        put({This, jLabel5}, 'JLabel':new()),
        put({This, jLabel6}, 'JLabel':new()),
        put({This, jLabel7}, 'JLabel':new()),
        put({This, avgRedJTextField}, 'JTextField':new()),
        put({This, avgGreenJTextField}, 'JTextField':new()),
        put({This, avgBlueJTextField}, 'JTextField':new()),
        put({This, minGreenJTextField}, 'JTextField':new()),
        put({This, jLabel8}, 'JLabel':new()),
        put({This, jLabel9}, 'JLabel':new()),
        put({This, jLabel10}, 'JLabel':new()),
        put({This, minRedJTextField}, 'JTextField':new()),
        put({This, minBlueJTextField}, 'JTextField':new()),
        put({This, jLabel11}, 'JLabel':new()),
        put({This, jLabel12}, 'JLabel':new()),
        put({This, jLabel13}, 'JLabel':new()),
        put({This, maxRedJTextField}, 'JTextField':new()),
        put({This, maxGreenJTextField}, 'JTextField':new()),
        put({This, maxBlueJTextField}, 'JTextField':new()),
        (get({get({This, jLabel1}), '$class'})):setText(get({This, jLabel1}), "Matching Pixels:"),
        (get({get({This, jLabel2}), '$class'})):setText(get({This, jLabel2}), "Total Pixels:"),
        (get({get({This, jLabel3}), '$class'})):setText(get({This, jLabel3}), "Percent Matching:"),
        (get({get({This, percentMatchingJTextField}), '$class'})):setEditable(get({This, percentMatchingJTextField}), false),
        (get({get({This, totalPixelsJTextField}), '$class'})):setEditable(get({This, totalPixelsJTextField}), false),
        (get({get({This, matchingPixelsJTextField}), '$class'})):setEditable(get({This, matchingPixelsJTextField}), false),
        (get({get({This, jComboBox1}), '$class'})):setModel(get({This, jComboBox1}), 'DefaultComboBoxModel':new(array:from_list([get({'CommonPhoneStrings':getInstance(), 'ONE'})]))),
        (get({get({This, jComboBox1}), '$class'})):setEnabled(get({This, jComboBox1}), false),
        (get({get({This, jLabel4}), '$class'})):setText(get({This, jLabel4}), "Image:"),
        (get({get({This, jLabel5}), '$class'})):setText(get({This, jLabel5}), "Average Red:"),
        (get({get({This, jLabel6}), '$class'})):setText(get({This, jLabel6}), "Average Green:"),
        (get({get({This, jLabel7}), '$class'})):setText(get({This, jLabel7}), "Average Blue:"),
        (get({get({This, avgRedJTextField}), '$class'})):setEditable(get({This, avgRedJTextField}), false),
        (get({get({This, avgGreenJTextField}), '$class'})):setEditable(get({This, avgGreenJTextField}), false),
        (get({get({This, avgBlueJTextField}), '$class'})):setEditable(get({This, avgBlueJTextField}), false),
        (get({get({This, minGreenJTextField}), '$class'})):setEditable(get({This, minGreenJTextField}), false),
        (get({get({This, jLabel8}), '$class'})):setText(get({This, jLabel8}), "Min Red:"),
        (get({get({This, jLabel9}), '$class'})):setText(get({This, jLabel9}), "Min Green:"),
        (get({get({This, jLabel10}), '$class'})):setText(get({This, jLabel10}), "Min Blue:"),
        (get({get({This, minRedJTextField}), '$class'})):setEditable(get({This, minRedJTextField}), false),
        (get({get({This, minBlueJTextField}), '$class'})):setEditable(get({This, minBlueJTextField}), false),
        (get({get({This, jLabel11}), '$class'})):setText(get({This, jLabel11}), "Max Red:"),
        (get({get({This, jLabel12}), '$class'})):setText(get({This, jLabel12}), "Max Green:"),
        (get({get({This, jLabel13}), '$class'})):setText(get({This, jLabel13}), "Max Blue:"),
        (get({get({This, maxRedJTextField}), '$class'})):setEditable(get({This, maxRedJTextField}), false),
        (get({get({This, maxGreenJTextField}), '$class'})):setEditable(get({This, maxGreenJTextField}), false),
        (get({get({This, maxBlueJTextField}), '$class'})):setEditable(get({This, maxBlueJTextField}), false),
        Layout = 'GroupLayout':new(This),
        (get({This, '$class'})):setLayout(This, Layout),
        (get({Layout, '$class'})):setHorizontalGroup(Layout, (fun(Target_N67814) -> (get({Target_N67814, '$class'})):addGroup(Target_N67814, (fun(Target_N67866) -> (get({Target_N67866, '$class'})):addContainerGap(Target_N67866, 18, 'Short':'MAX_VALUE'()) end)((fun(Target_N67873) -> (get({Target_N67873, '$class'})):addGroup(Target_N67873, (fun(Target_N68805) -> (get({Target_N68805, '$class'})):addComponent(Target_N68805, get({This, maxBlueJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 82, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68812) -> (get({Target_N68812, '$class'})):addComponent(Target_N68812, get({This, maxRedJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 82, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68819) -> (get({Target_N68819, '$class'})):addComponent(Target_N68819, get({This, minBlueJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 82, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68826) -> (get({Target_N68826, '$class'})):addComponent(Target_N68826, get({This, minGreenJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 82, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68833) -> (get({Target_N68833, '$class'})):addComponent(Target_N68833, get({This, maxGreenJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 82, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N68840) -> (get({Target_N68840, '$class'})):addComponent(Target_N68840, get({This, minRedJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 82, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))))))) end)((fun(Target_N67880) -> (get({Target_N67880, '$class'})):addPreferredGap(Target_N67880, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67887) -> (get({Target_N67887, '$class'})):addGroup(Target_N67887, (fun(Target_N68616) -> (get({Target_N68616, '$class'})):addComponent(Target_N68616, get({This, jLabel11})) end)((fun(Target_N68623) -> (get({Target_N68623, '$class'})):addComponent(Target_N68623, get({This, jLabel10})) end)((fun(Target_N68630) -> (get({Target_N68630, '$class'})):addComponent(Target_N68630, get({This, jLabel9})) end)((fun(Target_N68637) -> (get({Target_N68637, '$class'})):addComponent(Target_N68637, get({This, jLabel8})) end)((fun(Target_N68644) -> (get({Target_N68644, '$class'})):addComponent(Target_N68644, get({This, jLabel13})) end)((fun(Target_N68651) -> (get({Target_N68651, '$class'})):addComponent(Target_N68651, get({This, jLabel12})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'}))))))))) end)((fun(Target_N67894) -> (get({Target_N67894, '$class'})):addPreferredGap(Target_N67894, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67901) -> (get({Target_N67901, '$class'})):addGroup(Target_N67901, (fun(Target_N68156) -> (get({Target_N68156, '$class'})):addComponent(Target_N68156, get({This, matchingPixelsJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 81, 'Short':'MAX_VALUE'()) end)((fun(Target_N68163) -> (get({Target_N68163, '$class'})):addComponent(Target_N68163, get({This, percentMatchingJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 81, 'Short':'MAX_VALUE'()) end)((fun(Target_N68170) -> (get({Target_N68170, '$class'})):addComponent(Target_N68170, get({This, totalPixelsJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 81, 'Short':'MAX_VALUE'()) end)((fun(Target_N68177) -> (get({Target_N68177, '$class'})):addComponent(Target_N68177, get({This, avgRedJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 81, 'Short':'MAX_VALUE'()) end)((fun(Target_N68184) -> (get({Target_N68184, '$class'})):addComponent(Target_N68184, get({This, avgGreenJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 81, 'Short':'MAX_VALUE'()) end)((fun(Target_N68191) -> (get({Target_N68191, '$class'})):addComponent(Target_N68191, get({This, avgBlueJTextField}), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), 81, 'Short':'MAX_VALUE'()) end)((fun(Target_N68198) -> (get({Target_N68198, '$class'})):addComponent(Target_N68198, get({This, jComboBox1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), 81, get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))))))) end)((fun(Target_N67908) -> (get({Target_N67908, '$class'})):addPreferredGap(Target_N67908, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N67915) -> (get({Target_N67915, '$class'})):addGroup(Target_N67915, (fun(Target_N67948) -> (get({Target_N67948, '$class'})):addComponent(Target_N67948, get({This, jLabel4})) end)((fun(Target_N67955) -> (get({Target_N67955, '$class'})):addComponent(Target_N67955, get({This, jLabel7})) end)((fun(Target_N67962) -> (get({Target_N67962, '$class'})):addComponent(Target_N67962, get({This, jLabel6})) end)((fun(Target_N67969) -> (get({Target_N67969, '$class'})):addComponent(Target_N67969, get({This, jLabel5})) end)((fun(Target_N67976) -> (get({Target_N67976, '$class'})):addComponent(Target_N67976, get({This, jLabel1})) end)((fun(Target_N67983) -> (get({Target_N67983, '$class'})):addComponent(Target_N67983, get({This, jLabel2})) end)((fun(Target_N67990) -> (get({Target_N67990, '$class'})):addComponent(Target_N67990, get({This, jLabel3})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))))))))) end)((fun(Target_N67922) -> (get({Target_N67922, '$class'})):addContainerGap(Target_N67922) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))),
        (get({Layout, '$class'})):setVerticalGroup(Layout, (fun(Target_N69229) -> (get({Target_N69229, '$class'})):addGroup(Target_N69229, (fun(Target_N69281) -> (get({Target_N69281, '$class'})):addGroup(Target_N69281, (fun(Target_N70786) -> (get({Target_N70786, '$class'})):addComponent(Target_N70786, get({This, maxBlueJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70793) -> (get({Target_N70793, '$class'})):addComponent(Target_N70793, get({This, jLabel13})) end)((fun(Target_N70800) -> (get({Target_N70800, '$class'})):addComponent(Target_N70800, get({This, avgBlueJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70807) -> (get({Target_N70807, '$class'})):addComponent(Target_N70807, get({This, jLabel7})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N69288) -> (get({Target_N69288, '$class'})):addPreferredGap(Target_N69288, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69295) -> (get({Target_N69295, '$class'})):addGroup(Target_N69295, (fun(Target_N70539) -> (get({Target_N70539, '$class'})):addComponent(Target_N70539, get({This, jLabel12})) end)((fun(Target_N70546) -> (get({Target_N70546, '$class'})):addComponent(Target_N70546, get({This, maxGreenJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70553) -> (get({Target_N70553, '$class'})):addComponent(Target_N70553, get({This, avgGreenJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70560) -> (get({Target_N70560, '$class'})):addComponent(Target_N70560, get({This, jLabel6})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N69302) -> (get({Target_N69302, '$class'})):addPreferredGap(Target_N69302, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69309) -> (get({Target_N69309, '$class'})):addGroup(Target_N69309, (fun(Target_N70292) -> (get({Target_N70292, '$class'})):addComponent(Target_N70292, get({This, maxRedJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70299) -> (get({Target_N70299, '$class'})):addComponent(Target_N70299, get({This, jLabel11})) end)((fun(Target_N70306) -> (get({Target_N70306, '$class'})):addComponent(Target_N70306, get({This, avgRedJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70313) -> (get({Target_N70313, '$class'})):addComponent(Target_N70313, get({This, jLabel5})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N69316) -> (get({Target_N69316, '$class'})):addPreferredGap(Target_N69316, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69323) -> (get({Target_N69323, '$class'})):addGroup(Target_N69323, (fun(Target_N70045) -> (get({Target_N70045, '$class'})):addComponent(Target_N70045, get({This, minBlueJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70052) -> (get({Target_N70052, '$class'})):addComponent(Target_N70052, get({This, jLabel10})) end)((fun(Target_N70059) -> (get({Target_N70059, '$class'})):addComponent(Target_N70059, get({This, percentMatchingJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N70066) -> (get({Target_N70066, '$class'})):addComponent(Target_N70066, get({This, jLabel3})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N69330) -> (get({Target_N69330, '$class'})):addPreferredGap(Target_N69330, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69337) -> (get({Target_N69337, '$class'})):addGroup(Target_N69337, (fun(Target_N69798) -> (get({Target_N69798, '$class'})):addComponent(Target_N69798, get({This, minGreenJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69805) -> (get({Target_N69805, '$class'})):addComponent(Target_N69805, get({This, jLabel9})) end)((fun(Target_N69812) -> (get({Target_N69812, '$class'})):addComponent(Target_N69812, get({This, totalPixelsJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69819) -> (get({Target_N69819, '$class'})):addComponent(Target_N69819, get({This, jLabel2})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N69344) -> (get({Target_N69344, '$class'})):addPreferredGap(Target_N69344, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69351) -> (get({Target_N69351, '$class'})):addGroup(Target_N69351, (fun(Target_N69551) -> (get({Target_N69551, '$class'})):addComponent(Target_N69551, get({This, minRedJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69558) -> (get({Target_N69558, '$class'})):addComponent(Target_N69558, get({This, jLabel8})) end)((fun(Target_N69565) -> (get({Target_N69565, '$class'})):addComponent(Target_N69565, get({This, matchingPixelsJTextField}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69572) -> (get({Target_N69572, '$class'})):addComponent(Target_N69572, get({This, jLabel1})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))))) end)((fun(Target_N69358) -> (get({Target_N69358, '$class'})):addPreferredGap(Target_N69358, get({get(allbinary_java:static_key('LayoutStyle', 'ComponentPlacement')), 'RELATED'})) end)((fun(Target_N69365) -> (get({Target_N69365, '$class'})):addGroup(Target_N69365, (fun(Target_N69390) -> (get({Target_N69390, '$class'})):addComponent(Target_N69390, get({This, jComboBox1}), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE')), get(allbinary_java:static_key('GroupLayout', 'DEFAULT_SIZE')), get(allbinary_java:static_key('GroupLayout', 'PREFERRED_SIZE'))) end)((fun(Target_N69397) -> (get({Target_N69397, '$class'})):addComponent(Target_N69397, get({This, jLabel4})) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'BASELINE'}))))) end)((get({Layout, '$class'})):createSequentialGroup(Layout))))))))))))))) end)((get({Layout, '$class'})):createParallelGroup(Layout, get({get(allbinary_java:static_key('GroupLayout', 'Alignment')), 'LEADING'})))).

updateImageColorRangeResults(This, ImageAnalysisResults) ->
        ImageColorRangeResults = (get({ImageAnalysisResults, '$class'})):getImageColorRangeResults(ImageAnalysisResults),
        (get({get({This, matchingPixelsJTextField}), '$class'})):setText(get({This, matchingPixelsJTextField}), (fun(Target_N71110) -> (get({Target_N71110, '$class'})):toString(Target_N71110) end)((get({ImageColorRangeResults, '$class'})):getMatchingPixelsChecked(ImageColorRangeResults))),
        (get({get({This, totalPixelsJTextField}), '$class'})):setText(get({This, totalPixelsJTextField}), (fun(Target_N71175) -> (get({Target_N71175, '$class'})):toString(Target_N71175) end)((get({ImageColorRangeResults, '$class'})):getTotalPixelsChecked(ImageColorRangeResults))),
        (get({get({This, percentMatchingJTextField}), '$class'})):setText(get({This, percentMatchingJTextField}), (fun(Target_N71240) -> (get({Target_N71240, '$class'})):toString(Target_N71240) end)((get({ImageColorRangeResults, '$class'})):getPercent(ImageColorRangeResults))),
        ImageColorResults = (get({ImageAnalysisResults, '$class'})):getImageColorResults(ImageAnalysisResults),
        (get({get({This, avgRedJTextField}), '$class'})):setText(get({This, avgRedJTextField}), (fun(Target_N71348) -> (get({Target_N71348, '$class'})):toString(Target_N71348) end)((fun(Target_N71368) -> (get({Target_N71368, '$class'})):getAvgRed(Target_N71368) end)((get({ImageColorResults, '$class'})):getColorAverage(ImageColorResults)))),
        (get({get({This, avgGreenJTextField}), '$class'})):setText(get({This, avgGreenJTextField}), (fun(Target_N71421) -> (get({Target_N71421, '$class'})):toString(Target_N71421) end)((fun(Target_N71441) -> (get({Target_N71441, '$class'})):getAvgGreen(Target_N71441) end)((get({ImageColorResults, '$class'})):getColorAverage(ImageColorResults)))),
        (get({get({This, avgBlueJTextField}), '$class'})):setText(get({This, avgBlueJTextField}), (fun(Target_N71494) -> (get({Target_N71494, '$class'})):toString(Target_N71494) end)((fun(Target_N71514) -> (get({Target_N71514, '$class'})):getAvgBlue(Target_N71514) end)((get({ImageColorResults, '$class'})):getColorAverage(ImageColorResults)))),
        (get({get({This, minRedJTextField}), '$class'})):setText(get({This, minRedJTextField}), (fun(Target_N71567) -> (get({Target_N71567, '$class'})):toString(Target_N71567) end)((fun(Target_N71587) -> (get({Target_N71587, '$class'})):getMinRed(Target_N71587) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults)))),
        (get({get({This, minGreenJTextField}), '$class'})):setText(get({This, minGreenJTextField}), (fun(Target_N71640) -> (get({Target_N71640, '$class'})):toString(Target_N71640) end)((fun(Target_N71660) -> (get({Target_N71660, '$class'})):getMinGreen(Target_N71660) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults)))),
        (get({get({This, minBlueJTextField}), '$class'})):setText(get({This, minBlueJTextField}), (fun(Target_N71713) -> (get({Target_N71713, '$class'})):toString(Target_N71713) end)((fun(Target_N71733) -> (get({Target_N71733, '$class'})):getMinBlue(Target_N71733) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults)))),
        (get({get({This, maxRedJTextField}), '$class'})):setText(get({This, maxRedJTextField}), (fun(Target_N71786) -> (get({Target_N71786, '$class'})):toString(Target_N71786) end)((fun(Target_N71806) -> (get({Target_N71806, '$class'})):getMaxRed(Target_N71806) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults)))),
        (get({get({This, maxGreenJTextField}), '$class'})):setText(get({This, maxGreenJTextField}), (fun(Target_N71859) -> (get({Target_N71859, '$class'})):toString(Target_N71859) end)((fun(Target_N71879) -> (get({Target_N71879, '$class'})):getMaxGreen(Target_N71879) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults)))),
        (get({get({This, maxBlueJTextField}), '$class'})):setText(get({This, maxBlueJTextField}), (fun(Target_N71932) -> (get({Target_N71932, '$class'})):toString(Target_N71932) end)((fun(Target_N71952) -> (get({Target_N71952, '$class'})):getMaxBlue(Target_N71952) end)((get({ImageColorResults, '$class'})):getColorRange(ImageColorResults)))).

