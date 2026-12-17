
package vn.iotstar.config;

import org.sitemesh.builder.SiteMeshFilterBuilder;
import org.sitemesh.config.ConfigurableSiteMeshFilter;

import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class SiteMeshConfig {

    @Bean
    public FilterRegistrationBean<ConfigurableSiteMeshFilter>
            siteMeshFilter() {

        ConfigurableSiteMeshFilter filter =
                new ConfigurableSiteMeshFilter() {

            @Override
            protected void applyCustomConfiguration(
                    SiteMeshFilterBuilder builder) {

            	builder
                .addDecoratorPath("/admin", "admin.jsp")
                .addDecoratorPath("/admin/*", "admin.jsp")
                .addDecoratorPath("/*", "user.jsp")
                .addExcludedPath("/css/*")
                .addExcludedPath("/js/*")
                .addExcludedPath("/images/*");
            }
        };

        FilterRegistrationBean<ConfigurableSiteMeshFilter>
                registration = new FilterRegistrationBean<>();

        registration.setFilter(filter);
        registration.addUrlPatterns("/*");
        registration.setName("siteMeshFilter");
        registration.setOrder(1);

        return registration;
    }
}
