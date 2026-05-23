package Dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import Entity.Movie;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import jakarta.persistence.TypedQuery;

@Repository
public class FetchMovieew {

    EntityManagerFactory entityManagerFactory =
            Persistence.createEntityManagerFactory("kunal");

    public List<Movie> getdata() {

         EntityManager entityManager = entityManagerFactory.createEntityManager();
         TypedQuery<Movie> query = entityManager.createQuery( "Select m From Movie m",Movie.class);
         List<Movie> resultList = query.getResultList();

        return resultList;
    }
}