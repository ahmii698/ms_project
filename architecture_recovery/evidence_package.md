## ctrl:Admin/AdminController.php
file=app/Http/Controllers/Admin/AdminController.php declared_class=AdminController loc=243
routes: /admin/{table}, /admin/{table}/{id}, /appointments, /appointments/{id}, /blog_posts, /blog_posts/{id}, /contact_messages, /contact_messages/{id} ... (54 registrations)
methods: index, show, store, update, destroy, uploadImage, sendEmail
comments: Get table columns | Remove system fields | Only keep fields that exist in table | Check if record exists
messages: Email sent to user successfully
sends email (Mail facade)
table name taken from request path ($table)

## ctrl:Admin/AppointmentController.php
file=app/Http/Controllers/Admin/AppointmentController.php declared_class=AppointmentController loc=128
routes: /admin/appointments/{id}/email, /appointments (2 registrations)
methods: store, index, sendEmail, update, destroy
models: Appointment
comments: Store appointment (public route) | Validate request | Create appointment | Get all appointments (admin route)
messages: nullable|string | Appointment booked successfully

## ctrl:Admin/EmailController.php
file=app/Http/Controllers/Admin/EmailController.php declared_class=EmailController loc=84
routes: /admin/appointments/{id}/send-email, /admin/plan-orders/{id}/send-email, /send-email (3 registrations)
methods: sendEmail, sendAppointmentEmail, sendPlanOrderEmail
comments: Appointment email | Code for appointment email | Plan order email | Code for plan order email
messages: required|string | Email sent successfully
sends email (Mail facade)

## ctrl:Admin/PlanPurchaseController.php
file=app/Http/Controllers/Admin/PlanPurchaseController.php declared_class=PlanPurchaseController loc=71
routes: /admin/plan-purchases-list, /admin/plan-purchases-list/{id}, /plan-purchase (3 registrations)
methods: index, update, store
tables (query builder): plan_purchases
comments: ✅ Validation | ✅ Insert into DB
messages: nullable|string | Plan purchase submitted successfully

## ctrl:Api/About2Controller.php
file=app/Http/Controllers/Api/About2Controller.php declared_class=About2Controller loc=137
routes: /about-2, /about_2, /about_2/{id} (6 registrations)
methods: index, show, store, update, destroy
models: About2
comments: Saara data lene ke liye | GET /api/about-2 (Public website) | GET /api/about_2 (Admin panel) | Ek single record lene ke liye (GET /api/about_2/{id})
messages: About 2 stats fetched successfully | About 2 stat not found

## ctrl:Api/About3MainController.php
file=app/Http/Controllers/Api/About3MainController.php declared_class=About3MainController loc=192
routes: /about-3-main, /about_3_main, /about_3_main/{id} (6 registrations)
methods: index, adminIndex, show, store, update, destroy
models: About3Main
comments: Image ko public/storage/uploads mein save karta hai | aur sirf file ka naam return karta hai (jaise baaki images ka hota hai) | PUBLIC WEBSITE ke liye (Single record return kare) | GET /api/about-3-main (hyphen)
messages: About 3 main content fetched successfully | About 3 main content fetched successfully

## ctrl:Api/About4PrincipleController.php
file=app/Http/Controllers/Api/About4PrincipleController.php declared_class=About4PrincipleController loc=152
routes: /about-4-principles, /about_4_principles, /about_4_principles/{id} (6 registrations)
methods: index, show, store, update, destroy
models: About4Principle
comments: PUBLIC WEBSITE ke liye | GET /api/about-4-principles (hyphen) | Returns: heading (alag se) + saare cards | Saare cards display_order ke hisaab se
messages: About 4 principles fetched successfully | About 4 principle not found

## ctrl:Api/AboutHeaderController.php
file=app/Http/Controllers/Api/AboutHeaderController.php declared_class=AboutHeaderController loc=153
routes: /about-header, /about_header, /about_header/{id} (6 registrations)
methods: index, adminIndex, show, store, update, destroy
models: AboutHeader
comments: PUBLIC WEBSITE ke liye (Single record return kare) | GET /api/about-header (hyphen) | ADMIN PANEL ke liye (Saare records return kare) | GET /api/about_header (underscore)
messages: About header fetched successfully | About header fetched successfully

## ctrl:Api/AuthController.php
file=app/Http/Controllers/Api/AuthController.php declared_class=AuthController loc=55
routes: /admin-login (1 registrations)
methods: login
models: User
messages: User not found | Wrong email or password

## ctrl:Api/BannerController.php
file=app/Http/Controllers/Api/BannerController.php declared_class=BannerController loc=115
routes: /banners, /banners/{id} (5 registrations)
methods: index, show, store, update, destroy
models: Banner
comments: GET /api/banners - Saare banners lao | GET /api/banners/{id} - Ek specific banner | POST /api/banners - Naya banner create karo | PUT /api/banners/{id} - Banner update karo
messages: Banner not found | Banner created successfully

## ctrl:Api/BlogFeatureController.php
file=app/Http/Controllers/Api/BlogFeatureController.php declared_class=BlogFeatureController loc=130
routes: /blog-features, /blog_features, /blog_features/{id} (6 registrations)
methods: index, show, store, update, destroy
models: BlogFeature
comments: Image ko public/storage/uploads mein save karta hai | aur sirf file ka naam return karta hai | PUBLIC WEBSITE + ADMIN PANEL ke liye (saare records) | Heading alag se nikal lein (pehli row se)
messages: Blog features fetched successfully | Not found

## ctrl:Api/BlogHeaderController.php
file=app/Http/Controllers/Api/BlogHeaderController.php declared_class=BlogHeaderController loc=91
routes: /blog-header, /blog_header, /blog_header/{id} (6 registrations)
methods: index, adminIndex, show, store, update, destroy
models: BlogHeader
comments: PUBLIC WEBSITE ke liye (single record) | ADMIN PANEL ke liye (saare records)
messages: Blog header fetched successfully | Blog header fetched successfully

## ctrl:Api/CompanyInfoController.php
file=app/Http/Controllers/Api/CompanyInfoController.php declared_class=CompanyInfoController loc=103
routes: /company-info, /company_info, /company_info/{id} (6 registrations)
methods: index, show, store, update, destroy
tables (query builder): company_info
messages: Company info not found | Company info created successfully

## ctrl:Api/ContactController.php
file=app/Http/Controllers/Api/ContactController.php declared_class=ContactController loc=83
routes: /contact (1 registrations)
methods: store
tables (query builder): appointments
comments: Debug: Print request data | Validate | Check table columns | Save to appointments
messages: required|string | Message sent successfully!

## ctrl:Api/ContactHeaderController.php
file=app/Http/Controllers/Api/ContactHeaderController.php declared_class=ContactHeaderController loc=155
routes: /contact-header, /contact_header, /contact_header/{id} (6 registrations)
methods: index, adminIndex, show, store, update, destroy
models: ContactHeader
comments: PUBLIC WEBSITE ke liye (Single record return kare) | GET /api/contact-header (hyphen) | ADMIN PANEL ke liye (Saare records return kare) | GET /api/contact_header (underscore)
messages: Contact header fetched successfully | Contact header fetched successfully

## ctrl:Api/ContactUS.php
file=app/Http/Controllers/Api/ContactUS.php declared_class=ContactController loc=33  [class name differs from file name]
routes: /contact (1 registrations)
methods: store
models: Contact
messages: Message sent!

## ctrl:Api/FAQController.php
file=app/Http/Controllers/Api/FAQController.php declared_class=FAQController loc=120
routes: /faqs, /faqs/{id} (5 registrations)
methods: index, show, store, update, destroy
models: FAQ
comments: GET /api/faqs - Saare FAQs lao | Filter by category | GET /api/faqs/{id} - Ek specific FAQ | POST /api/faqs - Naya FAQ create karo
messages: FAQ not found | FAQ created successfully

## ctrl:Api/FaqImageController.php
file=app/Http/Controllers/Api/FaqImageController.php declared_class=FaqImageController loc=142
routes: /faq-image, /faq-image/{id}, /faq_images, /faq_images/{id} (10 registrations)
methods: index, show, store, update, destroy
models: FaqImage
comments: GET /api/faq-image - Active FAQ image lao | Ensure image_url me /storage/ prefix sahi se ho | Agar /storage/ se start nahi ho raha toh add karo | GET /api/faq-image/{id}
messages: Image not found | Image added successfully

## ctrl:Api/FeatureController.php
file=app/Http/Controllers/Api/FeatureController.php declared_class=FeatureController loc=115
routes: /features, /features/{id} (5 registrations)
methods: index, show, store, update, destroy
models: Feature
comments: GET /api/features - Saare features lao | GET /api/features/{id} - Ek specific feature | POST /api/features - Naya feature create karo | PUT /api/features/{id} - Feature update karo
messages: Feature not found | Feature created successfully

## ctrl:Api/HeroSectionController.php
file=app/Http/Controllers/Api/HeroSectionController.php declared_class=HeroSectionController loc=130
routes: /hero_section, /hero_section/{id} (5 registrations)
methods: index, show, store, update, destroy
tables (query builder): hero_section
comments: GET /api/hero_section - Hero section data lao (Array mein return karega) | ✅ FIXED: Return as array instead of object | GET /api/hero_section/{id} - Specific hero section | POST /api/hero_section - Naya hero section create karo
messages: Hero section not found | Hero section created successfully

## ctrl:Api/MainBlogController.php
file=app/Http/Controllers/Api/MainBlogController.php declared_class=MainBlogController loc=165
routes: /blog-categories, /main-blog, /main_blog, /main_blog/{id} (7 registrations)
methods: index, getCategories, show, store, update, destroy
models: MainBlog
comments: Image ko public/storage/uploads mein save karta hai | aur sirf file ka naam return karta hai | PUBLIC WEBSITE + ADMIN PANEL ke liye (saare blog posts) | GET /api/main-blog (hyphen)
messages: Main blog posts fetched successfully | Categories fetched successfully

## ctrl:Api/NewsletterController.php
file=app/Http/Controllers/Api/NewsletterController.php declared_class=NewsletterController loc=36
routes: /newsletter (1 registrations)
methods: store
tables (query builder): newsletter_subscribers
messages: Subscribed successfully!

## ctrl:Api/PortfolioController.php
file=app/Http/Controllers/Api/PortfolioController.php declared_class=PortfolioController loc=170
routes: /portfolio, /portfolio/{id} (5 registrations)
methods: index, show, store, update, destroy
models: Portfolio
comments: ✅ COMPLETE FIXED UPDATE METHOD | Get all data except unwanted fields | ✅ HANDLE IMAGE UPLOAD - File upload from admin panel | Delete old image if exists
messages: Portfolio item not found | Portfolio item created successfully
uses file storage

## ctrl:Api/PortfolioProjectController.php
file=app/Http/Controllers/Api/PortfolioProjectController.php declared_class=PortfolioProjectController loc=139
routes: /portfolio_projects, /portfolio_projects/{id} (5 registrations)
methods: index, show, store, update, destroy
models: PortfolioProject
messages: Project not found | Project created successfully

## ctrl:Api/PricingController.php
file=app/Http/Controllers/Api/PricingController.php declared_class=PricingController loc=128
routes: /pricing, /pricing/{id} (5 registrations)
methods: index, show, store, update, destroy
models: PricingPlan
comments: GET /api/pricing - Saare pricing plans lao | GET /api/pricing/{id} - Ek specific pricing plan | POST /api/pricing - Naya pricing plan create karo | Handle features relationship if needed
messages: Pricing plan not found | Pricing plan created successfully

## ctrl:Api/ProcessStepController.php
file=app/Http/Controllers/Api/ProcessStepController.php declared_class=ProcessStepController loc=115
routes: /process-steps (1 registrations)
methods: index, show, store, update, destroy
models: ProcessStep
comments: GET /api/process-steps - Saare process steps lao | GET /api/process-steps/{id} - Ek specific step | POST /api/process-steps - Naya process step create karo | PUT /api/process-steps/{id} - Process step update karo
messages: Process step not found | Process step created successfully

## ctrl:Api/Service3Controller.php
file=app/Http/Controllers/Api/Service3Controller.php declared_class=Service3Controller loc=167
routes: /service-3, /service_3, /service_3/{id} (6 registrations)
methods: index, adminIndex, show, store, update, destroy
models: Service3
comments: PUBLIC WEBSITE ke liye | GET /api/service-3 (hyphen) | Returns: heading + saare steps | Heading alag se nikal lein (pehli row se)
messages: Service 3 process fetched successfully | Service 3 process fetched successfully

## ctrl:Api/ServiceController.php
file=app/Http/Controllers/Api/ServiceController.php declared_class=ServiceController loc=117
routes: /services, /services/{id} (5 registrations)
methods: index, show, store, update, destroy
models: Service
comments: GET /api/services - Saari services lao | GET /api/services/{id} - Ek specific service | POST /api/services - Naya service create karo | PUT /api/services/{id} - Service update karo
messages: Service not found | Service created successfully

## ctrl:Api/ServiceFeatureController.php
file=app/Http/Controllers/Api/ServiceFeatureController.php declared_class=ServiceFeatureController loc=141
routes: /service-features, /service-features/{id}, /service_features, /service_features/{id}, /service_features/{service_feature} (10 registrations)
methods: index, show, store, update, destroy, getByService
models: ServiceFeature
tables (query builder): service_features
messages: Service feature not found | Service feature created successfully

## ctrl:Api/ServiceHeaderController.php
file=app/Http/Controllers/Api/ServiceHeaderController.php declared_class=ServiceHeaderController loc=153
routes: /service-header, /service_header, /service_header/{id} (6 registrations)
methods: index, adminIndex, show, store, update, destroy
models: ServiceHeader
comments: PUBLIC WEBSITE ke liye (Single record return kare) | GET /api/service-header (hyphen) | ADMIN PANEL ke liye (Saare records return kare) | GET /api/service_header (underscore)
messages: Service header fetched successfully | Service header fetched successfully

## ctrl:Api/ServiceTechnologyController.php
file=app/Http/Controllers/Api/ServiceTechnologyController.php declared_class=ServiceTechnologyController loc=221
routes: /technologies, /technologies/active, /technologies/categories, /technologies/{id}, /technologies/{id}/toggle-status (8 registrations)
methods: index, getActiveTechnologies, getCategories, show, store, update, destroy, toggleStatus
models: ServiceTechnology
comments: Saari technologies lene ke liye (Admin + Public) | GET /api/technologies | Sirf active technologies lene ke liye (Public website ke liye) | GET /api/technologies/active
messages: Technologies fetched successfully | Active technologies fetched successfully

## ctrl:Api/SettingController.php
file=app/Http/Controllers/Api/SettingController.php declared_class=SettingController loc=27
routes: /settings, /settings/{id} (5 registrations)
methods: index
models: CtaSection, HeroSection, SiteSettings
comments: GET /api/settings

## ctrl:Api/StatisticController.php
file=app/Http/Controllers/Api/StatisticController.php declared_class=StatisticController loc=115
routes: /statistics, /statistics/{id} (5 registrations)
methods: index, show, store, update, destroy
models: Statistic
comments: GET /api/statistics - Saare statistics lao | GET /api/statistics/{id} - Ek specific statistic | POST /api/statistics - Naya statistic create karo | PUT /api/statistics/{id} - Statistic update karo
messages: Statistic not found | Statistic created successfully

## ctrl:Api/TeamController.php
file=app/Http/Controllers/Api/TeamController.php declared_class=TeamController loc=115
routes: /team, /team/{id} (5 registrations)
methods: index, show, store, update, destroy
models: TeamMember
comments: GET /api/team - Saare team members lao | GET /api/team/{id} - Ek specific team member | POST /api/team - Naya team member create karo | PUT /api/team/{id} - Team member update karo
messages: Team member not found | Team member created successfully

## ctrl:Api/TechnologyController.php
file=app/Http/Controllers/Api/TechnologyController.php declared_class=TechnologyController loc=193
routes: none (no route dispatches here) (0 registrations)
methods: index, getActiveTechnologies, store, show, update, destroy, toggleStatus, getCategories
tables (query builder): technologies
messages: Technology created successfully | Technology not found

## ctrl:Api/TestimonialController.php
file=app/Http/Controllers/Api/TestimonialController.php declared_class=TestimonialController loc=173
routes: /testimonials, /testimonials/pending, /testimonials/{id}, /testimonials/{id}/approve (7 registrations)
methods: index, show, store, update, destroy, pending, approve
models: Testimonial
comments: GET /api/testimonials - Admin ke liye saare, public ke liye sirf approved | Check if request is from admin (has token) | Admin ko saare testimonials dikhao (pending + approved) | Public ko sirf approved testimonials dikhao
messages: Testimonial submitted successfully! It will be published after review. | Testimonial updated successfully

## ctrl:ForgotPasswordController.php
file=app/Http/Controllers/ForgotPasswordController.php declared_class=ForgotPasswordController loc=107
routes: /forgot-password, /reset-password, /verify-otp (3 registrations)
methods: sendOtp, verifyOtp, resetPassword
models: User
comments: 🔐 Send OTP | ✅ OTP generate | ✅ Cache store (15 min) | ✅ EMAIL SEND (IMPORTANT)
messages: Email not found | Email sending failed
sends email (Mail facade)

## ctrl:ImageUploadController.php
file=app/Http/Controllers/ImageUploadController.php declared_class=ImageUploadController loc=52
routes: /upload (1 registrations)
methods: upload
comments: Validate image | Generate unique filename | Store in public/uploads
uses file storage

## ctrl:PlanPurchaseController.php
file=app/Http/Controllers/PlanPurchaseController.php declared_class=PlanPurchaseController loc=53
routes: none (no route dispatches here) (0 registrations)
methods: store
tables (query builder): plan_purchases
comments: Send email to admin (apni email dalo) | Email fail bhi hui to data save ho chuka hai
messages: nullable|string | Thank you! We will contact you soon.
sends email (Mail facade)

## ctrl:PortfolioController.php
file=app/Http/Controllers/PortfolioController.php declared_class=PlanPurchaseController loc=52  [class name differs from file name]
routes: none (no route dispatches here) (0 registrations)
methods: store
models: PlanPurchase
comments: Validate request | Save to database
messages: nullable|string | Validation failed

## model:About2.php
file=app/Models/About2.php table=about_2 fields: stat_number, stat_label, display_order

## model:About3Main.php
file=app/Models/About3Main.php table=about_3_main fields: section_tag, heading_white, heading_yellow, paragraph_1, paragraph_2, image_path, feature_1, feature_2, feature_3, feature_4

## model:About4Principle.php
file=app/Models/About4Principle.php table=about_4_principles fields: section_tag, main_heading_white, main_heading_yellow, icon_class, card_title, card_description, is_highlighted, display_order

## model:AboutHeader.php
file=app/Models/AboutHeader.php table=about_header fields: top_tagline, main_heading_white, main_heading_yellow, description

## model:Appointment.php
file=app/Models/Appointment.php table=appointments fields: full_name, email, phone, appointment_date, appointment_time, message

## model:Banner.php
file=app/Models/Banner.php table=banners fields: text, is_active, order_number

## model:BlogFeature.php
file=app/Models/BlogFeature.php table=blog_features fields: section_icon, heading_white, heading_yellow, category, image, post_date, read_time, title, description, author_name

## model:BlogHeader.php
file=app/Models/BlogHeader.php table=blog_header fields: top_tagline, main_heading_white, main_heading_yellow, sub_description, search_placeholder

## model:CompanyInfo.php
file=app/Models/CompanyInfo.php table=company_info fields: address, phone, email, business_hours, map_embed_url, facebook_url, twitter_url, instagram_url, linkedin_url

## model:Contact.php
file=app/Models/Contact.php table=contacts fields: name, email, message, phone, subject

## model:ContactHeader.php
file=app/Models/ContactHeader.php table=contact_header fields: top_tagline, main_heading_white_1, main_heading_yellow, main_heading_white_2, description

## model:ContactMessage.php
file=app/Models/ContactMessage.php table=contact_messages fields: name, email, phone, subject, message, is_read, is_replied, replied_at

## model:CtaSection.php
file=app/Models/CtaSection.php table=cta_section fields: title, description, button_text, button_link, background_image, is_active

## model:FAQ.php
file=app/Models/FAQ.php table=faqs fields: question, answer, category, order_number, is_active

## model:FaqImage.php
file=app/Models/FaqImage.php table=faq_images fields: image_url, alt_text, is_active

## model:Feature.php
file=app/Models/Feature.php table=features fields: icon_name, title, description, stats, order_number, is_active

## model:HeroSection.php
file=app/Models/HeroSection.php table=hero_section fields: subtitle, title, description, button1_text, button1_link, button2_text, button2_link, background_type, background_value, is_active

## model:MainBlog.php
file=app/Models/MainBlog.php table=main_blog fields: category, image, post_date, read_time, title, description, author_name, author_initial, views, likes

## model:NewsletterSubscriber.php
file=app/Models/NewsletterSubscriber.php table=newsletter_subscribers fields: email, is_active, unsubscribed_at

## model:PlanPurchase.php
file=app/Models/PlanPurchase.php table=plan_purchases fields: plan_id, plan_name, price, period, customer_name, customer_email, customer_phone, message, status

## model:Portfolio.php
file=app/Models/Portfolio.php table=portfolio fields: title, category, image, client_name, project_year, description, project_url, is_featured, order_number, is_active

## model:PortfolioProject.php
file=app/Models/PortfolioProject.php table=portfolio_projects fields: title, description, technologies, image_1, image_2, image_3, order_number, is_active

## model:PortfolioTechnology.php
file=app/Models/PortfolioTechnology.php table=portfolio_technologies fields: portfolio_id, technology

## model:PricingFeature.php
file=app/Models/PricingFeature.php table=pricing_features fields: plan_id, feature

## model:PricingPlan.php
file=app/Models/PricingPlan.php table=pricing_plans fields: name, price, period, is_recommended, button_text, button_link, order_number, is_active

## model:ProcessStep.php
file=app/Models/ProcessStep.php table=process_steps fields: step_number, title, description, order_number, is_active

## model:Service.php
file=app/Models/Service.php table=services fields: icon_name, title, description, category, image, link, order_number, is_active

## model:Service3.php
file=app/Models/Service3.php table=service_3 fields: section_tag, heading_white, heading_yellow, sub_description, step_number, card_title, card_description, display_order

## model:ServiceFeature.php
file=app/Models/ServiceFeature.php table=service_features fields: service_id, feature, created_at

## model:ServiceHeader.php
file=app/Models/ServiceHeader.php table=service_header fields: top_tagline, main_heading_white, main_heading_yellow, description

## model:ServiceTechnology.php
file=app/Models/ServiceTechnology.php table=technologies fields: name, icon, category, display_order, is_active

## model:SiteSettings.php
file=app/Models/SiteSettings.php table=site_settings fields: site_name, site_logo, site_favicon, meta_title, meta_description, meta_keywords, footer_text, copyright_text

## model:Statistic.php
file=app/Models/Statistic.php table=statistics fields: icon, label, value, suffix, order_number, is_active

## model:TeamMember.php
file=app/Models/TeamMember.php table=team_members fields: name, role, expertise, experience, about, image, social_linkedin, social_twitter, social_github, social_instagram

## model:Technology.php
file=app/Models/Technology.php table=technologies fields: name, icon, category, display_order, is_active

## model:Testimonial.php
file=app/Models/Testimonial.php table=testimonials fields: client_name, testimonial_text, rating, order_number, is_active, is_approved

## model:User.php
file=app/Models/User.php table=None fields: name, email, password, role, avatar

## page:Home
file=src/components/pages/Home.tsx loc=310
api endpoints used (incl. imported child components): /appointments, /company-info, /faq_images, /faqs, /features, /newsletter, /plan-purchase, /portfolio_projects, /pricing, /process-steps, /services, /statistics, /team, /testimonials
backend controllers reached: AdminController, AppointmentController, CompanyInfoController, FAQController, FaqImageController, FeatureController, NewsletterController, PlanPurchaseController, PortfolioProjectController, PricingController, ProcessStepController, ServiceController, StatisticController, TeamController, TestimonialController

## page:About
file=src/components/pages/About.tsx loc=301
api endpoints used (incl. imported child components): /about-2, /about-3-main, /about-4-principles, /about-header, /features, /team
backend controllers reached: About2Controller, About3MainController, About4PrincipleController, AboutHeaderController, FeatureController, TeamController

## page:Services
file=src/components/pages/Services.tsx loc=288
api endpoints used (incl. imported child components): /features, /service-3, /service-header, /services, /technologies/active
backend controllers reached: FeatureController, Service3Controller, ServiceController, ServiceHeaderController, ServiceTechnologyController

## page:Portfolio
file=src/components/pages/Portfolio.tsx loc=442
api endpoints used (incl. imported child components): /portfolio
backend controllers reached: PortfolioController

## page:Contact
file=src/components/pages/contact.tsx loc=197
api endpoints used (incl. imported child components): /appointments, /company-info, /contact-header, /faq_images, /faqs
backend controllers reached: AdminController, AppointmentController, CompanyInfoController, ContactHeaderController, FAQController, FaqImageController

## page:Blog
file=src/components/pages/blog.tsx loc=503
api endpoints used (incl. imported child components): /blog-categories, /blog-features, /blog-header, /main-blog
backend controllers reached: BlogFeatureController, BlogHeaderController, MainBlogController

## page:AdminLogin
file=src/components/admin/AdminLogin.tsx loc=414
api endpoints used (incl. imported child components): /admin-login
backend controllers reached: AuthController

## page:ForgotPassword
file=src/components/admin/ForgotPassword.tsx loc=632
api endpoints used (incl. imported child components): /forgot-password, /reset-password, /verify-otp
backend controllers reached: ForgotPasswordController

## page:SimpleAdminPanel
file=src/components/admin/SimpleAdminPanel.tsx loc=221
api endpoints used (incl. imported child components): 
backend controllers reached: 
no API call found

## page:NewAdminPanel
file=src/components/admin/NewAdminPanel.tsx loc=1875
api endpoints used (incl. imported child components): /send-email, /testimonials, /upload
backend controllers reached: EmailController, ImageUploadController, TestimonialController