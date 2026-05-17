package com.brygada.courseproject.repository;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import java.util.List;
import com.brygada.courseproject.model.LostItem;

@ApplicationScoped
public class ItemRepository {
    @PersistenceContext
    private EntityManager em;

    @Transactional
    public void save(LostItem item) {
        if (item.getId() == null) {
            em.persist(item);
        } else {
            em.merge(item);
        }
    }

    @Transactional
    public void delete(Long id) {
        LostItem item = em.find(LostItem.class, id);
        if (item != null) {
            em.remove(item);
        }
    }

    public List<LostItem> findAll() {
        return em.createQuery("SELECT i FROM LostItem i", LostItem.class).getResultList();
    }

    public List<LostItem> searchByKeyword(String keyword) {
        return em.createQuery("SELECT i FROM LostItem i WHERE i.keywords LIKE :kw OR i.title LIKE :kw", LostItem.class)
                .setParameter("kw", "%" + keyword + "%")
                .getResultList();
    }

    public LostItem findById(Long id) {
        return em.find(LostItem.class, id);
    }
}
