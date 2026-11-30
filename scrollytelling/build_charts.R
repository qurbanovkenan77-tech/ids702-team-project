#| label: load-data
#| include: false

library(tidyverse)
library(MASS)
library(knitr)

# Read the original UCI data file from the repository's data folder.
raw <- read.csv("data/drug_consumption.data", header = FALSE)
names(raw) <- c(
  "ID", "Age", "Gender", "Education", "Country", "Ethnicity",
  "Nscore", "Escore", "Oscore", "Ascore", "Cscore", "Impulsive", "SS",
  "Alcohol", "Amphet", "Amyl", "Benzos", "Caff", "Cannabis", "Choc",
  "Coke", "Crack", "Ecstasy", "Heroin", "Ketamine", "Legalh", "LSD",
  "Meth", "Mushrooms", "Nicotine", "Semer", "VSA"
)

stopifnot(!anyNA(raw), !anyDuplicated(raw$ID))
stopifnot(all(unlist(raw[14:32]) %in% paste0("CL", 0:6)))

# Semeron is a fictitious drug.
drug <- raw %>% filter(Semer == "CL0")


#| label: define-variables
#| include: false

substances <- c(
  "Amphet", "Amyl", "Benzos", "Cannabis", "Coke", "Crack",
  "Ecstasy", "Heroin", "Ketamine", "Legalh", "LSD", "Meth",
  "Mushrooms", "VSA"
)

used <- drug %>%
  dplyr::select(all_of(substances)) %>%
  mutate(across(everything(), ~ as.integer(.x %in% paste0("CL", 3:6))))

drug$past_year_count <- rowSums(used)
drug$no_cannabis <- rowSums(used %>% dplyr::select(-Cannabis))
drug$heroin_pleiad <- as.integer(
  rowSums(used %>% dplyr::select(Heroin, Crack, Coke, Meth)) > 0
)

drug <- drug %>%
  mutate(
    gender = factor(Gender, levels = c(0.48246, -0.48246),
                    labels = c("Female", "Male")),
    age = factor(Age,
      levels = c(-0.95197, -0.07854, 0.49788, 1.09449, 1.82213, 2.59171),
      labels = c("18–24", "25–34", "35–44", "45–54", "55–64", "65+")),
    education = factor(Education,
      levels = c(-2.43591, -1.73790, -1.43719, -1.22751, -0.61113,
                 -0.05921, 0.45468, 1.16365, 1.98437),
      labels = c("left before age 16", "left at age 16", "left at age 17",
                 "left at age 18", "some college", "professional diploma",
                 "university degree", "master's degree", "doctorate")),
    country = factor(Country)
  )

stopifnot(!anyNA(drug), all(drug$past_year_count %in% 0:14))

mean_count <- mean(drug$past_year_count)
zero_observed <- mean(drug$past_year_count == 0)
cannabis_use <- mean(used$Cannabis)


#| label: primary-model
#| include: false

# Use the same predictors in both count models.
model1 <- glm(
  past_year_count ~ Nscore + Escore + Oscore + Ascore + Cscore +
    SS * gender + Impulsive * gender + age + education,
  family = poisson(link = "log"),
  data = drug
)
model2 <- update(model1, family = quasipoisson(link = "log"))
critical <- qt(0.975, df.residual(model2))


#| label: gender-specific-estimates
#| include: false

# Change the reference group to get the male estimates and standard errors.
drug_male <- drug %>% mutate(gender = relevel(gender, ref = "Male"))
model_male <- update(model2, data = drug_male)
female <- coef(summary(model2))[c("SS", "Impulsive"), ]
male <- coef(summary(model_male))[c("SS", "Impulsive"), ]

slopes <- rbind(female["SS", ], male["SS", ],
                female["Impulsive", ], male["Impulsive", ])
gender_results <- data.frame(
  Trait = rep(c("Sensation seeking", "Impulsivity"), each = 2),
  Gender = rep(c("Female", "Male"), 2),
  Ratio = exp(slopes[, 1]),
  Lower = exp(slopes[, 1] - critical * slopes[, 2]),
  Upper = exp(slopes[, 1] + critical * slopes[, 2]),
  row.names = NULL
)
gender_results$CI <- sprintf("%.3f–%.3f",
                             gender_results$Lower, gender_results$Upper)
female_ss_pct <- 100 * (exp(female["SS", 1]) - 1)
male_ss_pct <- 100 * (exp(male["SS", 1]) - 1)
male_ss_ci <- gender_results$CI[gender_results$Trait == "Sensation seeking" &
                                gender_results$Gender == "Male"]

library(jsonlite)
set.seed(702)
navy <- "#12243b"; teal <- "#007f80"; coral <- "#c24632"; muted <- "#536880"
base <- theme_minimal(base_size=15, base_family="sans") +
 theme(panel.grid.minor=element_blank(), panel.grid.major.x=element_blank(),
       plot.background=element_rect(fill="white",color=NA),
       panel.background=element_rect(fill="white",color=NA),
       text=element_text(color=navy),axis.text=element_text(color=muted),
       plot.margin=margin(20,22,18,18),legend.position="top",
       legend.title=element_blank())
save_plot <- function(p, name, w=7.6,h=5.4) ggsave(paste0("docs/assets/",name,".pdf"),p,width=w,height=h,device=grDevices::pdf,bg="white")
# Tile positions are a visual tally, not participant identities.
tiles <- data.frame(i=1:nrow(drug), zero=c(rep(TRUE,sum(drug$past_year_count==0)),rep(FALSE,sum(drug$past_year_count>0))))
tiles$x <- (tiles$i-1)%%50; tiles$y <- -((tiles$i-1)%/%50)
save_plot(ggplot(tiles,aes(x,y))+geom_point(shape=15,size=2.1,color="#bccbd8")+coord_equal()+theme_void()+theme(plot.background=element_rect(fill="white",color=NA),plot.margin=margin(20,20,20,20)),"people")
save_plot(ggplot(tiles,aes(x,y,color=zero))+geom_point(shape=15,size=2.1)+scale_color_manual(values=c("FALSE"="#bccbd8","TRUE"=teal))+coord_equal()+theme_void()+theme(legend.position="none",plot.background=element_rect(fill="white",color=NA),plot.margin=margin(20,20,20,20)),"zeros")
hist <- as.data.frame(table(factor(drug$past_year_count,levels=0:14)));names(hist)<-c("Count","Respondents");hist$Count<-as.integer(as.character(hist$Count))
save_plot(ggplot(hist,aes(Count,Respondents,fill=Count==0))+geom_col(width=.8)+scale_fill_manual(values=c("FALSE"=navy,"TRUE"=teal),guide="none")+scale_x_continuous(breaks=0:14)+labs(x="Drug types used in the past year",y="Respondents")+base,"distribution")
labels <- c(Amphet="Amphetamines",Amyl="Amyl nitrite",Benzos="Benzodiazepines",Cannabis="Cannabis",Coke="Cocaine",Crack="Crack",Ecstasy="Ecstasy",Heroin="Heroin",Ketamine="Ketamine",Legalh="Legal highs",LSD="LSD",Meth="Methadone",Mushrooms="Magic mushrooms",VSA="Volatile substances")
prev <- data.frame(Substance=unname(labels[names(used)]),Percent=100*colMeans(used))
save_plot(ggplot(prev,aes(Percent,reorder(Substance,Percent),fill=Substance=="Cannabis"))+geom_col(width=.64)+geom_text(aes(label=sprintf("%.1f%%",Percent)),hjust=-.15,size=3.9,color=navy)+scale_fill_manual(values=c("FALSE"=navy,"TRUE"=teal),guide="none")+scale_x_continuous(limits=c(0,62),breaks=c(0,20,40,60))+labs(x="Past-year use (%)",y=NULL)+base+theme(panel.grid.major.y=element_blank(),panel.grid.major.x=element_line(color="#e6ecf1")),"substances",h=6.4)
# Separate panels show focal traits on a shared count-ratio scale.
gender_results$Trait <- factor(gender_results$Trait,levels=c("Sensation seeking","Impulsivity"))
save_plot(ggplot(gender_results,aes(Ratio,Gender,color=Gender))+geom_vline(xintercept=1,linetype="dashed",color=muted)+geom_segment(aes(x=Lower,xend=Upper,yend=Gender),linewidth=1.3)+geom_point(size=4)+facet_wrap(~Trait,ncol=1)+scale_color_manual(values=c(Female=teal,Male=coral),guide="none")+scale_x_continuous(limits=c(.88,1.8),breaks=c(1,1.2,1.4,1.6,1.8))+labs(x="Adjusted expected-count ratio (95% confidence interval)",y=NULL)+base+theme(panel.grid.major.y=element_blank(),strip.text=element_text(size=15,face="bold",hjust=0)),"associations")
model_nb <- glm.nb(formula(model1),data=drug)
model_no <- update(model2,no_cannabis~.)
model_country <- update(model2,.~.+country)
model_quad <- update(model2,.~.+I(SS^2)+I(Impulsive^2))
models <- list("Primary"=model2,"Negative binomial"=model_nb,"Without cannabis"=model_no,"Country adjusted"=model_country)
sens <- do.call(rbind,lapply(names(models),function(n){b<-coef(models[[n]]);data.frame(Model=n,Gender=c("Female","Male"),Ratio=exp(c(b["SS"],b["SS"]+b["SS:genderMale"])))}))
sens$Model<-factor(sens$Model,levels=rev(names(models)))
save_plot(ggplot(sens,aes(Ratio,Model,color=Gender))+geom_vline(xintercept=1,linetype="dashed",color=muted)+geom_line(aes(group=Model),color="#c2ced9",linewidth=1)+geom_point(size=4)+scale_color_manual(values=c(Female=teal,Male=coral))+scale_x_continuous(limits=c(1,1.8),breaks=seq(1,1.8,.2))+labs(x="Sensation-seeking expected-count ratio per one-unit increase",y=NULL)+base+theme(panel.grid.major.y=element_blank()),"sensitivity")
country <- data.frame(Country=c("United Kingdom","United States","Other countries"),Percent=100*c(mean(drug$Country==.96082),mean(drug$Country==-.57009),mean(!drug$Country%in%c(.96082,-.57009))))
save_plot(ggplot(country,aes(Percent,reorder(Country,Percent)))+geom_col(fill=navy,width=.55)+geom_text(aes(label=sprintf("%.1f%%",Percent)),hjust=-.2,size=5,color=navy)+scale_x_continuous(limits=c(0,66))+labs(x="Share of the analyzed sample (%)",y=NULL)+base+theme(panel.grid.major.y=element_blank()),"countries",h=4.7)
# Marginally standardized predictions: average over the observed sample of other covariates.
# Set age, gender, both focal scores explicitly; keep other traits and education as observed.
predictions<-list()
for (m in c("linear","curved")) for(a in seq_along(levels(drug$age))){
 model <- if(m=="linear") model2 else model_quad
 curves <- do.call(rbind,lapply(c("Female","Male"),function(g)do.call(rbind,lapply(seq(-1.5,1.5,length.out=61),function(score){
 new<-drug;new$age<-factor(levels(drug$age)[a],levels=levels(drug$age));new$gender<-factor(g,levels=levels(drug$gender));new$SS<-score;new$Impulsive<-0
 mu<-mean(predict(model,newdata=new,type="response"))
 data.frame(Score=score,Expected=mu,Gender=g)
 }))))
 predictions[[paste(m,a,sep="-")]]<-curves
 save_plot(ggplot(curves,aes(Score,Expected,color=Gender))+geom_line(linewidth=1.25)+scale_color_manual(values=c(Female=teal,Male=coral))+scale_x_continuous(breaks=c(-1.5,0,1.5))+scale_y_continuous(limits=c(0,12),breaks=seq(0,12,3))+labs(x="Sensation-seeking score (transformed units)",y="Model-estimated number of drug types")+base,"curve-placeholder")
 file.rename("docs/assets/curve-placeholder.pdf",paste0("docs/assets/curve-",m,"-",a,".pdf"))
}
write.csv(hist,"docs/assets/count-distribution.csv",row.names=FALSE)
write.csv(prev,"docs/assets/substance-prevalence.csv",row.names=FALSE)
write.csv(gender_results,"docs/assets/adjusted-associations.csv",row.names=FALSE)
write.csv(sens,"docs/assets/sensitivity.csv",row.names=FALSE)
summary<-list(n=nrow(drug),excluded=nrow(raw)-nrow(drug),zeros=sum(drug$past_year_count==0),zero_pct=100*mean(drug$past_year_count==0),mean=mean_count,ss_female=exp(female["SS",1]),ss_male=exp(male["SS",1]),dispersion=summary(model2)$dispersion,age_levels=levels(drug$age))
write_json(summary,"docs/assets/summary.json",auto_unbox=TRUE,pretty=TRUE)
