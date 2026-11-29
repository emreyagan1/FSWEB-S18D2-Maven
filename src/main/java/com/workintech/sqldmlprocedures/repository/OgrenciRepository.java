
package com.workintech.sqldmlprocedures.repository;

import com.workintech.sqldmlprocedures.entity.Ogrenci;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface OgrenciRepository extends JpaRepository<Ogrenci, Long> {

    List<Ogrenci> findBySinif(String sinif);

    @Query(value = "SELECT * FROM public.ogrencilistesi()", nativeQuery = true)
    List<Ogrenci> findAllOgrenci();

    @Procedure(procedureName = "sil")
    void removeOgrenci(@Param("p_ogrno") Long ogrNo);
}
