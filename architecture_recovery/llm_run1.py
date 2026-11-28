import json
comps=json.load(open("components.json")); ids=[c["id"] for c in comps]
def R(tok):
    k,v=tok.split(":",1)
    if k=="C": return "ctrl:"+(v if v.endswith(".php") else v+".php")
    if k=="M": return "model:"+v+".php"
    if k=="P": return "page:"+v
mods=[
("Authentication and account recovery","high","login controller, OTP password reset, User model, login and forgot-password pages",
 ["C:Api/AuthController","C:ForgotPasswordController","M:User","P:AdminLogin","P:ForgotPassword"]),
("Home page and site-wide content","medium","hero, banners, stats, FAQs, features, process steps, company info, settings are all consumed by Home or shared across pages",
 ["C:Api/BannerController","C:Api/HeroSectionController","C:Api/SettingController","C:Api/StatisticController","C:Api/ProcessStepController","C:Api/FeatureController","C:Api/FAQController","C:Api/FaqImageController","C:Api/CompanyInfoController",
  "M:Banner","M:HeroSection","M:CtaSection","M:SiteSettings","M:Statistic","M:ProcessStep","M:Feature","M:FAQ","M:FaqImage","M:CompanyInfo","P:Home"]),
("About page","high","four about-* controllers and models consumed only by About page",
 ["C:Api/AboutHeaderController","C:Api/About2Controller","C:Api/About3MainController","C:Api/About4PrincipleController","M:AboutHeader","M:About2","M:About3Main","M:About4Principle","P:About"]),
("Services and technologies","high","service header/list/process/features and the technologies endpoint are consumed by Services page; two models and a controller map to table technologies",
 ["C:Api/ServiceController","C:Api/ServiceHeaderController","C:Api/Service3Controller","C:Api/ServiceFeatureController","C:Api/ServiceTechnologyController","C:Api/TechnologyController",
  "M:Service","M:ServiceHeader","M:Service3","M:ServiceFeature","M:ServiceTechnology","M:Technology","P:Services"]),
("Portfolio","high","portfolio and portfolio_projects controllers and models, Portfolio page",
 ["C:Api/PortfolioController","C:Api/PortfolioProjectController","M:Portfolio","M:PortfolioProject","M:PortfolioTechnology","P:Portfolio"]),
("Pricing and plan purchases","high","pricing plans, pricing features and plan_purchases handling; one file named PortfolioController actually declares a plan-purchase controller",
 ["C:Api/PricingController","C:Admin/PlanPurchaseController","C:PlanPurchaseController","C:PortfolioController","M:PricingPlan","M:PricingFeature","M:PlanPurchase"]),
("Team and testimonials","medium","team members and testimonials are people-centred content shown on Home/About",
 ["C:Api/TeamController","C:Api/TestimonialController","M:TeamMember","M:Testimonial"]),
("Blog","high","blog header, features and posts consumed only by blog page",
 ["C:Api/BlogHeaderController","C:Api/BlogFeatureController","C:Api/MainBlogController","M:BlogHeader","M:BlogFeature","M:MainBlog","P:Blog"]),
("Contact, newsletter and email messaging","medium","contact form handlers, contact header, newsletter subscription, outgoing email controller",
 ["C:Api/ContactController","C:Api/ContactUS","C:Api/ContactHeaderController","C:Api/NewsletterController","C:Admin/EmailController","M:Contact","M:ContactHeader","M:ContactMessage","M:NewsletterSubscriber","P:Contact"]),
("Appointments","high","appointment booking controller and model",
 ["C:Admin/AppointmentController","M:Appointment"]),
("Admin console and uploads","medium","generic table CRUD controller, image upload, and the admin panel pages",
 ["C:Admin/AdminController","C:ImageUploadController","P:SimpleAdminPanel","P:NewAdminPanel"]),
]
out={"meta":{"model":"Claude Sonnet 5.5","date":"2026-11-24","runs":1,"input":"evidence_package.md only (reference not consulted)"},"modules":[],"uncertain":[],"verify":[]}
pred={}
for name,conf,ev,mem in mods:
    m=[R(x) for x in mem]
    for x in m: assert x in ids,x; assert x not in pred,x; pred[x]=name
    out["modules"].append(dict(name=name,confidence=conf,evidence=ev,members=m))
missing=[i for i in ids if i not in pred]; assert not missing,missing
out["uncertain"]=[
 {"id":"ctrl:Api/ContactController.php","reason":"route /contact but body writes rows into appointments table"},
 {"id":"ctrl:Admin/EmailController.php","reason":"serves appointments, plan orders and generic email; no single feature owner"},
 {"id":"ctrl:PortfolioController.php","reason":"file name says Portfolio but class and model are plan purchase"},
 {"id":"ctrl:Api/ProcessStepController.php","reason":"similar to Service3 (step_number) but consumed by Home not Services"},
 {"id":"ctrl:Api/FeatureController.php","reason":"consumed by Home, About and Services"},
 {"id":"page:SimpleAdminPanel","reason":"no API call found, assigned by file name only"},
 {"id":"ctrl:Api/TeamController.php","reason":"consumed by Home and About"}]
out["verify"]=["Whether /contact is used by any page (Contact page calls /appointments)","Whether Technology and ServiceTechnology models both map to table technologies on purpose","Whether SimpleAdminPanel is still in use"]
json.dump(out,open("llm_run1.json","w"),indent=1)
json.dump(pred,open("pred_LLM1.json","w"),indent=1)
print(len(pred),"assigned into",len(mods),"modules")
