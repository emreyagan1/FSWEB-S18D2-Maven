
-- FSWEB-S18D2 - DML, Procedures and Functions

-- GOREV 1: Biyografi turunu ekle
-- Daha once calistirildi.
-- INSERT INTO public.tur (ad)
-- VALUES ('Biyografi');


-- GOREV 2: Nurettin Belek yazarini ekle
-- Daha once calistirildi.
-- INSERT INTO public.yazar (ad, soyad)
-- VALUES ('Nurettin', 'Belek');


-- GOREV 3: 10B sinifindaki ogrencileri 10C yap
-- Daha once calistirildi.
-- UPDATE public.ogrenci
-- SET sinif = '10C'
-- WHERE sinif = '10B';


-- GOREV 4: Tum kitaplarin puanini 5 artir
-- Daha once calistirildi.
-- UPDATE public.kitap
-- SET puan = puan + 5;


-- GOREV 5: Adi Mehmet olan yazarlari sil
DELETE FROM public.yazar
WHERE ad = 'Mehmet';


-- GOREV 6: Kisisel Gelisim turunu olustur
INSERT INTO public.tur (ad)
SELECT 'Kişisel Gelişim'
WHERE NOT EXISTS (
    SELECT 1
    FROM public.tur
    WHERE ad = 'Kişisel Gelişim'
);


-- GOREV 7: Benim Universitelerim kitabinin turunu Kisisel Gelisim yap
UPDATE public.kitap
SET turno = (
    SELECT turno
    FROM public.tur
    WHERE ad = 'Kişisel Gelişim'
)
WHERE ad = 'Benim Üniversitelerim';


-- GOREV 8: Tum ogrencileri gosteren ogrencilistesi fonksiyonu
CREATE OR REPLACE FUNCTION public.ogrencilistesi()
RETURNS SETOF public.ogrenci
LANGUAGE SQL
AS $$
    SELECT *
    FROM public.ogrenci;
$$;


-- GOREV 9: Kitap tablosuna yeni kitap ekleyen ekle proseduru
CREATE OR REPLACE PROCEDURE public.ekle(
    p_ad VARCHAR(45),
    p_puan INTEGER,
    p_yazarno BIGINT,
    p_turno BIGINT
)
LANGUAGE SQL
AS $$
    INSERT INTO public.kitap (ad, puan, yazarno, turno)
    VALUES (p_ad, p_puan, p_yazarno, p_turno);
$$;


-- GOREV 10: Ogrenci numarasina gore ogrenci silen sil proseduru
CREATE OR REPLACE PROCEDURE public.sil(
    p_ogrno BIGINT
)
LANGUAGE SQL
AS $$
    DELETE FROM public.ogrenci
    WHERE ogrno = p_ogrno;
$$;


-- KONTROL SORGULARI
SELECT * FROM public.tur;

SELECT * FROM public.yazar;

SELECT * FROM public.ogrenci;

SELECT * FROM public.kitap;

SELECT * FROM public.ogrencilistesi();

-- Fonksiyon ve prosedurlerin kontrolu
SELECT routine_name, routine_type
FROM information_schema.routines
WHERE routine_schema = 'public'
AND routine_name IN ('ogrencilistesi', 'ekle', 'sil');
