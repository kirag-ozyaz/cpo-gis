<!DOCTYPE qgis PUBLIC 'http://mrcc.com/qgis.dtd' 'SYSTEM'>
<qgis version="3.10.12-A Coruña" simplifyLocal="1" simplifyMaxScale="1" readOnly="0" labelsEnabled="0" simplifyAlgorithm="0" simplifyDrawingHints="1" simplifyDrawingTol="1" minScale="1e+08" styleCategories="AllStyleCategories" hasScaleBasedVisibilityFlag="0" maxScale="0">
  <flags>
    <Identifiable>1</Identifiable>
    <Removable>1</Removable>
    <Searchable>1</Searchable>
  </flags>
  <renderer-v2 symbollevels="0" type="singleSymbol" enableorderby="0" forceraster="0">
    <symbols>
      <symbol force_rhr="0" clip_to_extent="1" type="line" name="0" alpha="1">
        <layer class="SimpleLine" enabled="1" pass="0" locked="0">
          <prop k="capstyle" v="square"/>
          <prop k="customdash" v="5;2"/>
          <prop k="customdash_map_unit_scale" v="3x:0,0,0,0,0,0"/>
          <prop k="customdash_unit" v="MM"/>
          <prop k="draw_inside_polygon" v="0"/>
          <prop k="joinstyle" v="round"/>
          <prop k="line_color" v="48,128,230,255"/>
          <prop k="line_style" v="solid"/>
          <prop k="line_width" v="0.26"/>
          <prop k="line_width_unit" v="MM"/>
          <prop k="offset" v="-1.4"/>
          <prop k="offset_map_unit_scale" v="3x:0,0,0,0,0,0"/>
          <prop k="offset_unit" v="MM"/>
          <prop k="ring_filter" v="0"/>
          <prop k="use_custom_dash" v="0"/>
          <prop k="width_map_unit_scale" v="3x:0,0,0,0,0,0"/>
          <data_defined_properties>
            <Option type="Map">
              <Option type="QString" name="name" value=""/>
              <Option name="properties"/>
              <Option type="QString" name="type" value="collection"/>
            </Option>
          </data_defined_properties>
        </layer>
        <layer class="SimpleLine" enabled="1" pass="0" locked="0">
          <prop k="capstyle" v="square"/>
          <prop k="customdash" v="5;2"/>
          <prop k="customdash_map_unit_scale" v="3x:0,0,0,0,0,0"/>
          <prop k="customdash_unit" v="MM"/>
          <prop k="draw_inside_polygon" v="0"/>
          <prop k="joinstyle" v="bevel"/>
          <prop k="line_color" v="48,128,230,255"/>
          <prop k="line_style" v="solid"/>
          <prop k="line_width" v="0.26"/>
          <prop k="line_width_unit" v="MM"/>
          <prop k="offset" v="1.4"/>
          <prop k="offset_map_unit_scale" v="3x:0,0,0,0,0,0"/>
          <prop k="offset_unit" v="MM"/>
          <prop k="ring_filter" v="0"/>
          <prop k="use_custom_dash" v="0"/>
          <prop k="width_map_unit_scale" v="3x:0,0,0,0,0,0"/>
          <data_defined_properties>
            <Option type="Map">
              <Option type="QString" name="name" value=""/>
              <Option name="properties"/>
              <Option type="QString" name="type" value="collection"/>
            </Option>
          </data_defined_properties>
        </layer>
      </symbol>
    </symbols>
    <rotation/>
    <sizescale/>
  </renderer-v2>
  <customproperties>
    <property key="dualview/previewExpressions" value="Name"/>
    <property key="embeddedWidgets/count" value="0"/>
    <property key="variableNames"/>
    <property key="variableValues"/>
  </customproperties>
  <blendMode>0</blendMode>
  <featureBlendMode>0</featureBlendMode>
  <layerOpacity>1</layerOpacity>
  <SingleCategoryDiagramRenderer attributeLegend="1" diagramType="Histogram">
    <DiagramCategory penAlpha="255" barWidth="5" labelPlacementMethod="XHeight" scaleDependency="Area" scaleBasedVisibility="0" minScaleDenominator="0" lineSizeScale="3x:0,0,0,0,0,0" penColor="#000000" backgroundColor="#ffffff" opacity="1" diagramOrientation="Up" rotationOffset="270" enabled="0" sizeType="MM" maxScaleDenominator="1e+08" minimumSize="0" lineSizeType="MM" backgroundAlpha="255" penWidth="0" height="15" width="15" sizeScale="3x:0,0,0,0,0,0">
      <fontProperties style="" description="MS Shell Dlg 2,8.25,-1,5,50,0,0,0,0,0"/>
      <attribute color="#000000" label="" field=""/>
    </DiagramCategory>
  </SingleCategoryDiagramRenderer>
  <DiagramLayerSettings obstacle="0" priority="0" zIndex="0" linePlacementFlags="18" showAll="1" dist="0" placement="2">
    <properties>
      <Option type="Map">
        <Option type="QString" name="name" value=""/>
        <Option name="properties"/>
        <Option type="QString" name="type" value="collection"/>
      </Option>
    </properties>
  </DiagramLayerSettings>
  <geometryOptions geometryPrecision="0" removeDuplicateNodes="0">
    <activeChecks/>
    <checkConfiguration/>
  </geometryOptions>
  <fieldConfiguration>
    <field name="id">
      <editWidget type="Hidden">
        <config>
          <Option/>
        </config>
      </editWidget>
    </field>
    <field name="Name">
      <editWidget type="TextEdit">
        <config>
          <Option type="Map">
            <Option type="bool" name="IsMultiline" value="false"/>
            <Option type="bool" name="UseHtml" value="false"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="Description">
      <editWidget type="TextEdit">
        <config>
          <Option type="Map">
            <Option type="bool" name="IsMultiline" value="true"/>
            <Option type="bool" name="UseHtml" value="false"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="idOwner">
      <editWidget type="ValueRelation">
        <config>
          <Option type="Map">
            <Option type="bool" name="AllowMulti" value="false"/>
            <Option type="bool" name="AllowNull" value="true"/>
            <Option type="QString" name="FilterExpression" value=""/>
            <Option type="QString" name="Key" value="id"/>
            <Option type="QString" name="Layer" value="tConsumer_fb7857ce_ccc6_4ea3_8fef_3cda139866fd"/>
            <Option type="QString" name="LayerName" value="tConsumer"/>
            <Option type="QString" name="LayerProviderName" value="postgres"/>
            <Option type="QString" name="LayerSource" value="dbname='U10' host=192.168.1.33 port=5432 user='postgres' key='id' checkPrimaryKeyUnicity='1' table=&quot;Sity&quot;.&quot;tConsumer&quot; sql="/>
            <Option type="int" name="NofColumns" value="1"/>
            <Option type="bool" name="OrderByValue" value="false"/>
            <Option type="bool" name="UseCompleter" value="false"/>
            <Option type="QString" name="Value" value="Name"/>
          </Option>
        </config>
      </editWidget>
    </field>
    <field name="idType">
      <editWidget type="ValueRelation">
        <config>
          <Option type="Map">
            <Option type="bool" name="AllowMulti" value="false"/>
            <Option type="bool" name="AllowNull" value="true"/>
            <Option type="QString" name="FilterExpression" value=" &quot;idGroupBy&quot;  = 31"/>
            <Option type="QString" name="Key" value="id"/>
            <Option type="QString" name="Layer" value="tR_Classifier_4a7c0b98_5ae6_436a_98ea_a88f7d529ecb"/>
            <Option type="QString" name="LayerName" value="tR_Classifier"/>
            <Option type="QString" name="LayerProviderName" value="postgres"/>
            <Option type="QString" name="LayerSource" value="dbname='U10' host=192.168.1.33 port=5432 user='postgres' key='id' checkPrimaryKeyUnicity='1' table=&quot;Classifier&quot;.&quot;tR_Classifier&quot; sql="/>
            <Option type="int" name="NofColumns" value="1"/>
            <Option type="bool" name="OrderByValue" value="false"/>
            <Option type="bool" name="UseCompleter" value="false"/>
            <Option type="QString" name="Value" value="Name"/>
          </Option>
        </config>
      </editWidget>
    </field>
  </fieldConfiguration>
  <aliases>
    <alias index="0" name="" field="id"/>
    <alias index="1" name="Наименование" field="Name"/>
    <alias index="2" name="Описание" field="Description"/>
    <alias index="3" name="Владелец" field="idOwner"/>
    <alias index="4" name="Тип тоннеля" field="idType"/>
  </aliases>
  <excludeAttributesWMS>
    <attribute>id</attribute>
  </excludeAttributesWMS>
  <excludeAttributesWFS/>
  <defaults>
    <default applyOnUpdate="0" expression="" field="id"/>
    <default applyOnUpdate="0" expression="" field="Name"/>
    <default applyOnUpdate="0" expression="" field="Description"/>
    <default applyOnUpdate="0" expression="5" field="idOwner"/>
    <default applyOnUpdate="0" expression="" field="idType"/>
  </defaults>
  <constraints>
    <constraint constraints="3" notnull_strength="1" exp_strength="0" unique_strength="1" field="id"/>
    <constraint constraints="0" notnull_strength="0" exp_strength="0" unique_strength="0" field="Name"/>
    <constraint constraints="0" notnull_strength="0" exp_strength="0" unique_strength="0" field="Description"/>
    <constraint constraints="1" notnull_strength="2" exp_strength="0" unique_strength="0" field="idOwner"/>
    <constraint constraints="0" notnull_strength="0" exp_strength="0" unique_strength="0" field="idType"/>
  </constraints>
  <constraintExpressions>
    <constraint desc="" field="id" exp=""/>
    <constraint desc="" field="Name" exp=""/>
    <constraint desc="" field="Description" exp=""/>
    <constraint desc="" field="idOwner" exp=""/>
    <constraint desc="" field="idType" exp=""/>
  </constraintExpressions>
  <expressionfields/>
  <attributeactions>
    <defaultAction key="Canvas" value="{00000000-0000-0000-0000-000000000000}"/>
  </attributeactions>
  <attributetableconfig sortOrder="0" actionWidgetStyle="dropDown" sortExpression="">
    <columns>
      <column type="field" name="id" hidden="0" width="-1"/>
      <column type="field" name="Name" hidden="0" width="-1"/>
      <column type="field" name="Description" hidden="0" width="-1"/>
      <column type="field" name="idOwner" hidden="0" width="-1"/>
      <column type="actions" hidden="1" width="-1"/>
      <column type="field" name="idType" hidden="0" width="-1"/>
    </columns>
  </attributetableconfig>
  <conditionalstyles>
    <rowstyles/>
    <fieldstyles/>
  </conditionalstyles>
  <storedexpressions/>
  <editform tolerant="1"></editform>
  <editforminit/>
  <editforminitcodesource>0</editforminitcodesource>
  <editforminitfilepath></editforminitfilepath>
  <editforminitcode><![CDATA[# -*- coding: utf-8 -*-
"""
QGIS forms can have a Python function that is called when the form is
opened.

Use this function to add extra logic to your forms.

Enter the name of the function in the "Python Init function"
field.
An example follows:
"""
from qgis.PyQt.QtWidgets import QWidget

def my_form_open(dialog, layer, feature):
	geom = feature.geometry()
	control = dialog.findChild(QWidget, "MyLineEdit")
]]></editforminitcode>
  <featformsuppress>0</featformsuppress>
  <editorlayout>tablayout</editorlayout>
  <attributeEditorForm>
    <attributeEditorField index="1" name="Name" showLabel="1"/>
    <attributeEditorField index="2" name="Description" showLabel="1"/>
    <attributeEditorField index="3" name="idOwner" showLabel="1"/>
    <attributeEditorField index="4" name="idType" showLabel="1"/>
    <attributeEditorField index="0" name="id" showLabel="0"/>
  </attributeEditorForm>
  <editable>
    <field name="Description" editable="1"/>
    <field name="Name" editable="1"/>
    <field name="id" editable="1"/>
    <field name="idOwner" editable="1"/>
    <field name="idType" editable="1"/>
  </editable>
  <labelOnTop>
    <field name="Description" labelOnTop="0"/>
    <field name="Name" labelOnTop="0"/>
    <field name="id" labelOnTop="0"/>
    <field name="idOwner" labelOnTop="0"/>
    <field name="idType" labelOnTop="0"/>
  </labelOnTop>
  <widgets/>
  <previewExpression>"Name"</previewExpression>
  <mapTip>&lt;div class="container popup_lizmap_dd" style="width:100%;">
    
&lt;div class="before-tabs">
  
                    [% CASE
                        WHEN "Name" IS NOT NULL OR trim("Name") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Наименование&lt;/b>',
                            '&lt;div class="field">', "Name", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]

  
                    [% CASE
                        WHEN "Description" IS NOT NULL OR trim("Description") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Описание&lt;/b>',
                            '&lt;div class="field">', "Description", '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]

  
                    [% CASE
                        WHEN "idOwner" IS NOT NULL OR trim("idOwner") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Владелец&lt;/b>',
                            '&lt;div class="field">', 
                    aggregate(
                        layer:='tConsumer_fb7857ce_ccc6_4ea3_8fef_3cda139866fd',
                        aggregate:='concatenate',
                        expression:="Name",
                        filter:="id" = attribute(@parent, 'idOwner')
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]

  
                    [% CASE
                        WHEN "idType" IS NOT NULL OR trim("idType") != ''
                        THEN concat(
                            '&lt;p>', '&lt;b>Тип тоннеля&lt;/b>',
                            '&lt;div class="field">', 
                    aggregate(
                        layer:='tR_Classifier_4a7c0b98_5ae6_436a_98ea_a88f7d529ecb',
                        aggregate:='concatenate',
                        expression:="Name",
                        filter:="id" = attribute(@parent, 'idType') AND "idGroupBy"  = 31
                    ), '&lt;/div>',
                            '&lt;/p>'
                        )
                        ELSE ''
                    END %]

&lt;/div>
&lt;/div>
&lt;style>
    div.popup_lizmap_dd {
        margin: 2px;
    }
    div.popup_lizmap_dd div {
        padding: 5px;
    }
    div.popup_lizmap_dd div.tab-content{
        border: 1px solid rgba(150,150,150,0.5);
    }
    div.popup_lizmap_dd ul.nav.nav-tabs li a {
        border: 1px solid rgba(150,150,150,0.5);
        border-bottom: none;
        color: grey;
    }
    div.popup_lizmap_dd ul.nav.nav-tabs li.active a {
        color: #333333;
    }
    div.popup_lizmap_dd div.tab-content div.tab-pane div {
        border: 1px solid rgba(150,150,150,0.5);
        border-radius: 5px;
        background-color: rgba(150,150,150,0.5);
    }
    div.popup_lizmap_dd div.tab-content div.tab-pane div.field,
    div.popup_lizmap_dd div.field,
    div.popup_lizmap_dd div.tab-content div.field {
        background-color: white;
        border: 1px solid white;
    }
    div.popup_lizmap_dd div.tab-content legend {
        font-weight: bold;
        font-size: 1em !important;
        color: #333333;
        border-bottom: none;
        margin-top: 15px !important;
    }

&lt;/style>
</mapTip>
  <layerGeometryType>1</layerGeometryType>
</qgis>
