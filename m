Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119528;
	b=uO+yXKT4sS7YldIagzj5/vq3ryftlpPHZRDCmXRAFFGg3jLIM3p8M4m/Nt0lpQrqjHkY
	 YYH5a0smik+5rahANe3AshP1tZjfE0s3K2zVDNVCnrHyyBYS5i6VleZdU3eamsB6GBhpt
	 nHGq9AW6bqxANwj0VO3Ocfu87nMAMiCWyYcadVk0PSsFAKxnLxOlqRIf5IrFLzOwaRZcn
	 6OPneYkZJWym/+IxfRj+6N/r1qBiGEigEodgmIZPXM8Fp/BP+Gf6eC3dvPVloqD7NdaxQ
	 XT6tm+6SMYspplnX34ps0IZY0pQrsq1LQKUWTANs8zT818iKzWx3Jp4W3CxTiykyNkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119528;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=K0XBKecuc8oNk/ugJMRWyJcnLGVR/qIgLFPVgTVRZQY=;
	b=dAAkrYASNBp8eXRct49or19fOFRsMDQgbrXRStU2FweVsR4bRtQ90G7erRrXI/qQrmKM
	 gEf5zSZBhTW2ZzS4vIrPu97q/KC9bL5/87Hwbi5tj0LZfaUbXE57/o//kJAKPEQKiQQzH
	 LXZ0Jl1JBNB0oLZ8C19OGm++UxD+BnCtimjVN/HV/VmbnpnI2MwKCZEGvCPYT2O2EDBs/
	 CkXyEyVFj+wSvvjp/Gkqdk/twM3uNUaMknjvWstgNbnWGU9Oj4lXVgP6Vmxtk82GLmcxv
	 YG8QN2xdQU6mLosalgj1L6dWWnMMsq66jQi9rzrA5ZSlpBcRHckuaRrRYVmJ/f/c7Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cemCLK92;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24473606A689
	for <shadow@lists.linux.dev>; Thu, 24 Dec 2026 13:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cemCLK92
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A52A01F000D9;
	Thu, 24 Dec 2026 13:38:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119527;
	bh=K0XBKecuc8oNk/ugJMRWyJcnLGVR/qIgLFPVgTVRZQY=;
	h=Date:From:To:Cc:Subject;
	b=cemCLK92t2/3nX/q0zFBupN/WhgotVbq248LI/zSiGLnt4nC8ntmMYJ/iUYd1v2TZ
	 qKOlKgclgMtp+8vSCpXQRD4CyO/MSzH4Tlpgt6w/DbeqtZTA3TWXczKvV9KIimH7XD
	 UndawvX++euc0s1tfexpVRiEeuEQaGao3CkYZqz26D2BFmvVQDU93OeWN22/tCmpUr
	 dRJFfCq5/cGxbuvdwhp9EJu8VbXRflCN6zkWsCoGnpmzx/t+BxBXEDtKE/o2ypTa3Q
	 u9syYErEBIqjUhfX3eyX4vKXCIsbzpWE2f6utThCPXnbWeK4PDjbQuYH4q/GPA2fNS
	 i9cQd5k/7Y/3Q==
Date: Thu, 24 Dec 2026 14:38:37 +0100
From: Alejandro Colomar <alx+shadow@kernel.org>
To: shadow@lists.linux.dev
Cc: Serge Hallyn <serge@hallyn.com>, Iker Pedrosa <ipedrosa@redhat.com>, 
	lwn@lwn.net
Subject: shadow-4.21.0 (Jumping Jack) released
Message-ID: <ay0eEVbskIcYMOCz@devuan>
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
	protocol="application/pgp-signature"; boundary="zsej6thro7qqsham"
Content-Disposition: inline


--zsej6thro7qqsham
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+shadow@kernel.org>
To: shadow@lists.linux.dev
Cc: Serge Hallyn <serge@hallyn.com>, Iker Pedrosa <ipedrosa@redhat.com>, 
	lwn@lwn.net
Subject: shadow-4.21.0 (Jumping Jack) released
Message-ID: <ay0eEVbskIcYMOCz@devuan>
MIME-Version: 1.0

Gidday!

We're proud to announce:

	shadow-4.21.0 (Jumping Jack) - shadow utils


Tarball download:
<https://github.com/shadow-maint/shadow/releases/tag/4.21.0>
Git repository:
<https://github.com/shadow-maint/shadow>

Thanks to all the contributors to this release (in BCC)!

The release was planned for tomorrow, but we've advanced it one day, as
the RCs had been very quiet.


Have a lovely day!
Alex


=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D NEWS =3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Breaking changes
~~~~~~~~~~~~~~~~

-  Defaults:

   -  /etc/porttime is now disabled by default
      See <https://github.com/shadow-maint/shadow/pull/1761>.

Un-deprecations
~~~~~~~~~~~~~~~

The following features were deprecated, but are now un-deprecated (that
is, we plan to support them).

-  passwd(1):
        -k, --keep-tokens
-  shadow(5):
        .sp_lstchg

Deprecations
~~~~~~~~~~~~

New deprecations:

-  /etc/porttime (affects su(1) and login(1))

Sustained deprecations:

-  Password aging:

        chage(1):
                -I,--inactive (also the interactive version)
                -M,--maxdays (also the interactive version)
                -W,--warndays (also the interactive version)
        passwd(1):
                -x,--maxdays
                -i,--inactive
                -w,--warndays
        useradd(8):
                -f,--inactive
        usermod(8):
                -f,--inactive
        login.defs(5):
                PASS_MAX_DAYS
                PASS_WARN_AGE
        /etc/default/useradd:
                INACTIVE
        shadow(5):
                .sp_max
                .sp_warn
                .sp_inact

Other
~~~~~

We changed our mailing list.  Now it's <shadow@lists.linux.dev>.

--=20
<https://www.alejandro-colomar.es>

--zsej6thro7qqsham
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmstIFcACgkQ64mZXMKQ
wqkKAw/+PPb+YRCPBkysKNzGLwNrY1uho+fmXINTOyzP9dQWeDWUybIGRpRENyXc
V3qJWx/xTDN16r/lM1MP9Z52cL6HfSesfyroPW9cpGQJo11xFQTROXLWChj8ykEM
4hFjGw1NOFRurx0WjStBXnhODOdaU5NYnev8sceLWsgjQLcN2yxSRyxPO83d1QsI
kkTyDN8H1SqFd8aL14cGrvEVhPbEkNnNpKt08koy2pjXX52B8a0HEGwZE7FWHlgo
dnUsFOr4GMrBbDP84YIBQAaVIsNkdnXjUxc1pGDLxJKAq5t4p7kB/3u92P6aUPtA
+v8i+RjEiPpB+PO19Un18rTADdOVCoLJYUbNec6Et60ag39DKj4qR29W/a3EMSnd
nbHMdkXkKVChzy4uRJo9a84O6SjFH5MOjRa1Pueb4mf0UkywTegkyKc0uIxGxmX8
PYy/h7+pIp9Jo5+MybEmVFbmUCIiHVXcjO0FJmFJYtRYj6zV6XCsXMo3k3RVCDmU
9BxhRyS7LTFI2PHkrxZw05lZG/vzRrHSAQnPSSwqLdM26GuHiVNhIkzkPSEJAUIO
xVMA9vbMUmqAbZNVPfCf6N2LpsW6NHDWfwM1RC9JVrj7b2GABFF0CAW05jIAd0ZX
g0utBl1SkWwahc+Cy4J9NgU5JD0ioO8XKqCuICelIG9C2eWZ9N8=
=9gxg
-----END PGP SIGNATURE-----

--zsej6thro7qqsham--
