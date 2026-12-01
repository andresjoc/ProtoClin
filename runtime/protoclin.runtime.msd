<?xml version='1.0' encoding='utf-8'?>
<solution name="protoclin.runtime" uuid="e32b65ea-f2b5-56db-85df-95c1956ae24c" moduleVersion="0">
  <models>
    <modelRoot type="java_classes" contentPath="${module}">
      <sourceRoot location="lib/protoclin-runtime.jar" />
    </modelRoot>
  </models>
  <facets>
    <facet type="java" compile="mps" classes="mps" ext="no">
      <classes generated="true" path="${module}/classes_gen" />
      <library location="${module}/lib/protoclin-runtime.jar" />
    </facet>
  </facets>
  <dependencies>
    <dependency reexport="false">6354ebe7-c22a-4a0f-ac54-50b52ab9b065(JDK)</dependency>
    <dependency reexport="false">8865b7a8-5271-43d3-884c-6fd1d9cfdd34(MPS.OpenAPI)</dependency>
  </dependencies>
</solution>