package Dao;

import org.springframework.stereotype.Repository;

import Entity.Movie;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
@Repository
public class RemoveOperation {
	EntityManagerFactory entityManagerFactory = Persistence.createEntityManagerFactory("kunal");
	
	public Movie remoMovie(Movie m) {
		EntityManager entityManager = entityManagerFactory.createEntityManager();
		EntityTransaction transaction = entityManager.getTransaction();
		transaction.begin();
		Movie merge = entityManager.merge(m);
	   entityManager.remove(merge);
	   transaction.commit();
		return merge;
		 
	}

}
