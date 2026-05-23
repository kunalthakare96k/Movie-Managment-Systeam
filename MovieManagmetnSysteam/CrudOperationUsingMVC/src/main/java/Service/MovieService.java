package Service;

import java.util.List;

import org.eclipse.tags.shaded.org.apache.regexp.recompile;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import Dao.FetchMovieew;
import Dao.MovieDao;
import Dao.RemoveOperation;
import Dao.UpdateOpration;
import Entity.Movie;

@Service
public class MovieService {
	@Autowired
	private MovieDao da;
	@Autowired
	 private FetchMovieew mm;
	@Autowired
	private UpdateOpration u;
	@Autowired
	private RemoveOperation r;
	
	public Movie SaveMovie(Movie m) {
		return da.insertMovei(m);
	}
	
	public List<Movie> FetchData() {

        return mm.getdata();
    }
	public Movie updateMovie(Movie m) {
		
		return u.update(m);
	}
	
	
	public Movie removemovie(Movie m) {
		return r.remoMovie(m);
	}

}
