return {
 Budget=150, Limit=8,
 Order={"Wood","Bamboo","Brick","Rubber","Concrete","Steel"},
 -- strength resists cracking, soak dissipates energy through intact layers
 -- fade multiplies soak for each further floor of the same material, counted from the top
 Wood={cost=10,strength=18,soak=5,weight=2,color="EFA153",icon="▥",surface="Wood"},
 Brick={cost=20,strength=34,soak=8,weight=5,color="E45C42",icon="▦",surface="Brick"},
 Rubber={cost=25,strength=23,soak=45,fade=.5,weight=2,color="38D6B3",icon="●",surface="SmoothPlastic"},
 Concrete={cost=35,strength=54,soak=11,weight=8,color="DAD4C6",icon="▰",surface="Concrete"},
 Steel={cost=44,strength=82,soak=14,weight=10,color="74ABF0",icon="◆",surface="Metal"},
 -- DA-027 prototype: cheap, light, almost no soak. Pure numbers, Damage unchanged.
 Bamboo={cost=20,strength=24,soak=3,weight=1,color="8FD16B",icon="▤",surface="Wood"}
}
