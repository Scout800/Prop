//
//  SampleData.swift
//  QuestionnaireApp
//
//  Property Listing Questionnaire
//

import Foundation

/// Contains the property listing questionnaire data
enum SampleData {
    
    /// Property Listing Questionnaire
    static let sampleQuestionnaire = Questionnaire(
        title: "Property Listing Questionnaire",
        description: "Complete this comprehensive questionnaire to document all property details for listing purposes.",
        questions: section1 + section2 + section3 + section4 + section5 + section6 + section7 + section8 + section9 + section10 + section11 + section12 + section13 + section14 + section15 + section16 + section17 + section18 + section19 + section20 + section21 + section22 + section23 + section24 + section25 + section26 + section27 + section28 + section29 + section30
    )
    
    // MARK: - Section 1: Basic Property Information
    
    static let section1: [Question] = [
        Question(text: "Full property address", type: .shortAnswer, isRequired: true, section: "Section 1: Basic Property Information"),
        Question(text: "Town/Hamlet", type: .shortAnswer, isRequired: true, section: "Section 1: Basic Property Information"),
        Question(text: "County", type: .shortAnswer, isRequired: true, section: "Section 1: Basic Property Information"),
        Question(text: "School district (full name)", type: .shortAnswer, isRequired: true, section: "Section 1: Basic Property Information"),
        Question(text: "Acreage (exact from survey OR approximate)", type: .shortAnswer, isRequired: true, section: "Section 1: Basic Property Information"),
        Question(text: "Acreage source", type: .multipleChoice, options: ["Survey", "Tax records", "Estimate"], section: "Section 1: Basic Property Information"),
        Question(text: "Property has formal name?", type: .yesNo, section: "Section 1: Basic Property Information"),
        Question(text: "If yes, property name", type: .shortAnswer, section: "Section 1: Basic Property Information"),
        Question(text: "Current use", type: .multipleChoice, options: ["Residential", "Farm", "Equestrian", "Other"], section: "Section 1: Basic Property Information"),
        Question(text: "If other current use, specify", type: .shortAnswer, section: "Section 1: Basic Property Information"),
        Question(text: "Zoning designation", type: .shortAnswer, section: "Section 1: Basic Property Information"),
    ]
    
    // MARK: - Section 2: Residence Basics
    
    static let section2: [Question] = [
        Question(text: "Total square footage", type: .shortAnswer, isRequired: true, section: "Section 2: Residence Basics"),
        Question(text: "Square footage source", type: .multipleChoice, options: ["Exact", "Approximate", "Tax records"], section: "Section 2: Residence Basics"),
        Question(text: "Number of levels (including finished basement)", type: .shortAnswer, isRequired: true, section: "Section 2: Residence Basics"),
        Question(text: "Total room count", type: .shortAnswer, section: "Section 2: Residence Basics"),
        Question(text: "Bedrooms - First floor count", type: .shortAnswer, section: "Section 2: Residence Basics"),
        Question(text: "Bedrooms - Second floor count", type: .shortAnswer, section: "Section 2: Residence Basics"),
        Question(text: "Bedrooms - Third floor count", type: .shortAnswer, section: "Section 2: Residence Basics"),
        Question(text: "Bedrooms - Lower level count", type: .shortAnswer, section: "Section 2: Residence Basics"),
        Question(text: "Bedrooms - Total count", type: .shortAnswer, isRequired: true, section: "Section 2: Residence Basics"),
        Question(text: "Full baths count", type: .shortAnswer, isRequired: true, section: "Section 2: Residence Basics"),
        Question(text: "Three-quarter baths count", type: .shortAnswer, section: "Section 2: Residence Basics"),
        Question(text: "Half baths count", type: .shortAnswer, section: "Section 2: Residence Basics"),
        Question(text: "Total bathrooms count", type: .shortAnswer, isRequired: true, section: "Section 2: Residence Basics"),
        Question(text: "Year originally built", type: .shortAnswer, isRequired: true, section: "Section 2: Residence Basics"),
        Question(text: "Architectural style", type: .multipleChoice, options: ["Colonial", "Contemporary", "Modern", "Ranch", "Cape", "Victorian", "Farmhouse", "Other"], section: "Section 2: Residence Basics"),
        Question(text: "If other architectural style, specify", type: .shortAnswer, section: "Section 2: Residence Basics"),
        Question(text: "Architect (if notable)", type: .shortAnswer, section: "Section 2: Residence Basics"),
        Question(text: "Builder (if notable)", type: .shortAnswer, section: "Section 2: Residence Basics"),
        Question(text: "Interior designer (if notable)", type: .shortAnswer, section: "Section 2: Residence Basics"),
        Question(text: "Landscape designer (if notable)", type: .shortAnswer, section: "Section 2: Residence Basics"),
    ]
    
    // MARK: - Section 3: Renovation & Update History
    
    static let section3: [Question] = [
        Question(text: "Any major renovations?", type: .yesNo, section: "Section 3: Renovation & Update History"),
        Question(text: "If yes, renovation year", type: .shortAnswer, section: "Section 3: Renovation & Update History"),
        Question(text: "Renovation scope", type: .multipleChoice, options: ["Complete", "Significant expansion", "Kitchen/baths", "Systems"], section: "Section 3: Renovation & Update History"),
        Question(text: "Renovation description", type: .longAnswer, section: "Section 3: Renovation & Update History"),
        Question(text: "Kitchen updated in last 5 years?", type: .yesNo, section: "Section 3: Renovation & Update History"),
        Question(text: "Kitchen update year and scope", type: .shortAnswer, section: "Section 3: Renovation & Update History"),
        Question(text: "Bathrooms updated in last 5 years?", type: .yesNo, section: "Section 3: Renovation & Update History"),
        Question(text: "Bathroom update year and which bathrooms", type: .shortAnswer, section: "Section 3: Renovation & Update History"),
        Question(text: "Flooring updated in last 5 years?", type: .yesNo, section: "Section 3: Renovation & Update History"),
        Question(text: "Flooring update year and where", type: .shortAnswer, section: "Section 3: Renovation & Update History"),
        Question(text: "Windows updated in last 5 years?", type: .yesNo, section: "Section 3: Renovation & Update History"),
        Question(text: "Window update year and brand", type: .shortAnswer, section: "Section 3: Renovation & Update History"),
        Question(text: "HVAC updated in last 5 years?", type: .yesNo, section: "Section 3: Renovation & Update History"),
        Question(text: "HVAC update year and details", type: .shortAnswer, section: "Section 3: Renovation & Update History"),
        Question(text: "Roof updated in last 5 years?", type: .yesNo, section: "Section 3: Renovation & Update History"),
        Question(text: "Roof update year and material", type: .shortAnswer, section: "Section 3: Renovation & Update History"),
        Question(text: "Other recent updates", type: .longAnswer, section: "Section 3: Renovation & Update History"),
        Question(text: "Original features preserved?", type: .yesNo, section: "Section 3: Renovation & Update History"),
        Question(text: "If yes, list preserved features", type: .longAnswer, section: "Section 3: Renovation & Update History"),
        Question(text: "Current condition", type: .multipleChoice, options: ["Move-in ready", "Meticulously maintained", "Needs updates"], section: "Section 3: Renovation & Update History"),
    ]
    
    // MARK: - Section 4: Exterior & Construction
    
    static let section4: [Question] = [
        Question(text: "Foundation type", type: .multipleChoice, options: ["Masonry", "Poured concrete", "Stone", "Other"], section: "Section 4: Exterior & Construction"),
        Question(text: "If other foundation type, specify", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Construction type", type: .multipleChoice, options: ["Frame", "Frame and steel", "Masonry", "Other"], section: "Section 4: Exterior & Construction"),
        Question(text: "If other construction type, specify", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Primary exterior material (cedar shingle, brick, stone type, stucco, siding brand, etc.)", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Secondary exterior materials", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Exterior color/stain", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Roof material", type: .multipleChoice, options: ["Slate", "Asphalt shingle", "Metal", "Cedar shake", "Tile", "Other"], section: "Section 4: Exterior & Construction"),
        Question(text: "If other roof material, specify", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Roof age/condition", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Chimney count", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Chimney material", type: .multipleChoice, options: ["Brick", "Stone", "Metal", "Stucco"], section: "Section 4: Exterior & Construction"),
        Question(text: "Leader/Gutter material", type: .multipleChoice, options: ["Copper", "Aluminum", "Other"], section: "Section 4: Exterior & Construction"),
        Question(text: "If other gutter material, specify", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Window brand/style (Pella, Andersen, black metal-framed, wood, vinyl)", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Front door material", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Front door has sidelights?", type: .yesNo, section: "Section 4: Exterior & Construction"),
        Question(text: "Front door has transom?", type: .yesNo, section: "Section 4: Exterior & Construction"),
        Question(text: "Front door special features", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Shutters present?", type: .yesNo, section: "Section 4: Exterior & Construction"),
        Question(text: "Shutters - functional or decorative", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Trim details", type: .shortAnswer, section: "Section 4: Exterior & Construction"),
        Question(text: "Brackets/corbels present?", type: .yesNo, section: "Section 4: Exterior & Construction"),
        Question(text: "Other architectural details", type: .longAnswer, section: "Section 4: Exterior & Construction"),
    ]
    
    // MARK: - Section 5: Approach & Setting
    
    static let section5: [Question] = [
        Question(text: "Street character", type: .multipleChoice, options: ["Cul-de-sac", "Country lane", "Main road", "Private road", "Other"], section: "Section 5: Approach & Setting"),
        Question(text: "If other street character, specify", type: .shortAnswer, section: "Section 5: Approach & Setting"),
        Question(text: "Driveway material", type: .multipleChoice, options: ["Paved", "Gravel", "Belgian block", "Oil stone", "Combination"], section: "Section 5: Approach & Setting"),
        Question(text: "Driveway material details", type: .shortAnswer, section: "Section 5: Approach & Setting"),
        Question(text: "Driveway length (short drive, long drive, etc.)", type: .shortAnswer, section: "Section 5: Approach & Setting"),
        Question(text: "Entry has gates?", type: .yesNo, section: "Section 5: Approach & Setting"),
        Question(text: "Gate material", type: .shortAnswer, section: "Section 5: Approach & Setting"),
        Question(text: "Entry has stone walls?", type: .yesNo, section: "Section 5: Approach & Setting"),
        Question(text: "Landscaped approach description", type: .longAnswer, section: "Section 5: Approach & Setting"),
        Question(text: "Circular drive?", type: .yesNo, section: "Section 5: Approach & Setting"),
        Question(text: "Motor court?", type: .yesNo, section: "Section 5: Approach & Setting"),
        Question(text: "Parking spaces count", type: .shortAnswer, section: "Section 5: Approach & Setting"),
        Question(text: "Property topography", type: .multipleChoice, options: ["Level", "Rolling", "Sloped", "Combination"], section: "Section 5: Approach & Setting"),
        Question(text: "Topography description", type: .longAnswer, section: "Section 5: Approach & Setting"),
        Question(text: "Views (select all that apply)", type: .checkbox, options: ["Pastoral", "Woodland", "Water", "Mountain", "Village", "Garden", "None notable", "Other"], section: "Section 5: Approach & Setting"),
        Question(text: "If other views, specify", type: .shortAnswer, section: "Section 5: Approach & Setting"),
        Question(text: "Privacy level", type: .multipleChoice, options: ["Very private", "Moderately private", "Open", "Neighbors visible"], section: "Section 5: Approach & Setting"),
    ]
    
    // MARK: - Section 6: Landscape Details
    
    static let section6: [Question] = [
        Question(text: "Lawn areas", type: .multipleChoice, options: ["Level lawns", "Rolling lawns", "Combination"], section: "Section 6: Landscape Details"),
        Question(text: "Lawn size/character", type: .shortAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Landscape character", type: .checkbox, options: ["Pastoral meadows", "Natural woodlands", "Formal gardens", "Native plantings", "Combination"], section: "Section 6: Landscape Details"),
        Question(text: "Landscape description", type: .longAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Mature trees on property (Oak, Maple, Dogwood, Pine, Beech, etc.)", type: .longAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Specimen plantings (notable individual trees)", type: .longAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Shrub plantings (Boxwood, Rhododendron, Hydrangea, Azalea, etc.)", type: .longAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Perennial beds present?", type: .yesNo, section: "Section 6: Landscape Details"),
        Question(text: "Perennial beds location", type: .shortAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Vegetable garden present?", type: .yesNo, section: "Section 6: Landscape Details"),
        Question(text: "Vegetable garden size", type: .shortAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Cutting garden present?", type: .yesNo, section: "Section 6: Landscape Details"),
        Question(text: "Rose garden present?", type: .yesNo, section: "Section 6: Landscape Details"),
        Question(text: "Terrace/Patio material", type: .multipleChoice, options: ["Bluestone", "Slate", "Brick", "Concrete", "Gravel", "None"], section: "Section 6: Landscape Details"),
        Question(text: "Terrace/Patio location", type: .shortAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Terrace/Patio size", type: .shortAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Walkway material", type: .shortAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Walkways connect to", type: .shortAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Stone walls present?", type: .yesNo, section: "Section 6: Landscape Details"),
        Question(text: "Stone walls character", type: .shortAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Irrigation system?", type: .yesNo, section: "Section 6: Landscape Details"),
        Question(text: "Irrigation zones count", type: .shortAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Irrigation coverage", type: .shortAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Landscape lighting?", type: .yesNo, section: "Section 6: Landscape Details"),
        Question(text: "Landscape lighting areas covered", type: .shortAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Deer fencing?", type: .yesNo, section: "Section 6: Landscape Details"),
        Question(text: "Deer fencing coverage", type: .shortAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Decorative fencing?", type: .yesNo, section: "Section 6: Landscape Details"),
        Question(text: "Decorative fencing type", type: .shortAnswer, section: "Section 6: Landscape Details"),
        Question(text: "Split rail fencing?", type: .yesNo, section: "Section 6: Landscape Details"),
        Question(text: "Board fencing?", type: .yesNo, section: "Section 6: Landscape Details"),
    ]
    
    // MARK: - Section 7: Entry Hall/Foyer
    
    static let section7: [Question] = [
        Question(text: "Entry type", type: .multipleChoice, options: ["Entrance Hall", "Foyer", "Entry Hall", "Vestibule"], section: "Section 7: Entry Hall/Foyer"),
        Question(text: "Entry flooring material", type: .shortAnswer, section: "Section 7: Entry Hall/Foyer"),
        Question(text: "Entry ceiling height (feet)", type: .shortAnswer, section: "Section 7: Entry Hall/Foyer"),
        Question(text: "Staircase visible from entry?", type: .yesNo, section: "Section 7: Entry Hall/Foyer"),
        Question(text: "Staircase description", type: .shortAnswer, section: "Section 7: Entry Hall/Foyer"),
        Question(text: "Staircase material", type: .shortAnswer, section: "Section 7: Entry Hall/Foyer"),
        Question(text: "Staircase railing", type: .shortAnswer, section: "Section 7: Entry Hall/Foyer"),
        Question(text: "Entry molding/millwork description", type: .shortAnswer, section: "Section 7: Entry Hall/Foyer"),
        Question(text: "Entry has wainscoting?", type: .yesNo, section: "Section 7: Entry Hall/Foyer"),
        Question(text: "Entry has raised paneling?", type: .yesNo, section: "Section 7: Entry Hall/Foyer"),
        Question(text: "Entry lighting", type: .checkbox, options: ["Chandelier", "Recessed", "Pendant", "Sconces"], section: "Section 7: Entry Hall/Foyer"),
        Question(text: "Coat closet in entry?", type: .yesNo, section: "Section 7: Entry Hall/Foyer"),
        Question(text: "Powder room nearby?", type: .yesNo, section: "Section 7: Entry Hall/Foyer"),
    ]
    
    // MARK: - Section 8: Formal Rooms
    
    static let section8: [Question] = [
        // Living Room
        Question(text: "Living room flooring", type: .shortAnswer, section: "Section 8: Formal Rooms - Living Room"),
        Question(text: "Living room ceiling height (feet)", type: .shortAnswer, section: "Section 8: Formal Rooms - Living Room"),
        Question(text: "Living room ceiling treatment", type: .multipleChoice, options: ["Standard", "Coffered", "Beamed", "Tray", "Vaulted"], section: "Section 8: Formal Rooms - Living Room"),
        Question(text: "Living room has fireplace?", type: .yesNo, section: "Section 8: Formal Rooms - Living Room"),
        Question(text: "Living room fireplace material", type: .shortAnswer, section: "Section 8: Formal Rooms - Living Room"),
        Question(text: "Living room fireplace mantel", type: .shortAnswer, section: "Section 8: Formal Rooms - Living Room"),
        Question(text: "Living room fireplace - gas or wood?", type: .multipleChoice, options: ["Gas", "Wood", "Both"], section: "Section 8: Formal Rooms - Living Room"),
        Question(text: "Living room has built-ins?", type: .yesNo, section: "Section 8: Formal Rooms - Living Room"),
        Question(text: "Living room built-ins description", type: .shortAnswer, section: "Section 8: Formal Rooms - Living Room"),
        Question(text: "Living room window exposure", type: .shortAnswer, section: "Section 8: Formal Rooms - Living Room"),
        Question(text: "Living room has doors to outdoor space?", type: .yesNo, section: "Section 8: Formal Rooms - Living Room"),
        Question(text: "Living room outdoor door location", type: .shortAnswer, section: "Section 8: Formal Rooms - Living Room"),
        Question(text: "Living room connects to", type: .shortAnswer, section: "Section 8: Formal Rooms - Living Room"),
        
        // Dining Room
        Question(text: "Dining room flooring", type: .shortAnswer, section: "Section 8: Formal Rooms - Dining Room"),
        Question(text: "Dining room ceiling height (feet)", type: .shortAnswer, section: "Section 8: Formal Rooms - Dining Room"),
        Question(text: "Dining room seating capacity", type: .multipleChoice, options: ["6-8", "8-10", "10-12", "12+"], section: "Section 8: Formal Rooms - Dining Room"),
        Question(text: "Dining room has built-ins?", type: .yesNo, section: "Section 8: Formal Rooms - Dining Room"),
        Question(text: "Dining room has china cabinets?", type: .yesNo, section: "Section 8: Formal Rooms - Dining Room"),
        Question(text: "Dining room other built-ins", type: .shortAnswer, section: "Section 8: Formal Rooms - Dining Room"),
        Question(text: "Dining room lighting", type: .multipleChoice, options: ["Chandelier", "Recessed", "Other"], section: "Section 8: Formal Rooms - Dining Room"),
        Question(text: "If other dining room lighting, specify", type: .shortAnswer, section: "Section 8: Formal Rooms - Dining Room"),
        Question(text: "Connection to Butler's Pantry?", type: .yesNo, section: "Section 8: Formal Rooms - Dining Room"),
    ]
    
    // MARK: - Section 9: Kitchen - Detailed
    
    static let section9: [Question] = [
        Question(text: "Kitchen designer/brand if custom (Poggenpohl, SieMatic, local custom, etc.)", type: .shortAnswer, section: "Section 9: Kitchen"),
        Question(text: "Kitchen recent renovation?", type: .yesNo, section: "Section 9: Kitchen"),
        Question(text: "Kitchen renovation year", type: .shortAnswer, section: "Section 9: Kitchen"),
        Question(text: "Kitchen layout", type: .multipleChoice, options: ["U-shape", "L-shape", "Galley", "Open concept"], section: "Section 9: Kitchen"),
        Question(text: "Cabinet style (Shaker, flat-panel, traditional, custom)", type: .shortAnswer, section: "Section 9: Kitchen"),
        Question(text: "Cabinet finish/color", type: .shortAnswer, section: "Section 9: Kitchen"),
        Question(text: "Cabinet hardware", type: .shortAnswer, section: "Section 9: Kitchen"),
        Question(text: "Countertop material (Calacatta marble, quartz brand, granite type/finish, soapstone)", type: .shortAnswer, section: "Section 9: Kitchen"),
        Question(text: "Backsplash material", type: .shortAnswer, section: "Section 9: Kitchen"),
        Question(text: "Kitchen has island?", type: .yesNo, section: "Section 9: Kitchen"),
        Question(text: "Island size", type: .shortAnswer, section: "Section 9: Kitchen"),
        Question(text: "Island seating capacity", type: .shortAnswer, section: "Section 9: Kitchen"),
        Question(text: "Sink in island?", type: .yesNo, section: "Section 9: Kitchen"),
        Question(text: "Cooktop in island?", type: .yesNo, section: "Section 9: Kitchen"),
        Question(text: "Sink count", type: .shortAnswer, section: "Section 9: Kitchen"),
        Question(text: "Sink material", type: .multipleChoice, options: ["Stainless", "Fireclay", "Composite", "Other"], section: "Section 9: Kitchen"),
        Question(text: "If other sink material, specify", type: .shortAnswer, section: "Section 9: Kitchen"),
        Question(text: "Sink configuration", type: .multipleChoice, options: ["Single", "Double", "Farmhouse"], section: "Section 9: Kitchen"),
        Question(text: "Faucet brand (Rohl, Kohler, Waterworks, etc.)", type: .shortAnswer, section: "Section 9: Kitchen"),
        
        // Appliances
        Question(text: "Refrigerator brand", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Refrigerator style", type: .multipleChoice, options: ["Built-in", "Integrated", "Freestanding"], section: "Section 9: Kitchen - Appliances"),
        Question(text: "Refrigerator size/features", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Range/Cooktop brand", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Range/Cooktop fuel", type: .multipleChoice, options: ["Gas", "Electric", "Dual fuel", "Induction"], section: "Section 9: Kitchen - Appliances"),
        Question(text: "Range/Cooktop burner count", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Range/Cooktop special features", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Wall oven brand", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Wall oven configuration", type: .multipleChoice, options: ["Single", "Double", "None"], section: "Section 9: Kitchen - Appliances"),
        Question(text: "Wall oven features", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Dishwasher brand", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Dishwasher count", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Dishwasher style", type: .multipleChoice, options: ["Standard", "Drawer-style"], section: "Section 9: Kitchen - Appliances"),
        Question(text: "Microwave brand", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Microwave placement", type: .multipleChoice, options: ["Built-in", "Drawer", "Over-range", "None"], section: "Section 9: Kitchen - Appliances"),
        Question(text: "Warming drawer present?", type: .yesNo, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Warming drawer brand", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Wine cooler/refrigerator present?", type: .yesNo, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Wine cooler brand", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Wine cooler location", type: .multipleChoice, options: ["Kitchen", "Butler's Pantry", "Other"], section: "Section 9: Kitchen - Appliances"),
        Question(text: "If other wine cooler location, specify", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Cappuccino/Coffee system present?", type: .yesNo, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Cappuccino/Coffee system brand", type: .shortAnswer, section: "Section 9: Kitchen - Appliances"),
        Question(text: "Other specialty appliances", type: .longAnswer, section: "Section 9: Kitchen - Appliances"),
        
        // Additional Features
        Question(text: "Kitchen flooring", type: .shortAnswer, section: "Section 9: Kitchen - Features"),
        Question(text: "Kitchen has recessed lighting?", type: .yesNo, section: "Section 9: Kitchen - Features"),
        Question(text: "Kitchen has pendant lighting?", type: .yesNo, section: "Section 9: Kitchen - Features"),
        Question(text: "Pendant light count", type: .shortAnswer, section: "Section 9: Kitchen - Features"),
        Question(text: "Kitchen has under-cabinet lighting?", type: .yesNo, section: "Section 9: Kitchen - Features"),
        Question(text: "Breakfast area present?", type: .yesNo, section: "Section 9: Kitchen - Features"),
        Question(text: "Breakfast area size", type: .shortAnswer, section: "Section 9: Kitchen - Features"),
        Question(text: "Breakfast area seating capacity", type: .shortAnswer, section: "Section 9: Kitchen - Features"),
        Question(text: "Breakfast area windows/features", type: .shortAnswer, section: "Section 9: Kitchen - Features"),
        Question(text: "Pantry type", type: .multipleChoice, options: ["Walk-in", "Butler's Pantry", "Standard", "None"], section: "Section 9: Kitchen - Features"),
        Question(text: "Pantry details", type: .shortAnswer, section: "Section 9: Kitchen - Features"),
        Question(text: "Kitchen has door to outdoor space?", type: .yesNo, section: "Section 9: Kitchen - Features"),
        Question(text: "Kitchen outdoor door location", type: .shortAnswer, section: "Section 9: Kitchen - Features"),
    ]
    
    // MARK: - Section 10: Butler's Pantry
    
    static let section10: [Question] = [
        Question(text: "Butler's Pantry present?", type: .yesNo, section: "Section 10: Butler's Pantry"),
        Question(text: "Butler's Pantry cabinetry", type: .shortAnswer, section: "Section 10: Butler's Pantry"),
        Question(text: "Butler's Pantry countertop material", type: .shortAnswer, section: "Section 10: Butler's Pantry"),
        Question(text: "Butler's Pantry has sink?", type: .yesNo, section: "Section 10: Butler's Pantry"),
        Question(text: "Butler's Pantry has wine cooler?", type: .yesNo, section: "Section 10: Butler's Pantry"),
        Question(text: "Butler's Pantry wine cooler brand", type: .shortAnswer, section: "Section 10: Butler's Pantry"),
        Question(text: "Butler's Pantry has refrigerator?", type: .yesNo, section: "Section 10: Butler's Pantry"),
        Question(text: "Butler's Pantry refrigerator brand", type: .shortAnswer, section: "Section 10: Butler's Pantry"),
        Question(text: "Butler's Pantry has dishwasher?", type: .yesNo, section: "Section 10: Butler's Pantry"),
        Question(text: "Butler's Pantry dishwasher brand", type: .shortAnswer, section: "Section 10: Butler's Pantry"),
        Question(text: "Butler's Pantry other appliances", type: .shortAnswer, section: "Section 10: Butler's Pantry"),
    ]
    
    // MARK: - Section 11: Family/Informal Living Spaces
    
    static let section11: [Question] = [
        Question(text: "Family room location", type: .multipleChoice, options: ["First floor", "Other"], section: "Section 11: Family/Informal Living"),
        Question(text: "If other family room location, specify", type: .shortAnswer, section: "Section 11: Family/Informal Living"),
        Question(text: "Family room size/character", type: .shortAnswer, section: "Section 11: Family/Informal Living"),
        Question(text: "Family room flooring", type: .shortAnswer, section: "Section 11: Family/Informal Living"),
        Question(text: "Family room ceiling height/treatment", type: .shortAnswer, section: "Section 11: Family/Informal Living"),
        Question(text: "Family room has fireplace?", type: .yesNo, section: "Section 11: Family/Informal Living"),
        Question(text: "Family room fireplace material", type: .shortAnswer, section: "Section 11: Family/Informal Living"),
        Question(text: "Family room fireplace - gas or wood?", type: .multipleChoice, options: ["Gas", "Wood", "Both", "N/A"], section: "Section 11: Family/Informal Living"),
        Question(text: "Family room has built-ins?", type: .yesNo, section: "Section 11: Family/Informal Living"),
        Question(text: "Family room built-ins description", type: .shortAnswer, section: "Section 11: Family/Informal Living"),
        Question(text: "Family room has door to outdoor space?", type: .yesNo, section: "Section 11: Family/Informal Living"),
        Question(text: "Family room outdoor door location", type: .shortAnswer, section: "Section 11: Family/Informal Living"),
        Question(text: "Family room connects to", type: .shortAnswer, section: "Section 11: Family/Informal Living"),
        Question(text: "Den present?", type: .yesNo, section: "Section 11: Family/Informal Living"),
        Question(text: "Den location", type: .shortAnswer, section: "Section 11: Family/Informal Living"),
        Question(text: "Great room present?", type: .yesNo, section: "Section 11: Family/Informal Living"),
        Question(text: "Great room details", type: .shortAnswer, section: "Section 11: Family/Informal Living"),
        Question(text: "Sun room/Conservatory present?", type: .yesNo, section: "Section 11: Family/Informal Living"),
        Question(text: "Sun room/Conservatory details", type: .shortAnswer, section: "Section 11: Family/Informal Living"),
        Question(text: "Other casual spaces", type: .longAnswer, section: "Section 11: Family/Informal Living"),
    ]
    
    // MARK: - Section 12: Home Office/Library
    
    static let section12: [Question] = [
        Question(text: "Office/Library present?", type: .yesNo, section: "Section 12: Home Office/Library"),
        Question(text: "Office/Library location/floor level", type: .shortAnswer, section: "Section 12: Home Office/Library"),
        Question(text: "Office/Library size", type: .shortAnswer, section: "Section 12: Home Office/Library"),
        Question(text: "Office/Library has built-ins?", type: .yesNo, section: "Section 12: Home Office/Library"),
        Question(text: "Office/Library has bookshelves?", type: .yesNo, section: "Section 12: Home Office/Library"),
        Question(text: "Office/Library has built-in desk?", type: .yesNo, section: "Section 12: Home Office/Library"),
        Question(text: "Office/Library built-in details", type: .shortAnswer, section: "Section 12: Home Office/Library"),
        Question(text: "Office/Library has fireplace?", type: .yesNo, section: "Section 12: Home Office/Library"),
        Question(text: "Office/Library flooring", type: .shortAnswer, section: "Section 12: Home Office/Library"),
        Question(text: "Office/Library window exposure/natural light", type: .shortAnswer, section: "Section 12: Home Office/Library"),
        Question(text: "Office/Library has closet?", type: .yesNo, section: "Section 12: Home Office/Library"),
    ]
    
    // MARK: - Section 13: Primary Suite - Detailed
    
    static let section13: [Question] = [
        // Primary Bedroom
        Question(text: "Primary bedroom location", type: .multipleChoice, options: ["First floor", "Second floor", "Other"], section: "Section 13: Primary Suite - Bedroom"),
        Question(text: "If other primary bedroom location, specify", type: .shortAnswer, section: "Section 13: Primary Suite - Bedroom"),
        Question(text: "Primary bedroom privacy from other bedrooms", type: .multipleChoice, options: ["Private wing", "Separate", "With others"], section: "Section 13: Primary Suite - Bedroom"),
        Question(text: "Primary bedroom size/character", type: .shortAnswer, section: "Section 13: Primary Suite - Bedroom"),
        Question(text: "Primary bedroom flooring", type: .shortAnswer, section: "Section 13: Primary Suite - Bedroom"),
        Question(text: "Primary bedroom has fireplace?", type: .yesNo, section: "Section 13: Primary Suite - Bedroom"),
        Question(text: "Primary bedroom fireplace details", type: .shortAnswer, section: "Section 13: Primary Suite - Bedroom"),
        Question(text: "Primary bedroom ceiling height (feet)", type: .shortAnswer, section: "Section 13: Primary Suite - Bedroom"),
        Question(text: "Primary bedroom ceiling treatment", type: .multipleChoice, options: ["Standard", "Tray", "Coffered", "Vaulted", "Beamed"], section: "Section 13: Primary Suite - Bedroom"),
        Question(text: "Primary bedroom has door to outdoor space?", type: .yesNo, section: "Section 13: Primary Suite - Bedroom"),
        Question(text: "Primary bedroom outdoor space type", type: .multipleChoice, options: ["Deck", "Terrace", "Balcony", "Patio", "N/A"], section: "Section 13: Primary Suite - Bedroom"),
        Question(text: "Primary bedroom window exposure/views", type: .shortAnswer, section: "Section 13: Primary Suite - Bedroom"),
        
        // Primary Closet(s)
        Question(text: "Walk-in closets count", type: .shortAnswer, section: "Section 13: Primary Suite - Closets"),
        Question(text: "Closet size(s)", type: .shortAnswer, section: "Section 13: Primary Suite - Closets"),
        Question(text: "Custom built-ins/organizer?", type: .yesNo, section: "Section 13: Primary Suite - Closets"),
        Question(text: "Closet organizer brand/type", type: .shortAnswer, section: "Section 13: Primary Suite - Closets"),
        Question(text: "Separate dressing room?", type: .yesNo, section: "Section 13: Primary Suite - Closets"),
        
        // Primary Bath
        Question(text: "Primary bath has tub?", type: .yesNo, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath tub type", type: .multipleChoice, options: ["Soaking", "Freestanding", "Jetted", "Other", "N/A"], section: "Section 13: Primary Suite - Bath"),
        Question(text: "If other tub type, specify", type: .shortAnswer, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath tub material/brand", type: .shortAnswer, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath has shower?", type: .yesNo, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath shower features (select all)", type: .checkbox, options: ["Steam", "Rain head", "Multiple heads", "Standard"], section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath shower material", type: .multipleChoice, options: ["Marble", "Tile", "Glass", "Other"], section: "Section 13: Primary Suite - Bath"),
        Question(text: "If other shower material, specify", type: .shortAnswer, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath shower size", type: .shortAnswer, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath vanity configuration", type: .multipleChoice, options: ["Single", "Double", "Separate his/hers"], section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath vanity material", type: .shortAnswer, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath vanity countertop", type: .shortAnswer, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath sink style and brand", type: .shortAnswer, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath faucet brand", type: .shortAnswer, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath toilet brand (Toto, Kohler, etc.)", type: .shortAnswer, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath has separate water closet?", type: .yesNo, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath flooring", type: .shortAnswer, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath has heated floors?", type: .yesNo, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath lighting", type: .shortAnswer, section: "Section 13: Primary Suite - Bath"),
        Question(text: "Primary bath has linen storage/closet?", type: .yesNo, section: "Section 13: Primary Suite - Bath"),
    ]
    
    // MARK: - Section 14: Additional Bedrooms
    
    static let section14: [Question] = [
        // Bedroom 2
        Question(text: "Bedroom 2 location", type: .shortAnswer, section: "Section 14: Additional Bedrooms - Bedroom 2"),
        Question(text: "Bedroom 2 size", type: .multipleChoice, options: ["Spacious", "Comfortable", "Well-proportioned", "Intimate"], section: "Section 14: Additional Bedrooms - Bedroom 2"),
        Question(text: "Bedroom 2 closet type", type: .multipleChoice, options: ["Walk-in", "Standard", "Double"], section: "Section 14: Additional Bedrooms - Bedroom 2"),
        Question(text: "Bedroom 2 en-suite or shared bath?", type: .shortAnswer, section: "Section 14: Additional Bedrooms - Bedroom 2"),
        Question(text: "Bedroom 2 special features", type: .shortAnswer, section: "Section 14: Additional Bedrooms - Bedroom 2"),
        
        // Bedroom 3
        Question(text: "Bedroom 3 location", type: .shortAnswer, section: "Section 14: Additional Bedrooms - Bedroom 3"),
        Question(text: "Bedroom 3 size", type: .shortAnswer, section: "Section 14: Additional Bedrooms - Bedroom 3"),
        Question(text: "Bedroom 3 closet type", type: .shortAnswer, section: "Section 14: Additional Bedrooms - Bedroom 3"),
        Question(text: "Bedroom 3 bath", type: .shortAnswer, section: "Section 14: Additional Bedrooms - Bedroom 3"),
        Question(text: "Bedroom 3 special features", type: .shortAnswer, section: "Section 14: Additional Bedrooms - Bedroom 3"),
        
        // Bedroom 4
        Question(text: "Bedroom 4 location", type: .shortAnswer, section: "Section 14: Additional Bedrooms - Bedroom 4"),
        Question(text: "Bedroom 4 size", type: .shortAnswer, section: "Section 14: Additional Bedrooms - Bedroom 4"),
        Question(text: "Bedroom 4 closet type", type: .shortAnswer, section: "Section 14: Additional Bedrooms - Bedroom 4"),
        Question(text: "Bedroom 4 bath", type: .shortAnswer, section: "Section 14: Additional Bedrooms - Bedroom 4"),
        Question(text: "Bedroom 4 special features", type: .shortAnswer, section: "Section 14: Additional Bedrooms - Bedroom 4"),
        
        Question(text: "Additional bedrooms (5+) details", type: .longAnswer, section: "Section 14: Additional Bedrooms"),
    ]
    
    // MARK: - Section 15: Additional Bathrooms
    
    static let section15: [Question] = [
        // Hall Bath 1
        Question(text: "Hall Bath 1 location", type: .shortAnswer, section: "Section 15: Additional Bathrooms - Hall Bath 1"),
        Question(text: "Hall Bath 1 type", type: .multipleChoice, options: ["Full", "Three-quarter", "Half"], section: "Section 15: Additional Bathrooms - Hall Bath 1"),
        Question(text: "Hall Bath 1 tub/shower configuration", type: .shortAnswer, section: "Section 15: Additional Bathrooms - Hall Bath 1"),
        Question(text: "Hall Bath 1 vanity", type: .multipleChoice, options: ["Single", "Double"], section: "Section 15: Additional Bathrooms - Hall Bath 1"),
        Question(text: "Hall Bath 1 flooring", type: .shortAnswer, section: "Section 15: Additional Bathrooms - Hall Bath 1"),
        Question(text: "Hall Bath 1 recently updated?", type: .yesNo, section: "Section 15: Additional Bathrooms - Hall Bath 1"),
        Question(text: "Hall Bath 1 update year", type: .shortAnswer, section: "Section 15: Additional Bathrooms - Hall Bath 1"),
        
        Question(text: "Additional bathrooms details", type: .longAnswer, section: "Section 15: Additional Bathrooms"),
    ]
    
    // MARK: - Section 16: Lower Level/Basement
    
    static let section16: [Question] = [
        Question(text: "Lower level finish status", type: .multipleChoice, options: ["Finished", "Partially finished", "Unfinished"], section: "Section 16: Lower Level/Basement"),
        Question(text: "Lower level ceiling height (feet)", type: .shortAnswer, section: "Section 16: Lower Level/Basement"),
        Question(text: "Walk-out or door to exterior?", type: .yesNo, section: "Section 16: Lower Level/Basement"),
        Question(text: "Recreation room present?", type: .yesNo, section: "Section 16: Lower Level/Basement"),
        Question(text: "Recreation room size/features", type: .shortAnswer, section: "Section 16: Lower Level/Basement"),
        Question(text: "Media room/Theater present?", type: .yesNo, section: "Section 16: Lower Level/Basement"),
        Question(text: "Media room/Theater features", type: .shortAnswer, section: "Section 16: Lower Level/Basement"),
        Question(text: "Lower level bedroom(s) present?", type: .yesNo, section: "Section 16: Lower Level/Basement"),
        Question(text: "Lower level bedroom count", type: .shortAnswer, section: "Section 16: Lower Level/Basement"),
        Question(text: "Lower level bathroom(s) present?", type: .yesNo, section: "Section 16: Lower Level/Basement"),
        Question(text: "Lower level bathroom type", type: .shortAnswer, section: "Section 16: Lower Level/Basement"),
        Question(text: "Exercise room/Gym present?", type: .yesNo, section: "Section 16: Lower Level/Basement"),
        Question(text: "Exercise room/Gym size", type: .shortAnswer, section: "Section 16: Lower Level/Basement"),
        Question(text: "Wine cellar/storage present?", type: .yesNo, section: "Section 16: Lower Level/Basement"),
        Question(text: "Wine cellar climate controlled?", type: .yesNo, section: "Section 16: Lower Level/Basement"),
        Question(text: "Wine cellar capacity", type: .shortAnswer, section: "Section 16: Lower Level/Basement"),
        Question(text: "Workshop present?", type: .yesNo, section: "Section 16: Lower Level/Basement"),
        Question(text: "Workshop size", type: .shortAnswer, section: "Section 16: Lower Level/Basement"),
        Question(text: "Storage areas description", type: .longAnswer, section: "Section 16: Lower Level/Basement"),
        Question(text: "Other lower level spaces", type: .longAnswer, section: "Section 16: Lower Level/Basement"),
        Question(text: "Laundry location", type: .multipleChoice, options: ["Lower level", "Other"], section: "Section 16: Lower Level/Basement"),
        Question(text: "If other laundry location, specify", type: .shortAnswer, section: "Section 16: Lower Level/Basement"),
        Question(text: "Utilities location", type: .shortAnswer, section: "Section 16: Lower Level/Basement"),
    ]
    
    // MARK: - Section 17: Laundry
    
    static let section17: [Question] = [
        Question(text: "Laundry room location", type: .shortAnswer, section: "Section 17: Laundry"),
        Question(text: "Washer/dryer included?", type: .yesNo, section: "Section 17: Laundry"),
        Question(text: "Washer/dryer brand", type: .shortAnswer, section: "Section 17: Laundry"),
        Question(text: "Utility sink present?", type: .yesNo, section: "Section 17: Laundry"),
        Question(text: "Folding/sorting area present?", type: .yesNo, section: "Section 17: Laundry"),
        Question(text: "Storage cabinets present?", type: .yesNo, section: "Section 17: Laundry"),
    ]
    
    // MARK: - Section 18: Additional Interior Features
    
    static let section18: [Question] = [
        Question(text: "Mudroom present?", type: .yesNo, section: "Section 18: Additional Interior Features"),
        Question(text: "Mudroom size", type: .shortAnswer, section: "Section 18: Additional Interior Features"),
        Question(text: "Mudroom features (select all)", type: .checkbox, options: ["Built-in storage", "Bench", "Hooks", "Cubbies"], section: "Section 18: Additional Interior Features"),
        Question(text: "Mudroom has door to garage?", type: .yesNo, section: "Section 18: Additional Interior Features"),
        Question(text: "Wet bar(s) present?", type: .yesNo, section: "Section 18: Additional Interior Features"),
        Question(text: "Wet bar location(s)", type: .shortAnswer, section: "Section 18: Additional Interior Features"),
        Question(text: "Elevator present?", type: .yesNo, section: "Section 18: Additional Interior Features"),
        Question(text: "Safe room present?", type: .yesNo, section: "Section 18: Additional Interior Features"),
        Question(text: "Wine cellar (not in basement) present?", type: .yesNo, section: "Section 18: Additional Interior Features"),
        Question(text: "Wine cellar location", type: .shortAnswer, section: "Section 18: Additional Interior Features"),
        Question(text: "Gift wrapping room present?", type: .yesNo, section: "Section 18: Additional Interior Features"),
        Question(text: "Cedar closet present?", type: .yesNo, section: "Section 18: Additional Interior Features"),
        Question(text: "Other special storage", type: .shortAnswer, section: "Section 18: Additional Interior Features"),
    ]
    
    // MARK: - Section 19: Heating System - Detailed
    
    static let section19: [Question] = [
        Question(text: "Boiler brand (Weil McLain, Buderus, Peerless, etc.)", type: .shortAnswer, section: "Section 19: Heating System"),
        Question(text: "Boiler count", type: .shortAnswer, section: "Section 19: Heating System"),
        Question(text: "Fuel type", type: .multipleChoice, options: ["Oil", "Gas", "Propane", "Electric"], section: "Section 19: Heating System"),
        Question(text: "Tank location", type: .multipleChoice, options: ["Above ground", "Underground", "Inside basement"], section: "Section 19: Heating System"),
        Question(text: "Heating system type", type: .checkbox, options: ["Hot water", "Steam", "Hydronic", "Radiant", "Forced air"], section: "Section 19: Heating System"),
        Question(text: "Zone count", type: .shortAnswer, section: "Section 19: Heating System"),
        Question(text: "First floor zone?", type: .yesNo, section: "Section 19: Heating System"),
        Question(text: "Second floor zone?", type: .yesNo, section: "Section 19: Heating System"),
        Question(text: "Other zones", type: .shortAnswer, section: "Section 19: Heating System"),
        Question(text: "Radiant floor heat present?", type: .yesNo, section: "Section 19: Heating System"),
        Question(text: "Radiant floor heat locations", type: .shortAnswer, section: "Section 19: Heating System"),
        Question(text: "Heating system age (years)", type: .shortAnswer, section: "Section 19: Heating System"),
        Question(text: "Recent service/updates", type: .shortAnswer, section: "Section 19: Heating System"),
    ]
    
    // MARK: - Section 20: Cooling System
    
    static let section20: [Question] = [
        Question(text: "Central air conditioning?", type: .yesNo, section: "Section 20: Cooling System"),
        Question(text: "Central AC brand", type: .shortAnswer, section: "Section 20: Cooling System"),
        Question(text: "Central AC zone count", type: .shortAnswer, section: "Section 20: Cooling System"),
        Question(text: "Central AC coverage", type: .multipleChoice, options: ["Whole house", "Partial"], section: "Section 20: Cooling System"),
        Question(text: "If partial AC coverage, specify areas", type: .shortAnswer, section: "Section 20: Cooling System"),
        Question(text: "Ductless mini-splits present?", type: .yesNo, section: "Section 20: Cooling System"),
        Question(text: "Mini-split brand", type: .shortAnswer, section: "Section 20: Cooling System"),
        Question(text: "Mini-split location count", type: .shortAnswer, section: "Section 20: Cooling System"),
        Question(text: "Mini-split rooms", type: .shortAnswer, section: "Section 20: Cooling System"),
        Question(text: "Window units present?", type: .yesNo, section: "Section 20: Cooling System"),
        Question(text: "Window unit count", type: .shortAnswer, section: "Section 20: Cooling System"),
        Question(text: "Whole house fan present?", type: .yesNo, section: "Section 20: Cooling System"),
        Question(text: "Geothermal system present?", type: .yesNo, section: "Section 20: Cooling System"),
        Question(text: "Geothermal system details", type: .shortAnswer, section: "Section 20: Cooling System"),
    ]
    
    // MARK: - Section 21: Electrical & Technology
    
    static let section21: [Question] = [
        Question(text: "Electric utility provider", type: .shortAnswer, section: "Section 21: Electrical & Technology"),
        Question(text: "Amperage", type: .shortAnswer, section: "Section 21: Electrical & Technology"),
        Question(text: "Panel count/locations", type: .shortAnswer, section: "Section 21: Electrical & Technology"),
        Question(text: "Generator present?", type: .yesNo, section: "Section 21: Electrical & Technology"),
        Question(text: "Generator type", type: .multipleChoice, options: ["Automatic", "Manual", "N/A"], section: "Section 21: Electrical & Technology"),
        Question(text: "Generator brand", type: .shortAnswer, section: "Section 21: Electrical & Technology"),
        Question(text: "Generator capacity (kW)", type: .shortAnswer, section: "Section 21: Electrical & Technology"),
        Question(text: "Generator fuel", type: .multipleChoice, options: ["Natural gas", "Propane", "Diesel", "N/A"], section: "Section 21: Electrical & Technology"),
        Question(text: "Solar panels present?", type: .yesNo, section: "Section 21: Electrical & Technology"),
        Question(text: "Solar system size (kW)", type: .shortAnswer, section: "Section 21: Electrical & Technology"),
        Question(text: "Solar system owned or leased?", type: .shortAnswer, section: "Section 21: Electrical & Technology"),
        Question(text: "EV charging station present?", type: .yesNo, section: "Section 21: Electrical & Technology"),
        Question(text: "EV charging station location", type: .shortAnswer, section: "Section 21: Electrical & Technology"),
        Question(text: "Security system present?", type: .yesNo, section: "Section 21: Electrical & Technology"),
        Question(text: "Security system brand", type: .shortAnswer, section: "Section 21: Electrical & Technology"),
        Question(text: "Security system features", type: .shortAnswer, section: "Section 21: Electrical & Technology"),
        Question(text: "Sound system present?", type: .yesNo, section: "Section 21: Electrical & Technology"),
        Question(text: "Sound system coverage", type: .shortAnswer, section: "Section 21: Electrical & Technology"),
        Question(text: "Sound system brand", type: .shortAnswer, section: "Section 21: Electrical & Technology"),
        Question(text: "Smart home features", type: .longAnswer, section: "Section 21: Electrical & Technology"),
        Question(text: "Central vacuum present?", type: .yesNo, section: "Section 21: Electrical & Technology"),
        Question(text: "Intercom system present?", type: .yesNo, section: "Section 21: Electrical & Technology"),
    ]
    
    // MARK: - Section 22: Water & Waste
    
    static let section22: [Question] = [
        Question(text: "Water source", type: .multipleChoice, options: ["Private well", "Municipal", "Shared well"], section: "Section 22: Water & Waste"),
        Question(text: "Well depth (feet)", type: .shortAnswer, section: "Section 22: Water & Waste"),
        Question(text: "Well GPM (gallons per minute)", type: .shortAnswer, section: "Section 22: Water & Waste"),
        Question(text: "Recent well test date", type: .shortAnswer, section: "Section 22: Water & Waste"),
        Question(text: "Water softener present?", type: .yesNo, section: "Section 22: Water & Waste"),
        Question(text: "Water softener brand", type: .shortAnswer, section: "Section 22: Water & Waste"),
        Question(text: "Water filtration present?", type: .yesNo, section: "Section 22: Water & Waste"),
        Question(text: "Water filtration type", type: .shortAnswer, section: "Section 22: Water & Waste"),
        Question(text: "UV system present?", type: .yesNo, section: "Section 22: Water & Waste"),
        Question(text: "Waste system type", type: .multipleChoice, options: ["Septic", "Municipal sewer"], section: "Section 22: Water & Waste"),
        Question(text: "Septic bedroom capacity", type: .shortAnswer, section: "Section 22: Water & Waste"),
        Question(text: "Septic system type", type: .shortAnswer, section: "Section 22: Water & Waste"),
        Question(text: "Septic year installed", type: .shortAnswer, section: "Section 22: Water & Waste"),
        Question(text: "Septic last pumped", type: .shortAnswer, section: "Section 22: Water & Waste"),
        Question(text: "Septic condition", type: .shortAnswer, section: "Section 22: Water & Waste"),
    ]
    
    // MARK: - Section 23: Garage
    
    static let section23: [Question] = [
        Question(text: "Garage type", type: .multipleChoice, options: ["Attached", "Detached", "None"], section: "Section 23: Garage"),
        Question(text: "Garage bay count", type: .shortAnswer, section: "Section 23: Garage"),
        Question(text: "Garage heated?", type: .yesNo, section: "Section 23: Garage"),
        Question(text: "Garage interior finished?", type: .yesNo, section: "Section 23: Garage"),
        Question(text: "Garage has workshop area?", type: .yesNo, section: "Section 23: Garage"),
        Question(text: "Storage above garage present?", type: .yesNo, section: "Section 23: Garage"),
        Question(text: "Storage above garage size", type: .shortAnswer, section: "Section 23: Garage"),
        Question(text: "Storage above garage access", type: .multipleChoice, options: ["Stairs", "Pull-down", "Other", "N/A"], section: "Section 23: Garage"),
        Question(text: "If other storage access, specify", type: .shortAnswer, section: "Section 23: Garage"),
        Question(text: "Garage has equipment bay?", type: .yesNo, section: "Section 23: Garage"),
        Question(text: "Garage has EV charger?", type: .yesNo, section: "Section 23: Garage"),
        Question(text: "Garage has sink?", type: .yesNo, section: "Section 23: Garage"),
        Question(text: "Other garage features", type: .shortAnswer, section: "Section 23: Garage"),
        Question(text: "Garage door type", type: .multipleChoice, options: ["Automated", "Manual"], section: "Section 23: Garage"),
        Question(text: "Garage door material", type: .shortAnswer, section: "Section 23: Garage"),
    ]
    
    // MARK: - Section 24: Outbuildings - Guest House
    
    static let section24: [Question] = [
        Question(text: "Guest house present?", type: .yesNo, section: "Section 24: Guest House"),
        Question(text: "Guest house distance/location from main house", type: .shortAnswer, section: "Section 24: Guest House"),
        Question(text: "Guest house square footage", type: .shortAnswer, section: "Section 24: Guest House"),
        Question(text: "Guest house architectural style", type: .shortAnswer, section: "Section 24: Guest House"),
        Question(text: "Guest house year built/renovated", type: .shortAnswer, section: "Section 24: Guest House"),
        Question(text: "Guest house bedroom count", type: .shortAnswer, section: "Section 24: Guest House"),
        Question(text: "Guest house bathroom count", type: .shortAnswer, section: "Section 24: Guest House"),
        Question(text: "Guest house has full kitchen?", type: .yesNo, section: "Section 24: Guest House"),
        Question(text: "Guest house has kitchenette?", type: .yesNo, section: "Section 24: Guest House"),
        Question(text: "Guest house kitchen appliances", type: .shortAnswer, section: "Section 24: Guest House"),
        Question(text: "Guest house living spaces", type: .shortAnswer, section: "Section 24: Guest House"),
        Question(text: "Guest house has heat?", type: .yesNo, section: "Section 24: Guest House"),
        Question(text: "Guest house heating type", type: .shortAnswer, section: "Section 24: Guest House"),
        Question(text: "Guest house has AC?", type: .yesNo, section: "Section 24: Guest House"),
        Question(text: "Guest house utilities", type: .multipleChoice, options: ["Separate", "Shared with main house", "N/A"], section: "Section 24: Guest House"),
        Question(text: "Guest house special features", type: .longAnswer, section: "Section 24: Guest House"),
    ]
    
    // MARK: - Section 25: Outbuildings - Pool House
    
    static let section25: [Question] = [
        Question(text: "Pool house present?", type: .yesNo, section: "Section 25: Pool House"),
        Question(text: "Pool house architect/designer", type: .shortAnswer, section: "Section 25: Pool House"),
        Question(text: "Pool house square footage", type: .shortAnswer, section: "Section 25: Pool House"),
        Question(text: "Pool house architectural details", type: .shortAnswer, section: "Section 25: Pool House"),
        Question(text: "Pool house room configuration", type: .shortAnswer, section: "Section 25: Pool House"),
        Question(text: "Pool house bathroom type", type: .multipleChoice, options: ["Full", "Half", "Outdoor shower", "None"], section: "Section 25: Pool House"),
        Question(text: "Pool house bathroom details", type: .shortAnswer, section: "Section 25: Pool House"),
        Question(text: "Pool house has kitchen/kitchenette?", type: .yesNo, section: "Section 25: Pool House"),
        Question(text: "Pool house kitchen details", type: .shortAnswer, section: "Section 25: Pool House"),
        Question(text: "Pool house heating/cooling", type: .shortAnswer, section: "Section 25: Pool House"),
        Question(text: "Pool house has fireplace?", type: .yesNo, section: "Section 25: Pool House"),
        Question(text: "Pool house special features", type: .longAnswer, section: "Section 25: Pool House"),
    ]
    
    // MARK: - Section 26: Outbuildings - Barn/Stable
    
    static let section26: [Question] = [
        Question(text: "Barn/stable present?", type: .yesNo, section: "Section 26: Barn/Stable"),
        Question(text: "Barn/stable size (sq ft or dimensions)", type: .shortAnswer, section: "Section 26: Barn/Stable"),
        Question(text: "Stall count", type: .shortAnswer, section: "Section 26: Barn/Stable"),
        Question(text: "Stall size", type: .shortAnswer, section: "Section 26: Barn/Stable"),
        Question(text: "Stall flooring", type: .multipleChoice, options: ["Mats", "Rubber pavers", "Dirt", "Other"], section: "Section 26: Barn/Stable"),
        Question(text: "If other stall flooring, specify", type: .shortAnswer, section: "Section 26: Barn/Stable"),
        Question(text: "Stall waterers", type: .multipleChoice, options: ["Automatic", "Buckets"], section: "Section 26: Barn/Stable"),
        Question(text: "Stall doors", type: .multipleChoice, options: ["Dutch doors", "Sliding", "Swing"], section: "Section 26: Barn/Stable"),
        Question(text: "Tack room present?", type: .yesNo, section: "Section 26: Barn/Stable"),
        Question(text: "Tack room size", type: .shortAnswer, section: "Section 26: Barn/Stable"),
        Question(text: "Feed room present?", type: .yesNo, section: "Section 26: Barn/Stable"),
        Question(text: "Feed room size", type: .shortAnswer, section: "Section 26: Barn/Stable"),
        Question(text: "Wash stall present?", type: .yesNo, section: "Section 26: Barn/Stable"),
        Question(text: "Wash stall has hot/cold water?", type: .yesNo, section: "Section 26: Barn/Stable"),
        Question(text: "Barn office present?", type: .yesNo, section: "Section 26: Barn/Stable"),
        Question(text: "Apartment/living space above barn?", type: .yesNo, section: "Section 26: Barn/Stable"),
        Question(text: "Barn apartment details", type: .shortAnswer, section: "Section 26: Barn/Stable"),
        Question(text: "Paddock count", type: .shortAnswer, section: "Section 26: Barn/Stable"),
        Question(text: "Paddock total acreage", type: .shortAnswer, section: "Section 26: Barn/Stable"),
        Question(text: "Pasture count", type: .shortAnswer, section: "Section 26: Barn/Stable"),
        Question(text: "Pasture total acreage", type: .shortAnswer, section: "Section 26: Barn/Stable"),
        Question(text: "Fencing type", type: .multipleChoice, options: ["Board", "Wire", "Combination"], section: "Section 26: Barn/Stable"),
        Question(text: "Arena present?", type: .multipleChoice, options: ["Indoor", "Outdoor", "Both", "None"], section: "Section 26: Barn/Stable"),
    ]
    
    // MARK: - Section 27: Equestrian Facilities - Arena
    
    static let section27: [Question] = [
        Question(text: "Indoor arena present?", type: .yesNo, section: "Section 27: Equestrian - Arena"),
        Question(text: "Indoor arena dimensions", type: .shortAnswer, section: "Section 27: Equestrian - Arena"),
        Question(text: "Indoor arena footing type", type: .shortAnswer, section: "Section 27: Equestrian - Arena"),
        Question(text: "Indoor arena has lighting?", type: .yesNo, section: "Section 27: Equestrian - Arena"),
        Question(text: "Indoor arena lighting type", type: .shortAnswer, section: "Section 27: Equestrian - Arena"),
        Question(text: "Indoor arena has viewing area?", type: .yesNo, section: "Section 27: Equestrian - Arena"),
        Question(text: "Indoor arena special features", type: .shortAnswer, section: "Section 27: Equestrian - Arena"),
        Question(text: "Outdoor arena present?", type: .yesNo, section: "Section 27: Equestrian - Arena"),
        Question(text: "Outdoor arena dimensions", type: .shortAnswer, section: "Section 27: Equestrian - Arena"),
        Question(text: "Outdoor arena footing type", type: .shortAnswer, section: "Section 27: Equestrian - Arena"),
        Question(text: "Outdoor arena has lighting?", type: .yesNo, section: "Section 27: Equestrian - Arena"),
        Question(text: "Outdoor arena fencing", type: .shortAnswer, section: "Section 27: Equestrian - Arena"),
        Question(text: "Cross-country course present?", type: .yesNo, section: "Section 27: Equestrian - Arena"),
        Question(text: "Round pen present?", type: .yesNo, section: "Section 27: Equestrian - Arena"),
        Question(text: "Other equestrian features", type: .longAnswer, section: "Section 27: Equestrian - Arena"),
    ]
    
    // MARK: - Section 28: Recreation Facilities
    
    static let section28: [Question] = [
        // Swimming Pool
        Question(text: "Swimming pool present?", type: .yesNo, section: "Section 28: Recreation - Pool"),
        Question(text: "Pool dimensions", type: .shortAnswer, section: "Section 28: Recreation - Pool"),
        Question(text: "Pool material", type: .multipleChoice, options: ["Gunite", "Vinyl", "Fiberglass", "Concrete"], section: "Section 28: Recreation - Pool"),
        Question(text: "Pool heated?", type: .yesNo, section: "Section 28: Recreation - Pool"),
        Question(text: "Pool heating type", type: .multipleChoice, options: ["Gas", "Electric", "Solar", "Heat pump", "N/A"], section: "Section 28: Recreation - Pool"),
        Question(text: "Pool cover type", type: .multipleChoice, options: ["Automatic", "Manual", "Safety cover", "None"], section: "Section 28: Recreation - Pool"),
        Question(text: "Pool salt water or chlorine?", type: .shortAnswer, section: "Section 28: Recreation - Pool"),
        Question(text: "Spa/hot tub", type: .multipleChoice, options: ["Integrated", "Separate", "None"], section: "Section 28: Recreation - Pool"),
        Question(text: "Pool surround material", type: .multipleChoice, options: ["Bluestone", "Concrete", "Pavers", "Other"], section: "Section 28: Recreation - Pool"),
        Question(text: "If other pool surround, specify", type: .shortAnswer, section: "Section 28: Recreation - Pool"),
        Question(text: "Pool surround size/character", type: .shortAnswer, section: "Section 28: Recreation - Pool"),
        Question(text: "Pool age/condition", type: .shortAnswer, section: "Section 28: Recreation - Pool"),
        Question(text: "Pool special features", type: .longAnswer, section: "Section 28: Recreation - Pool"),
        
        // Tennis Court
        Question(text: "Tennis court present?", type: .yesNo, section: "Section 28: Recreation - Tennis"),
        Question(text: "Tennis court size", type: .multipleChoice, options: ["Regulation", "Half court", "N/A"], section: "Section 28: Recreation - Tennis"),
        Question(text: "Tennis court dimensions", type: .shortAnswer, section: "Section 28: Recreation - Tennis"),
        Question(text: "Tennis court surface", type: .multipleChoice, options: ["Har-Tru", "Clay", "Hard court", "Grass", "All-weather", "N/A"], section: "Section 28: Recreation - Tennis"),
        Question(text: "Tennis court has lighting?", type: .yesNo, section: "Section 28: Recreation - Tennis"),
        Question(text: "Tennis court has fencing/ball-stop?", type: .yesNo, section: "Section 28: Recreation - Tennis"),
        Question(text: "Tennis court condition", type: .shortAnswer, section: "Section 28: Recreation - Tennis"),
        
        // Other Sports
        Question(text: "Basketball court present?", type: .yesNo, section: "Section 28: Recreation - Other Sports"),
        Question(text: "Basketball court type", type: .multipleChoice, options: ["Full court", "Half court", "N/A"], section: "Section 28: Recreation - Other Sports"),
        Question(text: "Basketball court surface", type: .shortAnswer, section: "Section 28: Recreation - Other Sports"),
        Question(text: "Pickleball court present?", type: .yesNo, section: "Section 28: Recreation - Other Sports"),
        Question(text: "Bocce court present?", type: .yesNo, section: "Section 28: Recreation - Other Sports"),
        Question(text: "Bocce court surface", type: .shortAnswer, section: "Section 28: Recreation - Other Sports"),
        Question(text: "Sport court (multi-use) present?", type: .yesNo, section: "Section 28: Recreation - Other Sports"),
        Question(text: "Sport court suitable for", type: .shortAnswer, section: "Section 28: Recreation - Other Sports"),
        Question(text: "Playground present?", type: .yesNo, section: "Section 28: Recreation - Other Sports"),
        Question(text: "Playground equipment", type: .shortAnswer, section: "Section 28: Recreation - Other Sports"),
        
        // Natural Features
        Question(text: "Trails present?", type: .yesNo, section: "Section 28: Recreation - Natural Features"),
        Question(text: "Trail length/character", type: .shortAnswer, section: "Section 28: Recreation - Natural Features"),
        Question(text: "Trails maintained?", type: .yesNo, section: "Section 28: Recreation - Natural Features"),
        Question(text: "Pond present?", type: .yesNo, section: "Section 28: Recreation - Natural Features"),
        Question(text: "Pond size", type: .shortAnswer, section: "Section 28: Recreation - Natural Features"),
        Question(text: "Pond stocked?", type: .yesNo, section: "Section 28: Recreation - Natural Features"),
        Question(text: "Pond fish types", type: .shortAnswer, section: "Section 28: Recreation - Natural Features"),
        Question(text: "Pond has dock?", type: .yesNo, section: "Section 28: Recreation - Natural Features"),
        Question(text: "Pond uses (select all)", type: .checkbox, options: ["Swimming", "Fishing", "Irrigation", "Aesthetic"], section: "Section 28: Recreation - Natural Features"),
        Question(text: "Stream/creek present?", type: .yesNo, section: "Section 28: Recreation - Natural Features"),
        Question(text: "Stream/creek character", type: .shortAnswer, section: "Section 28: Recreation - Natural Features"),
        Question(text: "Other water features", type: .longAnswer, section: "Section 28: Recreation - Natural Features"),
    ]
    
    // MARK: - Section 29: Location & Convenience
    
    static let section29: [Question] = [
        Question(text: "Neighborhood character", type: .multipleChoice, options: ["Established country homes", "Cul-de-sac", "Private community", "Village setting", "Rural", "Other"], section: "Section 29: Location & Convenience"),
        Question(text: "If other neighborhood character, specify", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Walk to village/town center?", type: .yesNo, section: "Section 29: Location & Convenience"),
        Question(text: "Walk distance to village/town", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Walking destinations", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Distance to shops/restaurants", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Distance to parks/recreation", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Distance to country club", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Distance to hospital", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Distance to library", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Nearest train station name", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Distance to train station", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Transit time to NYC", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Secondary train station name", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Distance to secondary train station", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Nearest highway", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Distance to highway", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Major routes accessible", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Nearest airport", type: .shortAnswer, section: "Section 29: Location & Convenience"),
        Question(text: "Distance/drive time to airport", type: .shortAnswer, section: "Section 29: Location & Convenience"),
    ]
    
    // MARK: - Section 30: Special Features & Context
    
    static let section30: [Question] = [
        Question(text: "Historic designation?", type: .yesNo, section: "Section 30: Special Features"),
        Question(text: "Historic designation details", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Original owner/builder", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Notable historical events", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Architectural significance", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Historical period", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Original use vs. current use", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Period details preserved", type: .longAnswer, section: "Section 30: Special Features"),
        Question(text: "Conservation easement?", type: .yesNo, section: "Section 30: Special Features"),
        Question(text: "Conservation easement details", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Agricultural designation?", type: .yesNo, section: "Section 30: Special Features"),
        Question(text: "Protected land nearby?", type: .yesNo, section: "Section 30: Special Features"),
        Question(text: "Protected land details", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "What makes this property special/unique?", type: .longAnswer, isRequired: true, section: "Section 30: Special Features"),
        Question(text: "Best feature #1 according to owner", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Best feature #2 according to owner", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Best feature #3 according to owner", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Ideal buyer profile", type: .longAnswer, section: "Section 30: Special Features"),
        Question(text: "Seasonal characteristics - Winter", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Seasonal characteristics - Spring", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Seasonal characteristics - Summer", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Seasonal characteristics - Fall", type: .shortAnswer, section: "Section 30: Special Features"),
        Question(text: "Maintenance considerations", type: .longAnswer, section: "Section 30: Special Features"),
        Question(text: "Recent improvements not yet mentioned", type: .longAnswer, section: "Section 30: Special Features"),
        Question(text: "Why is seller moving? (optional)", type: .longAnswer, section: "Section 30: Special Features"),
    ]
}
