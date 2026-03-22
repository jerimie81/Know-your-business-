-- =============================================================================
-- GEOMARKETING & LOCATION INTELLIGENCE KNOWLEDGE BASE
-- =============================================================================
-- Database: Geomarketing-Location-Intelligence-KB
-- Description: Comprehensive knowledge base for AI-powered geomarketing 
--              and location intelligence analysis
-- Created: March 2026
-- Compatible with: PostgreSQL (with PostGIS), MySQL, SQLite
-- =============================================================================

-- =============================================================================
-- TABLE: categories
-- Purpose: Main categories for organizing knowledge base content
-- =============================================================================
CREATE TABLE IF NOT EXISTS categories (
    category_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    category_description TEXT,
    parent_category_id INTEGER,
    display_order INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (parent_category_id) REFERENCES categories(category_id)
);

-- =============================================================================
-- TABLE: sources
-- Purpose: Store all sources, URLs, and references
-- =============================================================================
CREATE TABLE IF NOT EXISTS sources (
    source_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER,
    source_type VARCHAR(50) NOT NULL, -- academic, industry, tool, case_study, etc.
    title VARCHAR(500) NOT NULL,
    author VARCHAR(255),
    organization VARCHAR(255),
    publication_year INTEGER,
    url TEXT,
    doi VARCHAR(100),
    description TEXT,
    key_insights TEXT,
    relevance_score INTEGER DEFAULT 5, -- 1-10 scale
    tags TEXT, -- comma-separated tags
    date_added TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_verified DATE,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- =============================================================================
-- TABLE: methodologies
-- Purpose: Store analytical methods, models, and frameworks
-- =============================================================================
CREATE TABLE IF NOT EXISTS methodologies (
    method_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER,
    method_name VARCHAR(200) NOT NULL,
    method_type VARCHAR(100), -- gravity_model, statistical, optimization, etc.
    description TEXT,
    formula TEXT,
    parameters TEXT,
    assumptions TEXT,
    limitations TEXT,
    applications TEXT,
    implementation_tools TEXT,
    source_id INTEGER,
    complexity_level VARCHAR(20), -- beginner, intermediate, advanced
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (source_id) REFERENCES sources(source_id)
);

-- =============================================================================
-- TABLE: tools_platforms
-- Purpose: Store GIS platforms, software, and tools
-- =============================================================================
CREATE TABLE IF NOT EXISTS tools_platforms (
    tool_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER,
    tool_name VARCHAR(200) NOT NULL,
    vendor VARCHAR(200),
    tool_type VARCHAR(100), -- GIS, analytics, visualization, database, etc.
    deployment_type VARCHAR(50), -- cloud, on-premise, desktop, open-source
    pricing_model VARCHAR(100),
    key_features TEXT,
    best_for TEXT,
    limitations TEXT,
    integrations TEXT,
    learning_curve VARCHAR(50),
    url TEXT,
    documentation_url TEXT,
    source_id INTEGER,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (source_id) REFERENCES sources(source_id)
);

-- =============================================================================
-- TABLE: data_providers
-- Purpose: Store data sources and providers
-- =============================================================================
CREATE TABLE IF NOT EXISTS data_providers (
    provider_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER,
    provider_name VARCHAR(200) NOT NULL,
    data_type VARCHAR(100), -- POI, demographic, mobility, satellite, etc.
    coverage_area VARCHAR(200),
    update_frequency VARCHAR(100),
    key_attributes TEXT,
    pricing_model VARCHAR(100),
    api_available BOOLEAN DEFAULT 0,
    sample_size VARCHAR(100),
    accuracy_metrics TEXT,
    url TEXT,
    source_id INTEGER,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (source_id) REFERENCES sources(source_id)
);

-- =============================================================================
-- TABLE: case_studies
-- Purpose: Store real-world applications and case studies
-- =============================================================================
CREATE TABLE IF NOT EXISTS case_studies (
    case_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER,
    case_title VARCHAR(500) NOT NULL,
    industry VARCHAR(100),
    company_organization VARCHAR(255),
    location VARCHAR(255),
    challenge TEXT,
    solution TEXT,
    methods_used TEXT,
    tools_used TEXT,
    results TEXT,
    roi_metrics TEXT,
    lessons_learned TEXT,
    url TEXT,
    source_id INTEGER,
    case_date DATE,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (source_id) REFERENCES sources(source_id)
);

-- =============================================================================
-- TABLE: terminology
-- Purpose: Store key terms and definitions
-- =============================================================================
CREATE TABLE IF NOT EXISTS terminology (
    term_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER,
    term VARCHAR(200) NOT NULL UNIQUE,
    definition TEXT NOT NULL,
    related_terms TEXT,
    formula TEXT,
    examples TEXT,
    source_id INTEGER,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (source_id) REFERENCES sources(source_id)
);

-- =============================================================================
-- TABLE: market_data
-- Purpose: Store market size, growth, and trend data
-- =============================================================================
CREATE TABLE IF NOT EXISTS market_data (
    data_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER,
    metric_name VARCHAR(200) NOT NULL,
    metric_value VARCHAR(100),
    metric_unit VARCHAR(50),
    year INTEGER,
    forecast_year INTEGER,
    cagr VARCHAR(20),
    region VARCHAR(100),
    data_source VARCHAR(255),
    source_url TEXT,
    notes TEXT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- =============================================================================
-- TABLE: industry_applications
-- Purpose: Store industry-specific applications
-- =============================================================================
CREATE TABLE IF NOT EXISTS industry_applications (
    app_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER,
    industry VARCHAR(100) NOT NULL,
    application_area VARCHAR(200),
    use_cases TEXT,
    key_metrics TEXT,
    data_requirements TEXT,
    typical_tools TEXT,
    roi_indicators TEXT,
    challenges TEXT,
    best_practices TEXT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- =============================================================================
-- INSERT DATA: Categories
-- =============================================================================

INSERT INTO categories (category_id, category_name, category_description, display_order) VALUES
(1, 'Academic Foundations', 'Research papers, journals, and foundational theories in geomarketing and location intelligence', 1),
(2, 'Industry Reports', 'Market research reports, whitepapers, and industry analysis', 2),
(3, 'GIS Platforms', 'Geographic Information Systems and spatial analysis platforms', 3),
(4, 'Analytics Tools', 'Business intelligence and location analytics software', 4),
(5, 'Data Providers', 'Commercial and open data sources for location intelligence', 5),
(6, 'Methodologies', 'Analytical methods, models, and frameworks', 6),
(7, 'Case Studies', 'Real-world applications and success stories', 7),
(8, 'Industry Applications', 'Sector-specific applications and use cases', 8),
(9, 'Terminology', 'Key terms, definitions, and concepts', 9),
(10, 'Market Intelligence', 'Market size, trends, and competitive landscape', 10);

-- Sub-categories
INSERT INTO categories (category_name, category_description, parent_category_id, display_order) VALUES
('Foundational Theories', 'Core theories like gravity models and central place theory', 1, 1),
('Academic Journals', 'Peer-reviewed publications and research', 1, 2),
('Market Reports', 'Industry analysis and market sizing', 2, 1),
('Enterprise GIS', 'Large-scale GIS platforms', 3, 1),
('Open Source GIS', 'Free and open-source GIS tools', 3, 2),
('Cloud GIS', 'Cloud-based geospatial platforms', 3, 3),
('POI Data', 'Points of Interest data providers', 5, 1),
('Demographics', 'Population and socioeconomic data', 5, 2),
('Mobility Data', 'Foot traffic and movement data', 5, 3),
('Trade Area Models', 'Methods for defining trade areas', 6, 1),
('Spatial Statistics', 'Statistical methods for spatial data', 6, 2),
('Optimization Models', 'Location optimization techniques', 6, 3),
('Retail', 'Retail and franchise applications', 8, 1),
('Banking & Finance', 'Financial services applications', 8, 2),
('Healthcare', 'Healthcare facility planning', 8, 3),
('Real Estate', 'Commercial real estate applications', 8, 4),
('Supply Chain', 'Logistics and distribution', 8, 5),
('Telecommunications', 'Network planning and optimization', 8, 6);

-- =============================================================================
-- INSERT DATA: Sources - Academic Foundations
-- =============================================================================

INSERT INTO sources (category_id, source_type, title, author, organization, publication_year, url, description, key_insights, relevance_score, tags) VALUES
(1, 'academic', 'Reilly''s Law of Retail Gravitation', 'William J. Reilly', 'University of Texas', 1931, 'https://www.siue.edu/~bzhou/class/business_geography/markets/Reilly.html', 'Applied Newton''s law of gravity to measure retail trade between cities based on distance and population size', 'Larger cities have larger trade areas; Formula: T_ij = k(M_i × M_j)/d_ij²', 10, 'gravity model, retail, trade area, foundational'),
(1, 'academic', 'Huff Model - Defining and Estimating a Trade Area', 'David L. Huff', 'Journal of Marketing', 1964, 'https://www.scribd.com/document/665723326/Retail-Trade-Area-Analysis-Using-Huff-Model', 'Probability-based gravity model predicting likelihood of consumer patronage', 'Accounts for overlapping trade areas; Formula: P_ij = (A_j^α / d_ij^β) / Σ(A_k^α / d_ik^β)', 10, 'huff model, probability, trade area, retail'),
(1, 'academic', 'Huff Model - Programmed Solution for Approximating an Optimum Retail Location', 'David L. Huff', 'Land Economics', 1966, NULL, 'Extension of Huff model for optimal location selection', 'Provides computational approach to site selection', 9, 'huff model, optimization, site selection'),
(1, 'academic', 'Central Place Theory', 'Walter Christaller', 'Prentice Hall', 1933, NULL, 'Explains spatial arrangement, size, and number of settlements', 'Forms theoretical foundation for retail hierarchy and market areas', 10, 'central place theory, hierarchy, settlements'),
(1, 'academic', 'Spatial Economics Volume II, Applications', 'Stefano Colombo', 'Palgrave Macmillan', 2021, NULL, 'Comprehensive coverage of spatial economics applications', 'Pages 291-295 cover retail location models', 8, 'spatial economics, retail, location'),
(1, 'academic', 'Models of the Retail Location Process - A Review', 'C.S. Craig, A. Ghosh, S. McLafferty', 'Journal of Retailing', 1984, NULL, 'Comprehensive review of retail location models', 'Surveys major modeling approaches in retail geography', 9, 'retail, location models, review'),
(1, 'academic', 'The Value of a Mall and Other Insights from a Revised Central Place Model', 'A. Ghosh', 'Journal of Retailing', 1986, NULL, 'Extends central place theory to shopping mall analysis', 'Quantifies mall attractiveness factors', 8, 'mall, central place, attractiveness'),
(1, 'academic', 'Retail Market Share in a Competitive Environment', 'M.M. Hansen, C.B. Weinberg', 'Journal of Retailing', 1979, NULL, 'Market share analysis in competitive retail markets', 'Links market share to spatial competition factors', 8, 'market share, competition, retail'),
(1, 'academic', 'Retail Attraction Revisited: From Gravitation to Purchase Flows', 'J.-P. Douard, M. Heitz, G. Cliquet', 'Recherche et Applications en Marketing', 2015, NULL, 'Modern extension of retail gravitation theory', 'Applies geomarketing to purchase flow analysis', 8, 'geomarketing, purchase flows, gravitation'),
(1, 'academic', 'Le geomarketing: au service de la demarche marketing', 'J.-P. Douard, M. Heitz', 'Edition DUNOD', 2004, NULL, 'French comprehensive guide to geomarketing', 'Practical applications of geomarketing in business', 8, 'geomarketing, marketing, french'),
(1, 'academic', 'Geographic Information Systems as a Marketing Information System Technology', 'R.L. Hess, R.S. Rubin, L.A. West Jr', 'Decision Support Systems', 2004, NULL, 'Integration of GIS into marketing decision support', 'Framework for GIS-enabled marketing intelligence', 9, 'GIS, marketing, decision support'),
(1, 'academic', 'GIS, Spatial Analysis and Modeling', 'D. Maguire, M. Batty, M.F. Goodchild', 'ESRI Press', 2005, NULL, 'Comprehensive guide to GIS spatial analysis', 'Covers modeling techniques for spatial data', 9, 'GIS, spatial analysis, modeling'),
(1, 'academic', 'A Literature Review of Geomarketing Research', 'N. Ben Aissa', 'IJARIMS', 2024, NULL, 'Recent comprehensive review of geomarketing literature', 'Synthesizes current research trends and gaps', 8, 'literature review, geomarketing, research'),
(1, 'academic', 'A Critical Review of Retail Gravitation Theory and Determinants of Retail Performance', 'Multiple Authors', 'PRRES', 2003, 'https://www.prres.org/uploads/1350/2003/A-Critical-Review-of-Retail-Gravitation-Theory-and-Determinants-of-Retail-Performance.pdf', 'Critical analysis of retail gravitation models', 'Evaluates strengths and limitations of gravity models', 8, 'gravitation, retail, critical review');

-- =============================================================================
-- INSERT DATA: Sources - Industry Reports
-- =============================================================================

INSERT INTO sources (category_id, source_type, title, author, organization, publication_year, url, description, key_insights, relevance_score, tags) VALUES
(2, 'industry_report', 'Location Intelligence Market Size Report 2024-2030', 'Grand View Research', 'Grand View Research', 2024, 'https://www.grandviewresearch.com/industry-analysis/location-intelligence-market', 'Comprehensive market analysis of location intelligence industry', 'Market: $21.21B (2024) → $53.62B (2030); CAGR: 16.8%; North America: 32%+ share', 10, 'market size, location intelligence, forecast'),
(2, 'industry_report', 'Location Intelligence Market Report 2024-2033', 'IMARC Group', 'IMARC Group', 2024, 'https://www.imarcgroup.com/location-intelligence-market', 'Global location intelligence market analysis', 'Market: $21.5B (2024) → $68.8B (2033); CAGR: 13.13%', 10, 'market analysis, location intelligence, growth'),
(2, 'industry_report', 'Location Intelligence Market Analysis', 'SkyQuest Technology', 'SkyQuest', 2024, 'https://www.skyquestt.com/report/location-intelligence-market', 'Market sizing and competitive landscape', 'Market: $22.47B (2024) → $88.12B (2033); CAGR: 16.4%', 9, 'market analysis, competitive landscape'),
(2, 'industry_report', 'Location Intelligence Market Research', 'Research and Markets', 'Research and Markets', 2024, 'https://www.researchandmarkets.com/report/location-intelligence', 'IoT and AI integration in location intelligence', '27B IoT devices by 2025; AI-powered tools emerging', 9, 'IoT, AI, location intelligence'),
(2, 'industry_report', 'Geospatial Analytics Market Report', 'Markets and Markets', 'Markets and Markets', 2024, NULL, 'Geospatial analytics market trends and forecast', 'Growth driven by smart city initiatives and IoT', 8, 'geospatial, analytics, smart cities');

-- =============================================================================
-- INSERT DATA: Sources - GIS Platforms and Tools
-- =============================================================================

INSERT INTO sources (category_id, source_type, title, author, organization, publication_year, url, description, key_insights, relevance_score, tags) VALUES
(3, 'tool', 'ArcGIS Business Analyst', 'ESRI', 'ESRI', 2024, 'https://doc.arcgis.com/en/business-analyst/web/create-sites.htm', 'Enterprise GIS platform for site selection and market analysis', 'Features: Suitability analysis, trade area modeling, demographic reporting, drive-time analysis', 10, 'ESRI, ArcGIS, site selection, enterprise'),
(3, 'tool', 'ArcGIS Suitability Analysis', 'ESRI', 'ESRI', 2024, 'https://doc.arcgis.com/en/business-analyst/web/suitability-analysis.htm', 'Multi-criteria site evaluation within ArcGIS', 'Weighted scoring based on business objectives', 9, 'suitability, MCDM, site evaluation'),
(3, 'tool', 'Google Earth Engine', 'Google', 'Google', 2024, 'https://earthengine.google.com', 'Cloud-based planetary-scale geospatial analysis', 'Free for research; massive satellite data catalog; not for retail site selection', 9, 'cloud, satellite, research, planetary scale'),
(3, 'tool', 'Mapline', 'Mapline', 'Mapline', 2024, 'https://mapline.com', 'Cloud-based business mapping and territory management', 'No-code platform, rapid deployment, Geo BI dashboards', 8, 'cloud, business mapping, no-code'),
(3, 'tool', 'Maptitude', 'Caliper Corporation', 'Caliper', 2024, 'https://www.caliper.com', 'Desktop GIS for market analysis and demographic visualization', 'Strong demographic data; limited cloud capabilities', 7, 'desktop, demographics, market analysis'),
(3, 'tool', 'Global Mapper', 'Blue Marble Geographics', 'Blue Marble', 2024, 'https://www.bluemarblegeo.com', 'Versatile GIS with 300+ data formats', 'Cost-effective, LiDAR processing, terrain analysis', 8, 'versatile, LiDAR, cost-effective'),
(3, 'tool', 'QGIS', 'QGIS Community', 'Open Source', 2024, 'https://qgis.org', 'Free open-source desktop GIS', 'Extensive plugin ecosystem; QNEAT3 for network analysis', 9, 'open source, free, plugins'),
(3, 'tool', 'GeoDa', 'Luc Anselin / GeoDa Center', 'Open Source', 2024, 'https://geodacenter.github.io', 'Spatial econometrics and ESDA', 'LISA, spatial regression, desktop application', 9, 'spatial statistics, econometrics, ESDA'),
(3, 'tool', 'Mapbox', 'Mapbox', 'Mapbox', 2024, 'https://www.mapbox.com', 'Interactive mapping and web visualization', 'GL JS, WebGL rendering, real-time traffic', 8, 'web mapping, interactive, visualization'),
(3, 'tool', 'Databricks + Mosaic', 'Databricks', 'Databricks', 2024, 'https://databricks.com', 'Scalable geospatial ML on Spark', 'H3 indexing, spatial joins, Delta Lake integration', 9, 'big data, ML, cloud, scalable'),
(3, 'tool', 'Palantir Foundry', 'Palantir', 'Palantir', 2024, 'https://www.palantir.com', 'Large-scale data integration platform', 'Data fusion, ontology-based modeling; Enterprise pricing', 8, 'enterprise, data fusion, intelligence'),
(3, 'tool', 'Lyrasense', 'Lyrasense', 'Lyrasense', 2024, 'https://lyrasense.com', 'AI marketplace for GEOINT', 'Agentic AI, satellite imagery analysis, edge deployment', 8, 'AI, GEOINT, satellite, edge'),
(3, 'tool', 'BlackSky', 'BlackSky', 'BlackSky', 2024, 'https://www.blacksky.com', 'Real-time GEOINT and AI analytics', 'Spectra AI for automated analysis', 8, 'real-time, GEOINT, AI, satellite'),
(3, 'tool', 'Picterra', 'Picterra', 'Picterra', 2024, 'https://picterra.ch', 'Object detection in satellite imagery', 'ML pipelines for custom detection', 7, 'ML, satellite, object detection'),
(3, 'tool', 'GeoPandas', 'GeoPandas Community', 'Open Source', 2024, 'https://geopandas.org', 'Python library for geospatial data', 'Extends pandas with spatial operations; supports GeoJSON, Shapefile', 9, 'python, pandas, open source'),
(3, 'tool', 'PostGIS', 'PostGIS Community', 'Open Source', 2024, 'https://postgis.net', 'Spatial database extension for PostgreSQL', '300+ spatial functions; GiST indexing; OGC compliant', 10, 'database, SQL, spatial, PostgreSQL');

-- =============================================================================
-- INSERT DATA: Sources - Data Providers
-- =============================================================================

INSERT INTO sources (category_id, source_type, title, author, organization, publication_year, url, description, key_insights, relevance_score, tags) VALUES
(5, 'data_provider', 'SafeGraph Places', 'SafeGraph', 'SafeGraph', 2024, 'https://www.safegraph.com', 'POI data with building footprints and spatial hierarchy', '40M+ locations; monthly updates; rich attributes', 10, 'POI, building footprints, commercial'),
(5, 'data_provider', 'Foursquare Places', 'Foursquare', 'Foursquare', 2024, 'https://foursquare.com', 'Global POI data with check-in insights', 'Strong global coverage; user-contributed data', 9, 'POI, global, check-ins'),
(5, 'data_provider', 'HERE Technologies', 'HERE', 'HERE Technologies', 2024, 'https://www.here.com', 'Navigation-optimized location data', '120M+ POIs; route-based filtering', 9, 'POI, navigation, routing'),
(5, 'data_provider', 'Precisely', 'Precisely', 'Precisely', 2024, 'https://www.precisely.com', 'Granular POI classification and demographics', 'Building footprints; demographic enrichment', 8, 'POI, demographics, enrichment'),
(5, 'data_provider', 'TomTom', 'TomTom', 'TomTom', 2024, 'https://www.tomtom.com', 'Wide coverage POI data', 'Competitive pricing; useful attributes', 8, 'POI, navigation, competitive'),
(5, 'data_provider', 'Google Places API', 'Google', 'Google', 2024, 'https://developers.google.com/maps', 'Comprehensive POI data with photos and reviews', 'High accuracy; real-time updates', 9, 'POI, API, real-time'),
(5, 'data_provider', 'Xtract.io', 'Xtract.io', 'Xtract.io', 2024, 'https://xtract.io', 'Customizable POI with manual polygons', 'Manually drawn polygons; 30-90 day updates', 7, 'POI, custom, polygons'),
(5, 'data_provider', 'OpenStreetMap', 'OSM Foundation', 'Open Source', 2024, 'https://www.openstreetmap.org', 'Collaborative global map', 'Free; editable; community-maintained', 9, 'open source, free, community'),
(5, 'data_provider', 'Placer.ai', 'Placer.ai', 'Placer.ai', 2024, 'https://www.placer.ai', 'Location analytics and foot traffic insights', 'Visit attribution; consumer behavior', 9, 'foot traffic, analytics, retail'),
(5, 'data_provider', 'Unacast', 'Unacast', 'Unacast', 2024, 'https://www.unacast.com', 'Human mobility data', 'Machine learning enriched; privacy-compliant', 8, 'mobility, foot traffic, privacy'),
(5, 'data_provider', 'Echo Analytics', 'Echo Analytics', 'Echo Analytics', 2024, 'https://echoanalytics.com', 'Mobile location analytics', 'POI-based visit attribution', 7, 'mobility, analytics, POI'),
(5, 'data_provider', 'AlphaMap', 'AlphaMap', 'AlphaMap', 2024, 'https://alphamap.com', 'GIS analytics with smartphone panel', '130M+ smartphone panel; foot traffic', 8, 'GIS, foot traffic, panel'),
(5, 'data_provider', 'Experian Mosaic', 'Experian', 'Experian', 2024, 'https://www.experian.com', 'Geodemographic segmentation', 'Household-level lifestyle types; block-level granularity', 9, 'geodemographics, segmentation, households'),
(5, 'data_provider', 'Nielsen PRIZM Premier', 'Nielsen', 'Nielsen', 2024, 'https://www.nielsen.com', '68 distinct consumer segments', 'Zip+4 and block group level; lifestyle and behavior', 9, 'segmentation, consumer, lifestyle'),
(5, 'data_provider', 'ESRI Tapestry', 'ESRI', 'ESRI', 2024, 'https://www.esri.com', '67 distinct market segments', '14 LifeMode groups; integrates with ArcGIS', 9, 'segmentation, markets, ArcGIS'),
(5, 'data_provider', 'US Census Bureau', 'US Government', 'US Census', 2024, 'https://www.census.gov', 'Official demographic and socioeconomic data', 'ACS, Decennial Census, block groups, tracts', 10, 'census, demographics, government');

-- =============================================================================
-- INSERT DATA: Methodologies
-- =============================================================================

INSERT INTO methodologies (category_id, method_name, method_type, description, formula, parameters, assumptions, limitations, applications, implementation_tools, complexity_level) VALUES
(6, 'Huff Probability Model', 'gravity_model', 'Predicts probability of consumer patronage based on store attractiveness and distance', 'P_ij = (A_j^α / d_ij^β) / Σ(A_k^α / d_ik^β)', 'A_j=attractiveness, d_ij=distance, α=attractiveness coefficient, β=distance decay', 'Consumers are rational; attractiveness can be measured; distance is primary friction', 'Does not account for store loyalty; assumes single-purpose trips', 'Retail site selection, trade area analysis, sales forecasting', 'ArcGIS Business Analyst, R SpatialPosition', 'intermediate'),
(6, 'Reilly''s Law of Retail Gravitation', 'gravity_model', 'Determines breaking point between two competing retail centers', 'T_ij = k(M_i × M_j)/d_ij²', 'M=population/size, d=distance, k=constant', 'Two centers only; flat geography; consumer indifference', 'Limited to two competitors; ignores other factors', 'Trade area boundary determination, market share estimation', 'Manual calculation, basic GIS', 'beginner'),
(6, 'Converse Breaking-Point', 'gravity_model', 'Extension of Reilly''s Law for exact trade area boundaries', 'd_iX = d_ij / (1 + √(M_j/M_i))', 'd_iX=distance to breaking point, d_ij=distance between centers, M=population', 'Same as Reilly''s Law', 'Same limitations as Reilly', 'Trade area delineation, competitive analysis', 'GIS buffer analysis', 'beginner'),
(6, 'Suitability Analysis (MCDM)', 'optimization', 'Multi-criteria evaluation for optimal location selection', 'Weighted score = Σ(w_i × s_i)', 'w_i=weight for criterion i, s_i=score for criterion i', 'Criteria are independent; weights reflect true importance', 'Subjectivity in weighting; criteria may interact', 'Site selection, facility location, land use planning', 'ArcGIS, QGIS, AHP tools', 'intermediate'),
(6, 'Spatial Autocorrelation (Moran''s I)', 'spatial_statistics', 'Measures similarity of values at nearby locations', 'I = (n/W) × ΣΣ w_ij(x_i - x̄)(x_j - x̄) / Σ(x_i - x̄)²', 'n=features, W=sum of weights, w_ij=spatial weight, x=attribute value', 'Spatial relationships are correctly specified; minimum 30 features', 'Sensitive to spatial weights definition; assumes stationarity', 'Cluster detection, pattern analysis, hotspot identification', 'ArcGIS, GeoDa, R spdep', 'advanced'),
(6, 'Getis-Ord Gi* Hotspot Analysis', 'spatial_statistics', 'Identifies statistically significant hotspots and cold spots', 'Gi* statistic with z-scores and p-values', 'Distance band or k-nearest neighbors', 'Features have at least one neighbor; no feature has all others as neighbors', 'Results depend on conceptualization of spatial relationships', 'Crime hotspots, disease clusters, sales performance analysis', 'ArcGIS, GeoDa, R', 'advanced'),
(6, 'Geographically Weighted Regression', 'spatial_statistics', 'Accounts for spatial heterogeneity in regression relationships', 'Local regression coefficients vary by location', 'Bandwidth, kernel type', 'Relationships vary smoothly across space', 'Computationally intensive; bandwidth selection critical', 'Hedonic pricing, local market analysis', 'ArcGIS, R GWmodel, GWR4', 'advanced'),
(6, 'Maximal Covering Location Problem (MCLP)', 'optimization', 'Maximizes population covered within specified distance', 'Maximize Σ a_i × y_i subject to coverage constraints', 'a_i=population at demand point i, y_i=coverage binary variable', 'Facilities have unlimited capacity; binary coverage', 'Simplistic coverage model; ignores capacity constraints', 'Emergency services, facility location, retail network', 'GAMS, LINGO, Python PuLP', 'advanced'),
(6, 'Location Set Covering Problem (LSCP)', 'optimization', 'Minimizes number of facilities to cover all demand', 'Minimize Σ x_j subject to full coverage', 'x_j=facility location binary', 'All demand must be covered', 'May result in excessive facilities', 'Emergency services, essential facility placement', 'GAMS, LINGO, optimization solvers', 'advanced'),
(6, 'Drive Time Analysis', 'network_analysis', 'Calculates areas reachable within specified time using road networks', 'Network-based service areas', 'Road network data, travel speeds', 'Network data is accurate; speeds reflect reality', 'Traffic variations; temporary road closures', 'Trade area definition, service coverage, accessibility', 'ArcGIS Network Analyst, HERE API', 'intermediate'),
(6, 'Isochrone Analysis', 'network_analysis', 'Lines connecting points of equal travel time', 'Time-based contours from origin point(s)', 'Travel mode, speed profiles', 'Constant travel speeds; network connectivity', 'Simplifies real-world travel complexity', 'Accessibility analysis, catchment areas', 'Mapbox, HERE, OpenRouteService', 'intermediate');

-- =============================================================================
-- INSERT DATA: Tools and Platforms Detail
-- =============================================================================

INSERT INTO tools_platforms (category_id, tool_name, vendor, tool_type, deployment_type, pricing_model, key_features, best_for, limitations, learning_curve, url, documentation_url) VALUES
(3, 'ArcGIS Pro', 'ESRI', 'GIS', 'desktop', 'Subscription/Perpetual', 'Advanced editing, 3D analysis, Python integration, ModelBuilder', 'Enterprise GIS, complex analysis, cartography', 'High cost, steep learning curve', 'Steep', 'https://www.esri.com/arcgis-pro', 'https://pro.arcgis.com'),
(3, 'ArcGIS Online', 'ESRI', 'GIS', 'cloud', 'Subscription', 'Web mapping, collaboration, hosted data, apps', 'Web publishing, sharing, field data collection', 'Credit-based pricing, internet dependent', 'Moderate', 'https://www.arcgis.com', 'https://doc.arcgis.com'),
(3, 'QGIS', 'Open Source', 'GIS', 'desktop', 'Free', 'Comprehensive GIS, 300+ plugins, GRASS integration', 'Budget-conscious, education, research', 'No official support, less enterprise integration', 'Moderate', 'https://qgis.org', 'https://docs.qgis.org'),
(4, 'Tableau', 'Salesforce', 'analytics', 'desktop/cloud', 'Subscription', 'Interactive dashboards, spatial joins, map layers', 'Business intelligence, executive reporting', 'Limited advanced geoprocessing', 'Easy', 'https://www.tableau.com', 'https://help.tableau.com'),
(4, 'Power BI', 'Microsoft', 'analytics', 'cloud', 'Subscription', 'Azure Maps integration, drill-through, DAX', 'Microsoft ecosystem integration', 'Basic mapping capabilities', 'Easy', 'https://powerbi.microsoft.com', 'https://docs.microsoft.com/power-bi'),
(4, 'Looker', 'Google', 'analytics', 'cloud', 'Subscription', 'Semantic layer, Git integration, embedded analytics', 'Data governance, enterprise BI', 'Requires SQL knowledge', 'Moderate', 'https://looker.com', 'https://cloud.google.com/looker'),
(3, 'Cesium', 'Cesium GS', '3D GIS', 'cloud', 'Open Source/Commercial', '3D globes, photogrammetry, time-dynamic', '3D visualization, digital twins', 'Resource intensive', 'Advanced', 'https://cesium.com', 'https://cesium.com/docs'),
(3, 'Deck.gl', 'Uber', 'visualization', 'open-source', 'Free', 'Large-scale data visualization, WebGL, layers', 'Big data visualization, custom apps', 'Requires JavaScript knowledge', 'Advanced', 'https://deck.gl', 'https://deck.gl/docs'),
(3, 'Kepler.gl', 'Uber', 'visualization', 'open-source', 'Free', 'Drag-and-drop, time playback, 3D, export', 'Exploratory analysis, prototyping', 'Not for production apps', 'Easy', 'https://kepler.gl', 'https://docs.kepler.gl'),
(3, 'GeoServer', 'Open Source', 'GIS server', 'open-source', 'Free', 'OGC compliant, WMS/WFS/WCS, styling', 'Open geospatial infrastructure', 'Requires IT expertise', 'Advanced', 'http://geoserver.org', 'http://docs.geoserver.org');

-- =============================================================================
-- INSERT DATA: Data Providers Detail
-- =============================================================================

INSERT INTO data_providers (category_id, provider_name, data_type, coverage_area, update_frequency, key_attributes, pricing_model, api_available, sample_size, accuracy_metrics, url) VALUES
(5, 'SafeGraph', 'POI', 'Global', 'Monthly', 'Building footprints, spatial hierarchy, visit patterns, brands', 'Per record/Subscription', 1, '40M+ locations', 'High precision', 'https://www.safegraph.com'),
(5, 'Foursquare', 'POI', 'Global', 'Real-time', 'Check-ins, tips, photos, categories, hours', 'API credits', 1, '100M+ places', 'User-contributed accuracy', 'https://foursquare.com'),
(5, 'HERE', 'POI/Navigation', 'Global', 'Regular', '120M+ POIs, routing data, traffic, speed limits', 'Enterprise licensing', 1, '120M+ POIs', 'Navigation-grade', 'https://www.here.com'),
(5, 'Google Places', 'POI', 'Global', 'Real-time', 'Reviews, photos, hours, popular times, attributes', 'Pay-per-use', 1, '200M+ places', 'High accuracy', 'https://developers.google.com/maps'),
(5, 'Placer.ai', 'Mobility', 'US primarily', 'Daily', 'Foot traffic, dwell time, cross-shopping, demographics', 'SaaS subscription', 1, 'Panel-based', 'Representative panel', 'https://www.placer.ai'),
(5, 'Unacast', 'Mobility', 'Global', 'Daily', 'Human mobility, device movement patterns', 'Data licensing', 1, 'Billions of observations', 'ML-validated', 'https://www.unacast.com'),
(5, 'Experian', 'Demographics', 'US/UK/Global', 'Quarterly', 'Mosaic segments, household income, credit data', 'Subscription', 1, 'Household-level', 'Statistically validated', 'https://www.experian.com'),
(5, 'Nielsen', 'Demographics', 'US primarily', 'Annual', 'PRIZM segments, consumer behavior, media habits', 'Subscription', 1, 'Zip+4 level', 'Representative samples', 'https://www.nielsen.com'),
(5, 'US Census Bureau', 'Demographics', 'US', 'Decennial/Annual ACS', 'Population, housing, income, education, employment', 'Free', 1, 'Full population', 'Official statistics', 'https://www.census.gov'),
(5, 'OpenStreetMap', 'POI/Roads', 'Global', 'Continuous', 'Roads, buildings, POIs, boundaries, land use', 'Free', 1, 'Community-contributed', 'Variable by region', 'https://www.openstreetmap.org'),
(5, 'Maxar', 'Satellite', 'Global', 'Daily', 'High-resolution imagery, 3D data, change detection', 'Per image/Subscription', 1, 'Archive + tasking', 'Sub-meter resolution', 'https://www.maxar.com'),
(5, 'Planet Labs', 'Satellite', 'Global', 'Daily', 'Daily coverage, medium resolution, monitoring', 'Subscription', 1, 'Daily global', '3-5m resolution', 'https://www.planet.com');

-- =============================================================================
-- INSERT DATA: Case Studies
-- =============================================================================

INSERT INTO case_studies (category_id, case_title, industry, company_organization, location, challenge, solution, methods_used, tools_used, results, roi_metrics, lessons_learned) VALUES
(7, 'Starbucks Location Strategy', 'Retail', 'Starbucks', 'Global', 'Optimizing store placement in saturated markets', 'Data-driven site selection using demographics, traffic, and competition', 'Huff Model, Trade Area Analysis, Cannibalization Analysis', 'ArcGIS, Internal BI', 'Optimized network performance, reduced cannibalization', 'Increased same-store sales', 'Balance density with market potential'),
(7, 'Walmart Distribution Network', 'Retail/Logistics', 'Walmart', 'US', 'Minimizing distribution costs while maintaining service levels', 'Network optimization using facility location models', 'MCLP, Gravity Models, Transportation Optimization', 'JDA, Custom optimization', 'Reduced transportation costs, faster delivery', '15% cost reduction', 'Central distribution with regional hubs'),
(7, 'Hospital Network Expansion', 'Healthcare', 'Regional Health System', 'Midwest US', 'Identifying underserved areas for new facilities', 'GIS-based accessibility analysis and demand modeling', 'Drive Time Analysis, Population Density, Service Gaps', 'ArcGIS, Census Data', 'Strategic facility placement, improved access', 'Reduced travel time for patients', 'Focus on accessibility, not just population'),
(7, 'Bank Branch Optimization', 'Banking', 'National Bank', 'US', 'Right-sizing branch network in digital era', 'Customer proximity analysis and transaction migration', 'Trade Area Analysis, Customer Segmentation, Channel Migration', 'ArcGIS, Internal CRM', 'Optimized branch footprint, digital investment focus', '20% cost reduction', 'Branches still matter for high-value interactions'),
(7, '5G Cell Tower Deployment', 'Telecommunications', 'Major Carrier', 'US', 'Rapid 5G rollout with optimal coverage', 'RF planning integrated with demographic demand', 'Coverage Analysis, Capacity Planning, Site Selection', 'Atoll, GIS, Internal tools', 'Accelerated deployment, optimal coverage', 'Faster time-to-market', 'Balance coverage with capacity needs'),
(7, 'Convenience Store Expansion', 'Retail', 'Regional Chain', 'Illinois', 'Finding optimal locations for new stores', 'Multi-criteria suitability analysis with traffic patterns', 'Suitability Analysis, Traffic Analysis, Competition Mapping', 'ArcGIS Business Analyst', 'Identified 3 high-potential sites', 'Projected 25% ROI', 'Traffic and demographics critical for C-stores'),
(7, 'Fire Station Location Optimization', 'Public Safety', 'City of Birjand', 'Iran', 'Improving emergency response coverage', 'Mathematical optimization of station placement', 'MCLP, Genetic Algorithm, Response Time Minimization', 'MATLAB, GAMS', '25.89 min total penalized response time', 'Improved coverage in high-demand areas', 'Dynamic models better than static for real-world'),
(7, 'Warehouse Network Redesign', 'Logistics', 'E-commerce Company', 'North America', 'Reducing delivery times and shipping costs', 'Multi-echelon facility location optimization', 'Network Optimization, Demand Clustering, Zone Analysis', 'iDrive Logistics, Custom models', '40% faster delivery, 15-25% cost reduction', 'Significant cost savings', 'Zone reduction drives cost savings'),
(7, 'Retail Franchise Expansion', 'Restaurant', 'Multi-unit Franchisee', 'US', 'Scaling from 1 to multiple locations successfully', 'Systematic expansion with proven operational model', 'Market Analysis, Site Selection, Performance Benchmarking', 'Franchisor tools, Field research', 'Successful multi-unit operation', 'Increased profitability', 'Master first location before expanding'),
(7, 'Real Estate Development Site Selection', 'Real Estate', 'Commercial Developer', 'Various', 'Identifying high-ROI development opportunities', 'Comprehensive market and site analysis', 'Demographic Analysis, Zoning Review, Infrastructure Assessment', 'Felt, GIS, Market data', 'Strategic property acquisitions', '8-10% appreciation in prime locations', 'Location is the foundation of CRE success');

-- =============================================================================
-- INSERT DATA: Industry Applications
-- =============================================================================

INSERT INTO industry_applications (category_id, industry, application_area, use_cases, key_metrics, data_requirements, typical_tools, roi_indicators, challenges, best_practices) VALUES
(8, 'Retail', 'Site Selection', 'New store location, network optimization, cannibalization analysis', 'Sales per sq ft, market penetration, trade area overlap', 'Demographics, competition, traffic, consumer spending', 'ArcGIS Business Analyst, Customer data, BI tools', 'Sales growth, market share, ROI', 'Data integration, changing consumer behavior', 'Validate with field visits, monitor performance'),
(8, 'Retail', 'Trade Area Analysis', 'Customer origin mapping, competitive positioning', 'Capture rate, penetration index, distance decay', 'Customer addresses, transaction data, competitor locations', 'GIS, Spatial analysis tools', 'Customer acquisition cost, lifetime value', 'Address geocoding accuracy', 'Use multiple data sources, update regularly'),
(8, 'Banking', 'Branch Network Planning', 'Branch placement, closure decisions, ATM optimization', 'Transactions per branch, cost per transaction, digital migration', 'Customer demographics, transaction patterns, digital usage', 'ArcGIS, CRM data, Market data', 'Cost reduction, customer satisfaction', 'Digital channel impact', 'Focus on advice-intensive services'),
(8, 'Banking', 'Market Expansion', 'New market entry, territory planning', 'Market penetration, product adoption, customer acquisition', 'Income levels, competition, economic indicators', 'Location intelligence platforms', 'Market share, profitability', 'Regulatory differences by market', 'Start with MVL approach'),
(8, 'Healthcare', 'Facility Planning', 'Hospital/clinic location, service area optimization', 'Accessibility scores, patient volume, travel time', 'Population health data, insurance coverage, competition', 'GIS, Health data platforms', 'Patient access, operational efficiency', 'Healthcare regulations, reimbursement', 'Prioritize underserved areas'),
(8, 'Healthcare', 'Emergency Services', 'Fire/EMS station placement, response optimization', 'Response time, coverage percentage, demand density', 'Incident data, road networks, population density', 'Optimization software, GIS', 'Lives saved, property protected', 'Dynamic demand patterns', 'Use dynamic coverage models'),
(8, 'Real Estate', 'Commercial Development', 'Site selection for retail, office, industrial', 'Cap rate, NOI, appreciation potential', 'Zoning, demographics, infrastructure, market trends', 'GIS, Market data platforms', 'IRR, equity multiple, cash flow', 'Market cyclicality, zoning changes', 'Consider long-term trends'),
(8, 'Real Estate', 'Investment Analysis', 'Property valuation, portfolio optimization', 'ROI, risk-adjusted returns, diversification', 'Property data, economic indicators, comparable sales', 'BI tools, Valuation models', 'Portfolio performance', 'Data quality, market timing', 'Diversify by geography and type'),
(8, 'Supply Chain', 'Warehouse Location', 'Distribution center placement, network design', 'Transportation cost, delivery time, service level', 'Customer locations, demand patterns, transportation costs', 'Network optimization software', 'Cost reduction, speed improvement', 'Demand uncertainty, capacity constraints', 'Model multiple scenarios'),
(8, 'Supply Chain', 'Last Mile Optimization', 'Delivery route optimization, micro-fulfillment', 'Delivery cost per stop, on-time rate', 'Customer density, traffic patterns, delivery constraints', 'Route optimization software', 'Cost per delivery, customer satisfaction', 'Traffic variability, customer availability', 'Use real-time traffic data'),
(8, 'Telecommunications', 'Network Planning', 'Cell tower placement, coverage optimization', 'Coverage percentage, capacity utilization, signal quality', 'Terrain, population density, existing infrastructure', 'RF planning tools, GIS', 'Network quality, capital efficiency', 'Spectrum availability, regulations', 'Integrate RF and demographic data'),
(8, 'Telecommunications', '5G Deployment', 'Small cell placement, fiber routing', 'Coverage density, backhaul availability', 'Building footprints, traffic demand, utility access', 'Network design tools', 'Time-to-market, coverage quality', 'Permitting, site acquisition', 'Prioritize high-demand areas'),
(8, 'Gas Station/C-Store', 'Site Selection', 'Fuel station placement, convenience store expansion', 'Fuel volume, store sales, traffic count', 'Traffic patterns, competition, demographics', 'Kalibrate, Industry-specific tools', 'Volume forecasts, ROI', 'Environmental regulations, zoning', 'Traffic and visibility critical'),
(8, 'Restaurant', 'Franchise Expansion', 'New unit development, territory planning', 'Unit economics, market penetration', 'Demographics, competition, traffic, labor availability', 'Franchise systems, Market research', 'Unit-level profitability', 'Labor costs, food costs variability', 'Prove model before scaling'),
(8, 'Public Transit', 'Route Planning', 'Bus/rail route optimization, stop placement', 'Ridership, coverage, accessibility', 'Population density, employment centers, travel patterns', 'GIS, Transit planning software', 'Ridership growth, service efficiency', 'Budget constraints, political factors', 'Balance coverage with ridership');

-- =============================================================================
-- INSERT DATA: Market Intelligence
-- =============================================================================

INSERT INTO market_data (category_id, metric_name, metric_value, metric_unit, year, forecast_year, cagr, region, data_source, source_url, notes) VALUES
(10, 'Location Intelligence Market Size', '21.21', 'Billion USD', 2024, 2030, '16.8%', 'Global', 'Grand View Research', 'https://www.grandviewresearch.com/industry-analysis/location-intelligence-market', 'Software segment: 60%+ revenue share'),
(10, 'Location Intelligence Market Size', '53.62', 'Billion USD', NULL, 2030, NULL, 'Global', 'Grand View Research', 'https://www.grandviewresearch.com/industry-analysis/location-intelligence-market', 'Forecast value'),
(10, 'Location Intelligence Market Size', '21.5', 'Billion USD', 2024, 2033, '13.13%', 'Global', 'IMARC Group', 'https://www.imarcgroup.com/location-intelligence-market', 'Driven by smart device adoption'),
(10, 'Location Intelligence Market Size', '68.8', 'Billion USD', NULL, 2033, NULL, 'Global', 'IMARC Group', 'https://www.imarcgroup.com/location-intelligence-market', 'Forecast value'),
(10, 'Location Intelligence Market Size', '22.47', 'Billion USD', 2024, 2033, '16.4%', 'Global', 'SkyQuest', 'https://www.skyquestt.com/report/location-intelligence-market', 'AI/ML integration driving growth'),
(10, 'Location Intelligence Market Size', '88.12', 'Billion USD', NULL, 2033, NULL, 'Global', 'SkyQuest', 'https://www.skyquestt.com/report/location-intelligence-market', 'Forecast value'),
(10, 'IoT Devices', '27', 'Billion', NULL, 2025, NULL, 'Global', 'Research and Markets', 'https://www.researchandmarkets.com/report/location-intelligence', 'Data source for location intelligence'),
(10, 'North America Market Share', '32', 'Percent', 2024, NULL, NULL, 'North America', 'Grand View Research', 'https://www.grandviewresearch.com/industry-analysis/location-intelligence-market', 'Largest regional market'),
(10, 'Outdoor Location Revenue Share', '61', 'Percent', 2024, NULL, NULL, 'Global', 'Grand View Research', 'https://www.grandviewresearch.com/industry-analysis/location-intelligence-market', 'Dominant location type'),
(10, 'On-Premise Deployment Share', '54', 'Percent', 2024, NULL, NULL, 'Global', 'Grand View Research', 'https://www.grandviewresearch.com/industry-analysis/location-intelligence-market', 'Security concerns drive on-premise'),
(10, 'US Smartphone Users', '307', 'Million', 2022, NULL, NULL, 'US', 'Industry estimates', NULL, 'Source of mobile location data'),
(10, 'GPS Location Accuracy', '3-33', 'Feet', NULL, NULL, NULL, 'Global', 'Technical specifications', NULL, 'Depends on device and environment');

-- =============================================================================
-- INSERT DATA: Terminology
-- =============================================================================

INSERT INTO terminology (category_id, term, definition, related_terms, formula, examples) VALUES
(9, 'Geomarketing', 'Integration of geographical intelligence into marketing, sales, distribution, and customer analysis', 'Location Intelligence, GIS, Trade Area Analysis', NULL, 'Using demographic data to select retail locations'),
(9, 'Location Intelligence (LI)', 'Process of deriving meaningful insight from geospatial data relationships to solve business problems', 'Geomarketing, Spatial Analysis, GIS', NULL, 'Analyzing foot traffic patterns to optimize store hours'),
(9, 'Geographic Information System (GIS)', 'Framework for gathering, managing, and analyzing spatial and geographic data', 'Cartography, Spatial Database, Remote Sensing', NULL, 'ArcGIS, QGIS, MapInfo'),
(9, 'Trade Area', 'Geographic area from which a retail store draws its customers', 'Catchment Area, Service Area, Market Area', NULL, '3-mile radius around a grocery store'),
(9, 'Point of Interest (POI)', 'Specific geographic location that is useful or notable', 'Place, Landmark, Venue', NULL, 'Restaurant, gas station, hospital'),
(9, 'Geofencing', 'Virtual perimeter for a real-world geographic area that triggers actions when crossed', 'Proximity Marketing, Location-Based Services', NULL, 'Sending coupon when customer enters mall'),
(9, 'Geodemographics', 'Study of people based on where they live, combining demographics with geographic data', 'Segmentation, Lifestyle Analysis, MOSAIC', NULL, 'PRIZM segments, Tapestry segments'),
(9, 'Spatial Autocorrelation', 'Degree to which one object is similar to other nearby objects', 'Tobler''s Law, Clustering, Dispersion', 'Moran''s I statistic', 'Crime hotspots show positive spatial autocorrelation'),
(9, 'Huff Model', 'Probability-based gravity model predicting likelihood of consumer patronage', 'Gravity Model, Trade Area Analysis', 'P_ij = (A_j^α / d_ij^β) / Σ(A_k^α / d_ik^β)', 'Predicting market share for new store'),
(9, 'Reilly''s Law', 'Application of Newton''s law of gravity to retail trade between cities', 'Retail Gravitation, Breaking Point', 'T_ij = k(M_i × M_j)/d_ij²', 'Determining trade area boundaries'),
(9, 'Suitability Analysis', 'Multi-criteria evaluation process to identify optimal locations', 'MCDM, Site Selection, Suitability Mapping', 'Weighted score = Σ(w_i × s_i)', 'Finding best location for new hospital'),
(9, 'Isochrone', 'Line connecting points of equal travel time from a given location', 'Drive Time, Service Area, Accessibility', NULL, '5-minute drive time polygon'),
(9, 'Cannibalization', 'When a new store location takes sales from existing locations in same network', 'Market Saturation, Sales Transfer', NULL, 'New Starbucks affecting nearby Starbucks sales'),
(9, 'Foot Traffic', 'Number of people entering or passing through a physical location', 'Visit Count, Store Traffic, Pedestrian Flow', NULL, '1,000 visitors per day'),
(9, 'Dwell Time', 'Duration a person spends at a specific location', 'Visit Duration, Engagement Time', NULL, 'Average 15 minutes in coffee shop'),
(9, 'Spatial Heterogeneity', 'Variation of relationships between variables across geographic space', 'GWR, Local Variation, Non-stationarity', NULL, 'Housing prices vary by neighborhood'),
(9, 'Moran''s I', 'Statistic measuring spatial autocorrelation', 'Spatial Statistics, Clustering', 'I = (n/W) × ΣΣ w_ij(x_i - x̄)(x_j - x̄) / Σ(x_i - x̄)²', 'Values range -1 to +1'),
(9, 'Getis-Ord Gi*', 'Statistic identifying statistically significant hotspots and cold spots', 'Hotspot Analysis, Cluster Detection', 'Gi* statistic with z-scores', 'Identifying crime hotspots'),
(9, 'WGS84', 'World Geodetic System 1984, standard coordinate reference system for GPS', 'Coordinate System, Datum, EPSG:4326', NULL, 'Latitude/longitude coordinates'),
(9, 'GeoJSON', 'Lightweight format for encoding geographic data structures', 'JSON, Vector Data, Web Mapping', NULL, '{"type":"Point","coordinates":[-74,40]}'),
(9, 'Shapefile', 'Popular geospatial vector data format for GIS software', 'ESRI, Vector Data, .shp', NULL, 'Stores geometry and attributes separately'),
(9, 'NAICS', 'North American Industry Classification System for business categories', 'SIC, Industry Codes, Classification', NULL, '445110 = Supermarkets'),
(9, 'Tobler''s First Law', 'Everything is related to everything else, but near things are more related than distant things', 'Spatial Autocorrelation, Distance Decay', NULL, 'Foundation of spatial analysis'),
(9, 'Distance Decay', 'Effect of distance on spatial interaction - interaction decreases with distance', 'Friction of Distance, Spatial Interaction', NULL, 'Customers less likely to travel far'),
(9, 'Gravity Model', 'Analogy to Newton''s law modeling interaction between places', 'Spatial Interaction, Huff Model', 'Interaction ∝ (Mass₁ × Mass₂) / Distance²', 'Modeling retail trade flow'),
(9, 'Vector Data', 'Geographic data represented as points, lines, and polygons', 'Shapefile, GeoJSON, Feature Class', NULL, 'Store locations as points, trade areas as polygons'),
(9, 'Raster Data', 'Geographic data represented as grid of cells (pixels)', 'Imagery, DEM, Grid', NULL, 'Satellite imagery, elevation models'),
(9, 'Coordinate Reference System', 'System defining how coordinates relate to locations on Earth', 'CRS, Projection, Datum', NULL, 'WGS84, Web Mercator, State Plane'),
(9, 'Spatial Join', 'Combining attributes from two datasets based on spatial relationship', 'Overlay, Intersection, Within', NULL, 'Joining customer data to census tracts'),
(9, 'Buffer Analysis', 'Creating zones of specified distance around features', 'Proximity Analysis, Service Area', NULL, '1-mile buffer around stores'),
(9, 'Network Analysis', 'Analyzing movement through connected pathways', 'Route Optimization, Drive Time', NULL, 'Finding shortest path on road network'),
(9, 'Overlay Analysis', 'Combining multiple spatial datasets to identify areas of overlap', 'Intersection, Union, Spatial Operations', NULL, 'Finding areas with high income AND high traffic'),
(9, 'Geocoding', 'Converting addresses to geographic coordinates', 'Address Matching, Georeferencing', NULL, '123 Main St → 40.7128,-74.0060'),
(9, 'Reverse Geocoding', 'Converting geographic coordinates to addresses', 'Address Lookup, Location Identification', NULL, '40.7128,-74.0060 → 123 Main St'),
(9, 'Georeferencing', 'Aligning geographic data to a coordinate system', 'Registration, Transformation', NULL, 'Aligning scanned map to real coordinates'),
(9, 'H3 Index', 'Hierarchical hexagonal grid system for spatial indexing', 'Uber H3, Spatial Index, Hexagon', NULL, 'Efficient spatial indexing at multiple scales'),
(9, 'STAC', 'SpatioTemporal Asset Catalog for geospatial data discovery', 'Metadata, Data Catalog, Cloud-Optimized', NULL, 'Standard for geospatial data catalogs'),
(9, 'COG', 'Cloud-Optimized GeoTIFF for efficient cloud access', 'Cloud-Native, Tiling, Streaming', NULL, 'Accessing satellite imagery from cloud storage'),
(9, 'Zarr', 'Cloud-optimized array storage format for large multidimensional data', 'Cloud Storage, Array Data, Xarray', NULL, 'Storing time-series satellite data'),
(9, 'GeoParquet', 'Geospatial extension to Parquet columnar storage format', 'Columnar, Analytics, Big Data', NULL, 'Efficient storage for large vector datasets'),
(9, 'DGGS', 'Discrete Global Grid System for partitioning Earth into cells', 'Hexagon, Grid System, H3', NULL, 'Consistent spatial units globally');

-- =============================================================================
-- CREATE INDEXES FOR PERFORMANCE
-- =============================================================================

CREATE INDEX IF NOT EXISTS idx_sources_category ON sources(category_id);
CREATE INDEX IF NOT EXISTS idx_sources_type ON sources(source_type);
CREATE INDEX IF NOT EXISTS idx_sources_tags ON sources(tags);
CREATE INDEX IF NOT EXISTS idx_sources_relevance ON sources(relevance_score);
CREATE INDEX IF NOT EXISTS idx_methodologies_type ON methodologies(method_type);
CREATE INDEX IF NOT EXISTS idx_methodologies_complexity ON methodologies(complexity_level);
CREATE INDEX IF NOT EXISTS idx_tools_type ON tools_platforms(tool_type);
CREATE INDEX IF NOT EXISTS idx_tools_deployment ON tools_platforms(deployment_type);
CREATE INDEX IF NOT EXISTS idx_providers_type ON data_providers(data_type);
CREATE INDEX IF NOT EXISTS idx_case_studies_industry ON case_studies(industry);
CREATE INDEX IF NOT EXISTS idx_terminology_term ON terminology(term);
CREATE INDEX IF NOT EXISTS idx_market_data_metric ON market_data(metric_name);
CREATE INDEX IF NOT EXISTS idx_industry_applications_industry ON industry_applications(industry);

-- =============================================================================
-- CREATE VIEWS FOR COMMON QUERIES
-- =============================================================================

-- View: Top sources by relevance
CREATE VIEW IF NOT EXISTS vw_top_sources AS
SELECT s.*, c.category_name
FROM sources s
JOIN categories c ON s.category_id = c.category_id
WHERE s.relevance_score >= 8
ORDER BY s.relevance_score DESC, s.title;

-- View: Beginner-friendly methodologies
CREATE VIEW IF NOT EXISTS vw_beginner_methods AS
SELECT m.*, c.category_name
FROM methodologies m
JOIN categories c ON m.category_id = c.category_id
WHERE m.complexity_level = 'beginner'
ORDER BY m.method_name;

-- View: Free and open source tools
CREATE VIEW IF NOT EXISTS vw_free_tools AS
SELECT t.*, c.category_name
FROM tools_platforms t
JOIN categories c ON t.category_id = c.category_id
WHERE t.pricing_model LIKE '%Free%' OR t.pricing_model LIKE '%Open%'
ORDER BY t.tool_name;

-- View: Case studies by industry
CREATE VIEW IF NOT EXISTS vw_cases_by_industry AS
SELECT cs.*, c.category_name
FROM case_studies cs
JOIN categories c ON cs.category_id = c.category_id
ORDER BY cs.industry, cs.case_title;

-- View: Market trends
CREATE VIEW IF NOT EXISTS vw_market_trends AS
SELECT * FROM market_data
ORDER BY year DESC, metric_name;

-- =============================================================================
-- KNOWLEDGE BASE STATISTICS
-- =============================================================================

-- Count records in each table
SELECT 'Categories' as table_name, COUNT(*) as record_count FROM categories
UNION ALL
SELECT 'Sources', COUNT(*) FROM sources
UNION ALL
SELECT 'Methodologies', COUNT(*) FROM methodologies
UNION ALL
SELECT 'Tools & Platforms', COUNT(*) FROM tools_platforms
UNION ALL
SELECT 'Data Providers', COUNT(*) FROM data_providers
UNION ALL
SELECT 'Case Studies', COUNT(*) FROM case_studies
UNION ALL
SELECT 'Terminology', COUNT(*) FROM terminology
UNION ALL
SELECT 'Market Data', COUNT(*) FROM market_data
UNION ALL
SELECT 'Industry Applications', COUNT(*) FROM industry_applications;

-- =============================================================================
-- END OF KNOWLEDGE BASE
-- =============================================================================


-- =============================================================================
-- GOOGLE AI INTEGRATION REFERENCE (from GLO_Google_AI_Integration_Reference.docx)
-- =============================================================================
-- Document: GLO – Google Local Optimizer - Google AI Integration Reference
-- Version: v1.0 · March 2026
-- Description: This reference catalogues every Google AI platform, API, and
--              service relevant to the GLO project. Each entry includes its
--              purpose, key capabilities, and documentation references.
-- =============================================================================

--
-- 01 GOOGLE MAPS PLATFORM
--
-- The foundational spatial layer for GLO. Maps Platform provides real-world
-- geodata, place intelligence, routing, and visual map rendering.

-- Maps JavaScript API
-- Interactive, customisable web map rendering. Required for the GLO map
-- canvas, heatmap overlays, trade-area polygons, and competitor pins.
-- Docs Home: https://developers.google.com/maps/documentation/javascript/overview
-- Heatmap Layer: Visualise foot-traffic density on the map
-- Drawing Library: User-drawn trade-area polygons
-- Geometry Library: Spherical calculations, distance, area
-- React Wrapper: @googlemaps/react-wrapper npm package

-- Places API
-- Point-of-interest data, business details, reviews, hours, and autocomplete.
-- Powers competitor discovery and business enrichment in GLO.
-- Docs Home: https://developers.google.com/maps/documentation/places/web-service/overview
-- Nearby Search: Find competitors within a radius
-- Place Details: Ratings, hours, contact, photos
-- Autocomplete: Address and business search input
-- Text Search: Natural-language place queries

-- Routes & Distance Matrix APIs
-- Drive-time isochrones, travel-time matrices, and road-network distances.
-- Essential for trade-area definition and accessibility scoring.
-- Routes API: Modern routing with traffic, tolls, fuel
-- Distance Matrix: Batch origin→destination travel times
-- Directions API: Turn-by-turn, waypoints

-- Geocoding & Address Validation
-- Geocoding API: Address ↔ lat/lng conversion
-- Address Validation: USPS/Canada Post-grade address correction

-- Maps Platform Pricing & Quotas
-- Pricing Overview: Pay-per-use SKU reference
-- Usage & Billing: Console quota management

--
-- 02 GEMINI AI (GOOGLE DEEPMIND)
--
-- The AI reasoning and generation backbone of GLO. Gemini models handle
-- natural-language understanding, plan generation, content creation, and
-- multi-modal analysis of images (e.g. Street View, competitor storefronts).

-- Gemini API (Google AI Studio)
-- Fastest path to Gemini models. Used for prototyping and for calling
-- Gemini directly from Next.js API routes.
-- API Docs: https://ai.google.dev/gemini-api/docs
-- Google AI Studio: Web-based prompt playground & API key portal
-- Models Overview: Gemini 2.0 Flash, Pro, Ultra model specs
-- Grounding: Ground responses in Google Search results
-- Function Calling: Structured tool calls from Gemini
-- File API: Upload PDFs, images, audio for analysis

-- Gemini on Vertex AI
-- Enterprise-grade Gemini access with VPC, SLAs, and direct integration
-- with Vertex AI Agent Builder. Required for production GLO.
-- Vertex AI Gemini: Gemini models via Vertex AI endpoint
-- Gemini 2.0 Flash: Recommended production model
-- Grounding w/ Search: Real-time Google Search grounding
-- Node.js SDK: @google-cloud/vertexai npm package

-- Gemini Multimodal Capabilities
-- Vision (images): Analyse storefronts, menus, competitor photos
-- Long Context: Process full PDFs, large datasets in one call
-- Structured Output: Force JSON schema output for RAG pipelines
-- Code Execution: Run Python inside Gemini for calculations

--
-- 03 VERTEX AI AGENT BUILDER
--
-- The agentic orchestration layer. Enables GLO to build Gemini-powered
-- agents that reason, call tools (Maps, Search, DBs), and execute
-- multi-step workflows automatically.

-- Conversational Agents (Dialogflow CX)
-- Agent Builder Docs: https://cloud.google.com/generative-ai-app-builder/docs/introduction
-- Conversational Agents: Build multi-turn dialogue agents
-- Playbooks (Gemini): LLM-native agent reasoning without flows
-- Tools / Function Calling: Connect agents to external APIs & DBs
-- Webhooks: Real-time backend integration

-- Vertex AI Search (RAG / Knowledge Bases)
-- Powers GLO's knowledge-base retrieval. Index curated corpora (London ON
-- demographics, Google Maps best practices, local SEO) and retrieve
-- grounded answers via API.
-- Search Docs: https://cloud.google.com/generative-ai-app-builder/docs/enterprise-search-introduction
-- Create a Data Store: Ingest PDFs, websites, BigQuery, GCS
-- Grounding API: Attach search results to Gemini answers
-- RAG Engine: Vertex AI RAG pipeline (Llama Index-based)
-- Website Crawler: Auto-index URLs for the knowledge base

-- Agent Development Kit (ADK)
-- Open-source Python SDK to build, evaluate, and deploy multi-agent
-- systems locally or on Vertex AI. Enables complex GLO agent chains
-- (research agent → plan agent → content agent).
-- ADK Docs: https://google.github.io/adk-docs/
-- GitHub Repo: google/adk-python source code
-- Multi-Agent Systems: Orchestrator + sub-agent patterns
-- Tool Integration: Maps, Search, custom APIs as agent tools

--
-- 04 GOOGLE CLOUD AI SERVICES
--
-- Supporting AI services that augment the core Gemini + Maps stack.

-- Natural Language & Translation
-- Natural Language API: Entity extraction, sentiment, classification
-- Translation API: Multi-language support for GLO users

-- Vision AI
-- Vision API: Label detection, logo detection, OCR
-- Document AI: Parse menus, permits, leases to structured data

-- AutoML & Forecasting
-- Vertex AI AutoML: No-code custom model training
-- Vertex AI Forecasting: Time-series sales and foot-traffic prediction

--
-- 05 GOOGLE BUSINESS PROFILE & SEARCH
--
-- Direct integration with the local SEO layer. GLO will automate Google
-- Business Profile optimisation and track search visibility for client
-- businesses.

-- Google Business Profile API
-- API Overview: Manage listings, posts, reviews via API
-- Accounts & Locations: CRUD on business listings
-- Posts API: Auto-publish offers, events, updates
-- Reviews API: Fetch & respond to reviews programmatically
-- Insights API: Views, clicks, calls, direction requests

-- Google Search APIs
-- Custom Search JSON API: Programmatic Google Search for research
-- Search Console API: Impressions, clicks, ranking positions
-- Programmable Search Engine: Domain-scoped search for knowledge bases

--
-- 06 AUTH, IDENTITY & FIREBASE
--

-- Google OAuth 2.0 / Identity
-- OAuth 2.0 Overview: Google's authorisation framework
-- Sign In with Google: One-tap Google login for GLO users
-- Google Identity Services: Token model, implicit vs. authorisation code

-- Firebase
-- Firebase Auth: Managed user auth with Google provider
-- Firestore: NoSQL real-time database for GLO app state
-- Firebase Hosting: Fast CDN hosting with Next.js support
-- Cloud Functions: Serverless backend triggered by Firestore/Auth
-- Firebase Extensions: Pre-built integrations incl. Gemini AI

--
-- 07 ANALYTICS & MEASUREMENT
--

-- Google Analytics 4 & Tag Manager
-- GA4 Measurement Protocol: Server-side event tracking for GLO actions
-- GA4 Data API: Query analytics data programmatically
-- Tag Manager API: Programmatic GTM container management

-- Google Ads API
-- Ads API Overview: Create, manage, and report on Google Ads
-- Local Campaigns: Store visits & local action campaign setup
-- Performance Max: AI-optimised campaign type for local biz

--
-- 08 DEVELOPER TOOLS & INFRASTRUCTURE
--

-- Google Cloud Core
-- Cloud Run: Containerised serverless compute for GLO APIs
-- Secret Manager: Store API keys, tokens securely
-- Cloud Storage (GCS): Knowledge base document storage
-- BigQuery: Analytics warehouse for foot-traffic datasets
-- Cloud Scheduler: Cron jobs for KB refresh, report generation

-- AI & ML Operations
-- Vertex AI Pipelines: Orchestrate ML/data workflows (Kubeflow)
-- Model Garden: Browse 200+ open and Google models
-- Embeddings API: Text-embedding-004 for semantic search
-- Vector Search: ANN vector similarity search (Matching Engine)

-- Google Workspace APIs
-- Google Docs API: Generate and export GLO marketing plans
-- Google Sheets API: Export data tables, KPI trackers
-- Google Drive API: Store and share exported deliverables
-- Gmail API: Send reports and notifications to clients

--
-- QUICK REFERENCE – ALL APIs
--
-- Maps JavaScript API:       https://developers.google.com/maps/documentation/javascript/overview
-- Places API:                https://developers.google.com/maps/documentation/places/web-service/overview
-- Routes API:                https://developers.google.com/maps/documentation/routes
-- Distance Matrix API:       https://developers.google.com/maps/documentation/distance-matrix/overview
-- Geocoding API:             https://developers.google.com/maps/documentation/geocoding/overview
-- Address Validation API:    https://developers.google.com/maps/documentation/address-validation/overview
-- Gemini API (AI Studio):    https://ai.google.dev/gemini-api/docs
-- Gemini on Vertex AI:       https://cloud.google.com/vertex-ai/generative-ai/docs/learn/overview
-- Vertex AI Agent Builder:   https://cloud.google.com/generative-ai-app-builder/docs/introduction
-- Vertex AI Search (RAG):    https://cloud.google.com/generative-ai-app-builder/docs/enterprise-search-introduction
-- Agent Development Kit:     https://google.github.io/adk-docs/
-- RAG Engine:                https://cloud.google.com/vertex-ai/generative-ai/docs/rag-overview
-- Natural Language API:      https://cloud.google.com/natural-language/docs/basics
-- Vision API:                https://cloud.google.com/vision/docs/features-list
-- Document AI:               https://cloud.google.com/document-ai/docs/overview
-- Vertex AI Forecasting:     https://cloud.google.com/vertex-ai/docs/tabular-data/forecasting/overview
-- Text Embeddings API:       https://cloud.google.com/vertex-ai/generative-ai/docs/embeddings/get-text-embeddings
-- Vector Search:             https://cloud.google.com/vertex-ai/docs/vector-search/overview
-- Business Profile API:      https://developers.google.com/my-business/content/overview
-- Search Console API:        https://developers.google.com/webmaster-tools/v1/api_reference_index
-- Custom Search JSON API:    https://developers.google.com/custom-search/v1/overview
-- Sign In with Google:       https://developers.google.com/identity/gsi/web/guides/overview
-- Firebase Auth:             https://firebase.google.com/docs/auth
-- Firestore:                 https://firebase.google.com/docs/firestore
-- Cloud Run:                 https://cloud.google.com/run/docs/overview/what-is-cloud-run
-- Cloud Storage (GCS):       https://cloud.google.com/storage/docs/introduction
-- Secret Manager:            https://cloud.google.com/secret-manager/docs/overview
-- BigQuery:                  https://cloud.google.com/bigquery/docs/introduction
-- GA4 Data API:              https://developers.google.com/analytics/devguides/reporting/data/v1
-- Google Ads API:            https://developers.google.com/google-ads/api/docs/start
-- Google Docs API:           https://developers.google.com/docs/api/reference/rest
-- Google Sheets API:         https://developers.google.com/sheets/api/reference/rest
-- Google Drive API:          https://developers.google.com/drive/api/reference/rest/v3
-- Gmail API:                 https://developers.google.com/gmail/api/reference/rest

-- Document Notes:
-- All URLs verified March 2026. Google documentation is versioned and may
-- change — check the Google Developers portal for the latest. For Vertex
-- AI, ensure your GCP project has billing enabled and the relevant APIs
-- activated in the Cloud Console.
-- Prepared as part of the GLO Project Phase 0–1 architecture planning.

-- =============================================================================
-- END OF GOOGLE AI INTEGRATION REFERENCE
-- =============================================================================
