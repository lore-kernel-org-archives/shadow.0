Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605925;
	b=gKLlk3hPS1FWLI4Cszc/YN427kPL7UTdfIe6Xt9KPM6i0RmCyMYu8m+AW4d8aATccp/l
	 C5b8AVJsnAo5t9OdLojpOZqa5u+6aasl84lljm08yr8BuDii58E63/wKed8VwuEqOZE3c
	 1G5ag87pUrvaBCfMAdyO4k4tslzQKl84msH+bc8BhkFXj7p2gNoBpxX1vuQKY68crM0pb
	 y+C98Ay4CevzhiuEkyep+BUbLrT6Hd/E+G4Vsvj6zCK5btNCruFnAyaZ9K7tx9nID+F0H
	 dsEhX9qrDF8QDd8seMGZRumpqeGVxGgOf3/YK3IAZdOm9Hoh5nx4iMEX+sosh8uJ8Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605925;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=jhEWEj80ZuhxzqweOOCwiICXefJQaUivSBMq2y2HalE=;
	b=jGiTfnb9kaAvhVIs9oloyIMMWnbxm6CuWE1sL1YFvI780Y2IsIWtEcCftXjmC7s728nU
	 QdnvZcIp0R/m6F73gzi2vONydKZgQTjS/P3kKJjZJMdJWw5HhTmtxsm7dYGSKQGphz5Bt
	 AZ4HTBWVbeAHqkG9ptvXy0JJ/X7IUg3Z9MUaf5AaWtBnEvjKs/kEBPb8+ugXccXvG7wOL
	 yRM9edx4mGHI0hHRwfnGIm24xfBQGars8ZS/oprr55hMp6w3pT1hbU1qNqyw3eqYlqWQC
	 7PAVFzv4aQD7CofHR+UdbH0CKN+14oJdXi323bhQnnUzEXGAq142Yx+Qy7WZmrWo/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hv3zNT9I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85DC606A32D
	for <shadow@lists.linux.dev>; Fri, 18 Dec 2026 14:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hv3zNT9I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FD091F000DB;
	Fri, 18 Dec 2026 14:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605925;
	bh=jhEWEj80ZuhxzqweOOCwiICXefJQaUivSBMq2y2HalE=;
	h=Date:From:To:Cc:Subject;
	b=hv3zNT9IRVcshgvJeE9uR01yUXkUXYKRvdEGJNMLgUN1BiOkfjViUw88swA2JzRY2
	 PQvLhZlnckJwdo6da9vKtSa6RN8MPMJ3EYf1t+7Y2nLv6I5sarki5dGkBaO3N7dDTJ
	 5hRYL0vdu/eZiEXVKN9GCKTaOgdpdxAvHZyt5ZdpAls2X7V7ZV6Oo4MkMSOvfmQY+b
	 FOd4q867CzznWjFxwlNjQGF+uFsZV3TFTssFqGt3Jtswp86tSqBqSvjVqYX4Sj+Z4w
	 L0KVwM8lT+/QvlIcm3ZP0ewaBeYfVpd17/BFNwHoC84+VQ2LrBFxTqnxIObmm4MESC
	 RHC83czieARgw==
Date: Fri, 18 Dec 2026 15:58:41 +0100
From: Alejandro Colomar <alx+shadow@kernel.org>
To: pkg-shadow-devel@alioth-lists.debian.net
Cc: shadow@lists.linux.dev
Subject: Upstream shadow mailing list
Message-ID: <ayVJqY-CSL9b9571@devuan>
X-Mailing-List: shadow@lists.linux.dev
List-Id: <shadow.lists.linux.dev>
List-Post: <mailto:shadow@lists.linux.dev>
List-Help: <mailto:shadow+help@lists.linux.dev>
List-Subscribe: <mailto:shadow+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:shadow+unsubscribe@lists.linux.dev>
List-Owner: <mailto:shadow+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="g7homfs4otodktw6"
Content-Disposition: inline


--g7homfs4otodktw6
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+shadow@kernel.org>
To: pkg-shadow-devel@alioth-lists.debian.net
Cc: shadow@lists.linux.dev
Subject: Upstream shadow mailing list
Message-ID: <ayVJqY-CSL9b9571@devuan>
MIME-Version: 1.0

Hi!

<shadow@lists.linux.dev> is the new mailing list for the upstream shadow
project.  I guess the alioth list will continue to be used by the Debian
downstream package.

The archives can be found at <https://lore.kernel.org/shadow/>
More details of the mailin list at <https://subspace.kernel.org/lists.linux=
=2Edev.html>.


Have a lovely day!
Alex

--=20
<https://www.alejandro-colomar.es>

--g7homfs4otodktw6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslSiEACgkQ64mZXMKQ
wqkI6BAAkFUr5AUshxjY+5U9BVst7hwG7CmAmCwYGrpEZrvL0R9ZOax86eKVaS7R
z0NJK0hTJ0jXVSv2+fXdxIzagSia5qFUonu6WvuVaUXx24o2IPotpA3k2407bxNL
RCtfXWAKvgoXBogpDHk+3n2pXtb3wtUUW+t3lZvGwcN6EGau1Prifx2X806w1IXb
L4erjWzqZiWnWGuKUiaIw6+Hbzfm1tLa7K2eBblyzUWCIUwy2fsTPD1kEb2FUKsZ
r7oM57dHoPfW7nan1S4lpEfAUJO2UavZiQMdX+oZTvEXK6Bbe7dpxxKGnXSWDz6x
TZZxGrA3VXNhHucJ4H4H4I1X3xp+dugeOvqWBOY/3OWYRtCnKqvHQlWtsdi18h02
YvxgEKmFISyAGCnad3yHU3Ll8qeF50dfFt2+ndSiCOXq9NZABIKPYqBiQaQHYlqf
I4q2++zyk65u/iMAY1U7kyig0UVJ8nixY+SP293XQv9ARnl20qaLGGt9M//s6eKl
1Brp2u6RqBjMKIvmSRjTD+HAJH1O8TgJ84mA/ZXx+ZbIzbXdENyoYfREhNnV9qwX
3KyiIInphIAUrMw7qAPRoNNSprcPP1HjOYMzHml0Te5N7eUfQswvITz15ldUeW7f
SvrqiQqjAXjbBMDEUezhNbCBtMXKc9UGKI6Cmn9kBHwA6P40cO4=
=qnIw
-----END PGP SIGNATURE-----

--g7homfs4otodktw6--
