package Dao;

import org.springframework.stereotype.Repository;

import Entity.Movie;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
@Repository
public class UpdateOpration {
	EntityManagerFactory entityManagerFactory = Persistence.createEntityManagerFactory("kunal");
	public Movie update(Movie m) {

	    EntityManager entityManager =entityManagerFactory.createEntityManager();

	    EntityTransaction transaction =entityManager.getTransaction();
	    transaction.begin();

	    Movie movie = entityManager.merge(m);
	    transaction.commit();
	    entityManager.close();
	    return movie;
	}
}
