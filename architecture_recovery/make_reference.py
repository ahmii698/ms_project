import json
M={"M1":"Authentication and account recovery","M2":"Home and site-wide content","M3":"About page","M4":"Services and technologies","M5":"Portfolio","M6":"Pricing and plan orders","M7":"Team and testimonials","M8":"Blog","M9":"Contact and messaging","M10":"Appointments","M11":"Admin console and shared services"}
ref={}
def r(i,m,why,amb=False): ref[i]=dict(module=m,why=why,ambiguous=amb)
# controllers
r("ctrl:Admin/AdminController.php","M11","generic table-parameterised CRUD used by the admin console for many tables")
r("ctrl:Admin/AppointmentController.php","M10","stores and emails appointments")
r("ctrl:Admin/EmailController.php","M11","sends email for appointments, plan orders and generic messages; serves several features",True)
r("ctrl:Admin/PlanPurchaseController.php","M6","lists and updates plan_purchases rows")
for n,m in [("About2","M3"),("About3Main","M3"),("About4Principle","M3"),("AboutHeader","M3")]: r(f"ctrl:Api/{n}Controller.php",m,"content for About page, consumed by About.tsx")
r("ctrl:Api/AuthController.php","M1","admin login")
r("ctrl:Api/BannerController.php","M2","banner content (hero/home area)")
for n in ["BlogFeature","BlogHeader","MainBlog"]: r(f"ctrl:Api/{n}Controller.php","M8","content for Blog page, consumed by blog.tsx")
r("ctrl:Api/CompanyInfoController.php","M2","site-wide company details used by Home and Contact pages",True)
r("ctrl:Api/ContactController.php","M9","handles the contact form; persists the message as a pending row in appointments",True)
r("ctrl:Api/ContactHeaderController.php","M9","header text of Contact page")
r("ctrl:Api/ContactUS.php","M9","creates a Contact record from the contact form; declares class ContactController (duplicate, not autoloadable)",True)
r("ctrl:Api/FAQController.php","M2","FAQ content used by Home and Contact pages")
r("ctrl:Api/FaqImageController.php","M2","image for FAQ section of Home (and Contact)")
r("ctrl:Api/FeatureController.php","M2","feature cards consumed by Home, About and Services pages",True)
r("ctrl:Api/HeroSectionController.php","M2","hero section of Home page")
r("ctrl:Api/NewsletterController.php","M9","stores newsletter subscribers (messaging)")
r("ctrl:Api/PortfolioController.php","M5","portfolio items for Portfolio page")
r("ctrl:Api/PortfolioProjectController.php","M5","portfolio projects shown on Home/Portfolio")
r("ctrl:Api/PricingController.php","M6","pricing plans")
r("ctrl:Api/ProcessStepController.php","M2","process steps consumed by Home page, not by Services",True)
r("ctrl:Api/Service3Controller.php","M4","'Our Process' section of Services page (consumed by Services.tsx)",True)
r("ctrl:Api/ServiceController.php","M4","services list")
r("ctrl:Api/ServiceFeatureController.php","M4","service features")
r("ctrl:Api/ServiceHeaderController.php","M4","header of Services page")
r("ctrl:Api/ServiceTechnologyController.php","M4","tools and technologies on Services page (routed at /technologies)")
r("ctrl:Api/SettingController.php","M2","site settings, hero and cta rows")
r("ctrl:Api/StatisticController.php","M2","statistics shown on Home page")
r("ctrl:Api/TeamController.php","M7","team members")
r("ctrl:Api/TechnologyController.php","M4","duplicate of ServiceTechnologyController over table technologies; not routed",True)
r("ctrl:Api/TestimonialController.php","M7","testimonials")
r("ctrl:ForgotPasswordController.php","M1","OTP based password recovery")
r("ctrl:ImageUploadController.php","M11","image upload used by admin console")
r("ctrl:PlanPurchaseController.php","M6","stores plan purchases; stale duplicate, not routed")
r("ctrl:PortfolioController.php","M6","file named Portfolio but declares PlanPurchaseController and handles plan_purchase; misfiled duplicate",True)
# models
mm={"About2.php":"M3","About3Main.php":"M3","About4Principle.php":"M3","AboutHeader.php":"M3","Appointment.php":"M10","Banner.php":"M2","BlogFeature.php":"M8","BlogHeader.php":"M8","CompanyInfo.php":"M2","Contact.php":"M9","ContactHeader.php":"M9","ContactMessage.php":"M9","CtaSection.php":"M2","FAQ.php":"M2","FaqImage.php":"M2","Feature.php":"M2","HeroSection.php":"M2","MainBlog.php":"M8","NewsletterSubscriber.php":"M9","PlanPurchase.php":"M6","Portfolio.php":"M5","PortfolioProject.php":"M5","PortfolioTechnology.php":"M5","PricingFeature.php":"M6","PricingPlan.php":"M6","ProcessStep.php":"M2","Service.php":"M4","Service3.php":"M4","ServiceFeature.php":"M4","ServiceHeader.php":"M4","ServiceTechnology.php":"M4","SiteSettings.php":"M2","Statistic.php":"M2","TeamMember.php":"M7","Technology.php":"M4","Testimonial.php":"M7","User.php":"M1"}
ambm={"Feature.php","ProcessStep.php","Service3.php","Technology.php","ServiceTechnology.php","CompanyInfo.php","Contact.php"}
for k,v in mm.items(): r("model:"+k,v,"entity belongs to this feature area (table/fields)",k in ambm)
for k,v in [("Home","M2"),("About","M3"),("Services","M4"),("Portfolio","M5"),("Contact","M9"),("Blog","M8"),("AdminLogin","M1"),("ForgotPassword","M1"),("SimpleAdminPanel","M11"),("NewAdminPanel","M11")]:
    r("page:"+k,v,"routed page; module is the feature it presents",k in ("Home","Contact"))
comps=json.load(open("components.json"))
ids={c["id"] for c in comps}
assert ids==set(ref), (ids-set(ref), set(ref)-ids)
json.dump(dict(modules=M,assignments=ref),open("reference.json","w"),indent=1)
import collections
print(len(ref),"components;",sum(v["ambiguous"] for v in ref.values()),"flagged ambiguous")
print(collections.Counter(v["module"] for v in ref.values()))
