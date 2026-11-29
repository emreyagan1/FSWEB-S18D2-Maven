
-- GOREV 1: Biyografi turunu ekle
INSERT INTO public.tur (ad)
SELECT 'Biyografi'
WHERE NOT EXISTS (
    SELECT 1
    FROM public.tur
    WHERE ad = 'Biyografi'
);
@@

-- GOREV 2: Nurettin Belek yazarini ekle
INSERT INTO public.yazar (ad, soyad)
SELECT 'Nurettin', 'Belek'
WHERE NOT EXISTS (
    SELECT 1
    FROM public.yazar
    WHERE ad = 'Nurettin'
      AND soyad = 'Belek'
);
@@

-- GOREV 3: 10B sinifindaki ogrencileri 10C yap
UPDATE public.ogrenci
SET sinif = '10C'
WHERE sinif = '10B';
@@

-- GOREV 4: Tum kitaplarin puanini 5 artir
UPDATE public.kitap
SET puan = puan + 5;
@@

-- GOREV 5: Adi Mehmet olan yazarlari sil
DELETE FROM public.yazar
WHERE ad = 'Mehmet';
@@

-- GOREV 6: Kisisel Gelisim turunu olustur
INSERT INTO public.tur (ad)
SELECT 'Kişisel Gelişim'
WHERE NOT EXISTS (
    SELECT 1
    FROM public.tur
    WHERE ad = 'Kişisel Gelişim'
);
@@

-- GOREV 7: Benim Universitelerim kitabinin turunu Kisisel Gelisim yap
UPDATE public.kitap
SET turno = (
    SELECT turno
    FROM public.tur
    WHERE ad = 'Kişisel Gelişim'
)
WHERE ad = 'Benim Üniversitelerim';
@@
