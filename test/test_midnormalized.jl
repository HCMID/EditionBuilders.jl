
@testset "Test construction of MidNormalizedBuilder" begin
    bldr = MidNormalizedBuilder("Normalized edition", "normed")
    @test supertype(typeof(bldr)) == MidBasicBuilder
end


@testset "Test collecting diplomatic text from abbr/expan choice" begin
    bldr = MidNormalizedBuilder("Normalized edition", "normed")
    doc = parsexml("<choice><abbr>Dr.</abbr><expan>Doctor</expan></choice>")    
    n = root(doc)
    @test edited_text(bldr, n) == "Doctor"
end

@testset "Test collecting diplomatic text from orig/reg choice" begin
    bldr = MidNormalizedBuilder("Normalized edition", "normed")
    doc = parsexml("<choice><orig>good</orig><reg>better</reg></choice>")    
    n = root(doc)
    @test edited_text(bldr, n) == "better"
end

@testset "Test collecting diplomatic text from sic/cor choice" begin
    bldr = MidNormalizedBuilder("Normalized edition", "normed")
    doc = parsexml("<choice><sic>speling</sic><corr>spelling</corr></choice>")    
    n = root(doc)
    @test edited_text(bldr, n) == "spelling"
end


@testset "Test rendering of word fragments" begin
bldr = MidNormalizedBuilder("Normalized edition", "normed")
    psg1 = CitablePassage(
        CtsUrn("urn:cts:lycian:tl.t3.test:1"),
        """<ab n="1"><w n="1">tidei</w></ab>"""
    )
    psg2 = CitablePassage(
        CtsUrn("urn:cts:lycian:tl.t3.test:2"),
        """<ab n="1"><w n="1">mi</w> : hrppi</ab>"""
    )
    corpus = CitableTextCorpus([psg1, psg2])
    normed = edited(bldr, corpus)
    @test normed isa CitableTextCorpus
    #@test edited = "something"
end
@testset "Test backticks around rs of type waw in normalized edition" begin
    bldr = MidNormalizedBuilder("Normalized edition", "normed")
    waw = root(parsexml("""<p>before <rs type="waw"><w>alpha</w> <w>beta</w></rs> after</p>"""))
    @test edited_text(bldr, waw) == "before `alpha beta` after"
    other = root(parsexml("""<p>before <rs type="ethnic"><w>alpha</w></rs> after</p>"""))
    @test edited_text(bldr, other) == "before alpha after"
end
