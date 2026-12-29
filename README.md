<div rel="foaf:primaryTopic" resource="#" typeof="owl:Ontology">

Author  
<a href="https://doriantaylor.com/person/dorian-taylor#me"
rel="dct:creator" typeof="foaf:Person"><span property="foaf:name">Dorian
Taylor</span></a>

Created  
December 22, 2026

Namespace URI  
[`https://vocab.methodandstructure.com/visualization#`](https://vocab.methodandstructure.com/visualization#)

Preferred Namespace Prefix  
`iivv`

<span property="rdfs:comment">The Interactive Information Visualization
Vocabulary marshals the code, data, and relevant parameters involved in
rendering such visualizations, as well as any code involved in
manipulating said parameters via user input.</span> Precisely what it
says on the tin.

The motivating use case for this vocabulary is to organize the
constituent parts of a set of interactive
[sparklines](https://en.wikipedia.org/wiki/Sparkline) that are embedded
in a user interface, that represent specific parametrizations of
mathematical functions, which in turn are fed into a dynamical model.
This entails yoking together a number of functions and their respective
parameters:

- The function that is the ultimate subject of the representation,
- An alternate representation of the function for the display (e.g.
  suppose the function used in the model is a [<span class="abbr"
  title="cumulative distribution function">CDF</span>](https://en.wikipedia.org/wiki/Cumulative_distribution_function)
  or [hazard
  function](https://en.wikipedia.org/wiki/Failure_rate#Hazard_rate), but
  we want to show its [<span class="abbr"
  title="probability mass function">PMF</span>](https://en.wikipedia.org/wiki/Probability_mass_function)/[<span class="abbr"
  title="probability density function">PDF</span>](https://en.wikipedia.org/wiki/Probability_density_function)
  in the interface),
- Any parameters these functions have in common,
- Any *other* function that transforms user input into a parameter
  (sub)set,
- Any additional tuning parameters for either the display or the input
  transformation.

The “visualizations” in this information visualization ontology need not
strictly be visual. The same ontology could just as easily describe an
aural, haptic, or even some exotic multimodal experience.

This vocabulary leans heavily on the
<a href="https://vocab.methodandstructure.com/transformation#"
rel="owl:imports" typeof="owl:Ontology">Transformation Functions
Ontology</a> for the actual function and parameter definitions, as well
as the
<a href="https://www.w3.org/TR/vocab-data-cube/" rel="owl:imports"
resource="qb:"><abbr>W3C</abbr> Data Cube Vocabulary</a> for
representations of data.

</div>

<div id="ch.classes" class="section" rel="dct:hasPart"
resource="#ch.classes" typeof="bibo:Chapter">

## Classes

<figure>
<img
src="https://vocab.methodandstructure.com/visualization-classes.png" />
</figure>

<div id="View" class="section" rel="dct:hasPart" resource="#View"
typeof="owl:Class">

### `View`

The `iivv:View` relates a subject resource to a set of functions that,
respectively, display and manipulate the display and/or the subject
itself.

Properties:  
<a href="https://vocab.methodandstructure.com/visualization#display"
rev="rdfs:domain"><code>iivv:display</code></a>

<a href="https://vocab.methodandstructure.com/visualization#gesture"
rev="rdfs:domain"><code>iivv:gesture</code></a>

<a href="https://vocab.methodandstructure.com/visualization#subject"
rev="rdfs:domain"><code>iivv:subject</code></a>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

<div id="DataView" class="section" rel="dct:hasPart"
resource="#DataView" typeof="owl:Class">

### `DataView`

An `iivv:DataView` is a representation of some instance data.

Subclass of:  
<a href="https://vocab.methodandstructure.com/visualization#View"
rel="rdfs:subClassOf"><code>iivv:View</code></a>

Property restrictions:  
<a href="https://vocab.methodandstructure.com/visualization#subject"
rel="owl:onProperty"><code>iivv:subject</code></a> ∈
<span rel="owl:allValuesFrom"> <span about="_:E7NB_lq9oipYKqeQF_6gnK"
rel="owl:unionOf"
resource="_:EPzLyFZCu9qQnp3TFplueJ">(<a href="https://www.w3.org/TR/vocab-data-cube/#datasets"
rel="rdf:first" resource="qb:DataSet"><code>qb:DataSet</code></a>
<span rel="rdf:rest" resource="_:Eg9j0WGB2mOEsI3dLI75AK">∪
<a href="https://www.w3.org/TR/vocab-data-cube/#slices" rel="rdf:first"
resource="qb:ObservationGroup"><code>qb:ObservationGroup</code></a><span rel="rdf:rest"
resource="rdf:nil">)</span> </span> </span> </span>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

<div id="FunctionView" class="section" rel="dct:hasPart"
resource="#FunctionView" typeof="owl:Class">

### `FunctionView`

An `iivv:FunctionView` represents a mathematical function.

Subclass of:  
<a href="https://vocab.methodandstructure.com/visualization#View"
rel="rdfs:subClassOf"><code>iivv:View</code></a>

Property restrictions:  
<a href="https://vocab.methodandstructure.com/visualization#subject"
rel="owl:onProperty"><code>iivv:subject</code></a> ∈
<span rel="owl:allValuesFrom"> <span about="_:E1Aj35BxvENrMFDmiQqUII"
rel="owl:unionOf"
resource="_:Ev3OowHIYV-7-K3wHLIqgI">(<a href="https://vocab.methodandstructure.com/transformation#Function"
rel="rdf:first"><code>tfo:Function</code></a> <span rel="rdf:rest"
resource="_:EaYjRwN2_7DnffecaRY7PI">∪
<a href="https://vocab.methodandstructure.com/transformation#Partial"
rel="rdf:first"><code>tfo:Partial</code></a><span rel="rdf:rest"
resource="rdf:nil">)</span> </span></span> </span>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

</div>

<div id="ch.properties" class="section" rel="dct:hasPart"
resource="#ch.properties" typeof="bibo:Chapter">

## Properties

<figure>
<img
src="https://vocab.methodandstructure.com/visualization-properties.png" />
</figure>

<div id="display" class="section" rel="dct:hasPart" resource="#display"
typeof="owl:ObjectProperty owl:FunctionalProperty">

### `display`

The view's display function.

Domain:  
<a href="https://vocab.methodandstructure.com/visualization#View"
rel="rdfs:domain"><code>iivv:View</code></a>

Range:  
<span about="_:EHN9UHAfTfcf-FIqJWKD1J" rel="owl:unionOf"
resource="_:Ev_ZTZ1dK7rtwjZjF_vZJL">(<a href="https://vocab.methodandstructure.com/transformation#Function"
rel="rdf:first"><code>tfo:Function</code></a> <span rel="rdf:rest"
resource="_:EYS6GjFo7SKeKF-ndBKtrI">∪
<a href="https://vocab.methodandstructure.com/transformation#Partial"
rel="rdf:first"><code>tfo:Partial</code></a><span rel="rdf:rest"
resource="rdf:nil">)</span> </span></span>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

<div id="gesture" class="section" rel="dct:hasPart" resource="#gesture"
typeof="owl:ObjectProperty owl:FunctionalProperty">

### `gesture`

Identifies the function that transforms a discrete gesture from user
input (e.g., a delta of pointer coordinates) into an updated parameter
set.

Domain:  
<a href="https://vocab.methodandstructure.com/visualization#View"
rel="rdfs:domain"><code>iivv:View</code></a>

Range:  
<span about="_:Ee-udR9OX6x7JqCryB16tJ" rel="owl:unionOf"
resource="_:ENZuOEhoezYEqhDnPhunUI">(<a href="https://vocab.methodandstructure.com/transformation#Function"
rel="rdf:first"><code>tfo:Function</code></a> <span rel="rdf:rest"
resource="_:EK4dkUpSZ2yQU4HfQbt-6I">∪
<a href="https://vocab.methodandstructure.com/transformation#Partial"
rel="rdf:first"><code>tfo:Partial</code></a><span rel="rdf:rest"
resource="rdf:nil">)</span> </span></span>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

<div id="subject" class="section" rel="dct:hasPart" resource="#subject"
typeof="owl:ObjectProperty owl:FunctionalProperty">

### `subject`

The view's subject resource.

Domain:  
<a href="https://vocab.methodandstructure.com/visualization#View"
rel="rdfs:domain"><code>iivv:View</code></a>

Subproperty of:  
<a
href="https://www.dublincore.org/specifications/dublin-core/dcmi-terms/#subject"
rel="rdfs:subPropertyOf"
resource="dct:subject"><code>dct:subject</code></a>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

</div>

<div id="ch.references" class="section" rel="dct:hasPart"
resource="#ch.references" typeof="bibo:Chapter">

## References

- <a
  href="https://www.dublincore.org/specifications/dublin-core/dcmi-terms/"
  resource="dct:"><span property="dct:title" rev="owl:imports"
  resource="#"><abbr>DCMI</abbr> Metadata Terms</span></a>
- <a href="https://www.w3.org/TR/vocab-data-cube/" resource="qb:"><span
  property="dct:title" rev="owl:imports" resource="#">The <abbr>RDF</abbr>
  Data Cube Vocabulary</span></a>
- [<span property="dct:title" rev="owl:imports" resource="#">The
  Transformation Functions
  Ontology</span>](https://vocab.methodandstructure.com/transformation#)

</div>
