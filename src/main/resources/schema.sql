
-- GOREV 8: Tum ogrencileri gosteren fonksiyon
CREATE OR REPLACE FUNCTION public.ogrencilistesi()
RETURNS SETOF public.ogrenci
LANGUAGE SQL
AS $$
    SELECT *
    FROM public.ogrenci;
$$;
@@

-- GOREV 9: Kitap ekleyen prosedur
CREATE OR REPLACE PROCEDURE public.ekle(
    p_ad VARCHAR(45),
    p_puan INTEGER,
    p_yazarno BIGINT,
    p_turno BIGINT
)
LANGUAGE SQL
AS $$
    INSERT INTO public.kitap(ad, puan, yazarno, turno)
    VALUES (p_ad, p_puan, p_yazarno, p_turno);
$$;
@@

-- GOREV 10: Ogrenci silen prosedur
CREATE OR REPLACE PROCEDURE public.sil(
    p_ogrno BIGINT
)
LANGUAGE SQL
AS $$
    DELETE FROM public.ogrenci
    WHERE ogrno = p_ogrno;
$$;
@@
