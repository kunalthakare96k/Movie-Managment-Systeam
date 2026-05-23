package Configuration;

import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;

@Configuration
@ComponentScan(basePackages = {
	    "Dao",
	    "Service",
	    "Controller"
	})
public class Config {
	

}
