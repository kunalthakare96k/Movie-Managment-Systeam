package Controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;

import Entity.Movie;
import Service.MovieService;

@Controller
public class MovieControler {
	@Autowired
	private MovieService sc;
//	@GetMapping("/add")
//	public String getpage() {
//		return "Insert.jsp";
//	}
//	@GetMapping("/getpage")
//	public String Getpage(Movie m) {
//
//		return"FetchData.jsp";
//	}
	@GetMapping("/")
	public String mv() {
		return"HomePage.jsp";
	}
	
	@PostMapping("/save")
	public String getMovie(Movie m,Model model) {
		Movie saveMovie = sc.SaveMovie(m);
		model.addAttribute("Savemove", saveMovie);
		return"Sucess.jsp";
	}
	@GetMapping("/get")
	public String getdata(Model model) {
		 List<Movie> movie = sc.FetchData();
		 model.addAttribute("movies", movie);
        return "Fetch.jsp";		
	}
	@PostMapping("/update")
	public String UpdateMovie(Model model,Movie m) {
		Movie updateMovie = sc.updateMovie(m);
		model.addAttribute("Movies",updateMovie);
		return"Update.jsp";
	}
	@PostMapping("/remove")
	public String removeMovie(Model model,Movie m) {
		Movie removemovie = sc.removemovie(m);
		Model attribute = model.addAttribute("Movies",removemovie);
		return "Remove.jsp";
	}
//	@GetMapping("/up")
//	public String up() {
//		return "display.jsp";
//	}

}
