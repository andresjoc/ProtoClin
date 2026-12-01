<?xml version='1.0' encoding='utf-8'?>
<solution name="protoclin.sandbox" uuid="5dae296c-90ed-5c0e-afa5-aa92ce5663cc" moduleVersion="0">
  <models>
    <modelRoot type="default" contentPath="${module}">
      <sourceRoot location="models" />
    </modelRoot>
  </models>
  <facets>
    <facet type="java" compile="mps" classes="mps" ext="no">
      <classes generated="true" path="${module}/classes_gen" />
    </facet>
    <facet type="tests" />
  </facets>
  <dependencies>
    <dependency reexport="false">e32b65ea-f2b5-56db-85df-95c1956ae24c(protoclin.runtime)</dependency>
    <dependency reexport="false">45fe6292-6f5c-5be1-ba94-0038c2856d7f(protoclin)</dependency>
  </dependencies>
</solution>