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

The paradigm use case for this vocabulary is to organize a set of
interactive [sparklines](https://en.wikipedia.org/wiki/Sparkline) that
are embedded in a user interface to represent specific parametrizations
of mathematical functions, which in turn are fed into a dynamical model.
This entails yoking together a number of functions and their respective
parameters:

- The function that is the ultimate subject of the representation,
- An alternate representation of the function for the display (e.g.
  suppose the function used in the model is a <span class="abbr"
  title="cumulative distribution function">CDF</span>, but we want to
  show its <span class="abbr"
  title="probability mass function">PMF</span>/<span class="abbr"
  title="probability density function">PDF</span> in the interface),
- Any parameters these functions have in common,
- Any *other* function that transduces user input into a parameter
  (sub)set,
- Any additional tuning parameters for either the display or the input
  transduction.

<figure>
<pre><code>        </code></pre>
</figure>

</div>

<div id="ch.classes" class="section" rel="dct:hasPart"
resource="#ch.classes" typeof="bibo:Chapter">

## Classes

<div id="Visualization" class="section" rel="dct:hasPart"
resource="#Visualization" typeof="owl:Class">

### `Visualization`

`iivv:Visualization` is the central class of this vocabulary.

Properties:  
a

<a href="https://vocab.methodandstructure.com/visualization#position"
rev="rdfs:domain"><code>spv:position</code></a>

<a href="https://vocab.methodandstructure.com/visualization#transition"
rev="rdfs:domain"><code>spv:transition</code></a>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

<div id="Fork" class="section" rel="dct:hasPart" resource="#Fork"
typeof="owl:Class">

### `Fork`

Transitions between one `spv:State` and another are represented as a
sequence of one or more `spv:Fork` entities.

By representing the transition probabilities as a binary tree, it is
only necessary to check that the weight is a number between between 0
and 1 (or a function with a range thereof). Subsequent probabilities are
calculated relative to the remaining probability mass `1 - p`.

Properties:  
<a href="https://vocab.methodandstructure.com/visualization#function"
rev="rdfs:domain"><code>spv:function</code></a>

<a href="https://vocab.methodandstructure.com/visualization#p"
rev="rdfs:domain"><code>spv:p</code></a>

<a href="https://vocab.methodandstructure.com/visualization#q"
rev="rdfs:domain"><code>spv:q</code></a>

<a href="https://vocab.methodandstructure.com/visualization#weight"
rev="rdfs:domain"><code>spv:weight</code></a>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

<div id="Function" class="section" rel="dct:hasPart"
resource="#Function" typeof="owl:Class">

### `Function`

A representation of a mathematical function.

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

</div>

<div id="ch.properties" class="section" rel="dct:hasPart"
resource="#ch.properties" typeof="bibo:Chapter">

## Properties

<div id="sec.states" class="section" rel="dct:hasPart"
resource="#sec.states" typeof="ci:Section">

### State-Oriented

<div id="position" class="section" rel="dct:hasPart"
resource="#position"
typeof="owl:FunctionalProperty owl:DatatypeProperty">

#### `position`

Asserts the position of a `spv:State` within a serialized representation
of its network, to sidestep inconsistencies in e.g. topological sorting
algorithms.

Domain:  
<a href="https://vocab.methodandstructure.com/visualization#State"
rel="rdfs:domain"><code>spv:State</code></a>

Range:  
<a href="https://www.w3.org/TR/xmlschema11-2/#positiveInteger"
rel="rdfs:range"
resource="xsd:positiveInteger"><code>xsd:positiveInteger</code></a>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

<div id="transition" class="section" rel="dct:hasPart"
resource="#transition" typeof="owl:FunctionalProperty">

#### `transition`

Relates the `spv:State` to the root `spv:Fork` of the transition set.

If the transition is omitted, the state is interpreted as being
absorbing.

Domain:  
<a href="https://vocab.methodandstructure.com/visualization#State"
rel="rdfs:domain"><code>spv:State</code></a>

Range:  
<a href="https://vocab.methodandstructure.com/visualization#Fork"
rel="rdfs:range"><code>spv:Fork</code></a>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

</div>

<div id="sec.transitions" class="section" rel="dct:hasPart"
resource="#sec.transitions" typeof="ci:Section">

### Transition-Oriented

<div id="function" class="section" rel="dct:hasPart"
resource="#function" typeof="owl:FunctionalProperty owl:ObjectProperty">

#### `function`

The weight of a transition sets the proximate probability of the
transition being selected.

Domain:  
<a href="https://vocab.methodandstructure.com/visualization#Fork"
rel="rdfs:domain"><code>spv:Fork</code></a>

Range:  
<a href="https://vocab.methodandstructure.com/visualization#Function"
rel="rdfs:range"><code>spv:Function</code></a>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

<div id="p" class="section" rel="dct:hasPart" resource="#p"
typeof="owl:ObjectProperty owl:FunctionalProperty">

#### `p`

Relates this transition's `spv:Fork` to the subsequent `spv:State` on
the trial's success.

Domain:  
<a href="https://vocab.methodandstructure.com/visualization#Fork"
rel="rdfs:domain"><code>spv:Fork</code></a>

Range:  
<a href="https://vocab.methodandstructure.com/visualization#State"
rel="rdfs:range"><code>spv:State</code></a>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

<div id="q" class="section" rel="dct:hasPart" resource="#q"
typeof="owl:ObjectProperty owl:FunctionalProperty">

#### `q`

Relates this transition's `spv:Fork` to either a subsequent `spv:State`
or another `spv:Fork` on the trial's failure.

Domain:  
<a href="https://vocab.methodandstructure.com/visualization#Fork"
rel="rdfs:domain"><code>spv:Fork</code></a>

Range:  
<span rel="owl:unionOf" resource="_:ETSpgZ5_k7FmJOHZdDgpWK">
<a href="https://vocab.methodandstructure.com/visualization#Fork"
rel="rdf:first"><code>spv:Fork</code></a> <span rel="rdf:rest"
resource="_:EX3y_pOlyz9nU2l7pK5gjJ">∪
<a href="https://vocab.methodandstructure.com/visualization#State"
rel="rdf:first"><code>spv:State</code></a> <span rel="rdf:rest"
resource="rdf:nil"></span></span></span>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

<div id="weight" class="section" rel="dct:hasPart" resource="#weight"
typeof="owl:FunctionalProperty owl:DatatypeProperty">

#### `weight`

The weight of a transition sets the proximate probability of the
transition being selected.

Domain:  
<a href="https://vocab.methodandstructure.com/visualization#Fork"
rel="rdfs:domain"><code>spv:Fork</code></a>

Range:  
<a
href="https://vocab.methodandstructure.com/visualization#unit-interval"
rel="rdfs:range"><code>spv:unit-interval</code></a>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

</div>

</div>

<div id="ch.datatypes" class="section" rel="dct:hasPart"
resource="#ch.datatypes" typeof="bibo:Chapter">

## Data Types

<div id="unit-interval" class="section" rel="dct:hasPart"
resource="#unit-interval" typeof="rdfs:Datatype">

### `unit-interval`

A data type that represents the unit interval from 0 to 1.

Subtype of:  
<a href="https://www.w3.org/TR/xmlschema11-2/#decimal"
rel="rdfs:subClassOf"
resource="xsd:decimal"><code>xsd:decimal</code></a>

Span:  
`[`<span rel="rdf:first"><span property="xsd:minInclusive"
datatype="xsd:decimal">`0`</span></span><span rel="rdf:rest"
resource="_:EQhWEA-qTMWPDYxjT4RfsI">`, `<span rel="rdf:first"><span property="xsd:maxInclusive"
datatype="xsd:decimal">`1`</span></span><span rel="rdf:rest"
resource="rdf:nil">`]`</span></span> <span rel="owl:onDatatype"
resource="xsd:decimal"></span>

<a href="https://vocab.methodandstructure.com/visualization#"
rel="rdfs:isDefinedBy">Back to Top</a>

</div>

</div>
