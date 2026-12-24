Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130938;
	b=zJb1Ic6RMFYhBvgaLybGe+aHSgsxK4/bT0bJqeOwmTt63F6z2lLIcSG5DL3YQU0RrZgJ
	 OwFecVNtSv3dZ7r5sDd9KReaaHtMctKprTJQ05VoKIa6wFaI9WHkh4hOoY6wipfDCI6UD
	 Dip+76/ZLPVEE6XCgTcz0r2UJfuWywfrx/8XkHSweN0saKFOC0rLsFjhviD1qDxGZt2Qy
	 IVmXYRC86fOSYQMw1h/mrN2WkoDyUjCWqxw4QWdlXOkizQ9rTA3jIi/5OpWFHJDvra/T+
	 avx6POCaOnXI5k6XIjBghoOSEXNGKUwVFLjqQdej8V5pUJyrrbbGE4euecHNzvalZaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130938;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uDo8GAqVMVkFrmbdqAan4Xxb7Mc7Gc1yWdzOsqqgdTc=;
	b=PzPA5HPEDnbHZ0Q8z9Ec6MmKHzIA8orI7Y87yZvW3PIJpFGfDDRFM/9XPTqJ5mybqGWU
	 Vg9IOJru2w5epgscU1tbxT4LdPrlSONQW7Z3r80f8iQYFUkVhe4KQmH5QTD+V+Pw/6GrT
	 1lOauhoBBAToBDODd8HRu7xkfKoar/26mgzW2WfjA1632NJPcg8MSYynnLFXrD376A2/3
	 ddfdNLQpcVwM3rVodhAPDj3reoPDJVRTh4c9iWaZ2S9DZ3+GYpB1zt7nuWJP96VikG9+v
	 2GG/gcjZ3gb7tgwxVJlMyreZbKDIGisYcK8lw2B2XPelVI9mFGFRExkE//zGS/pSZsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMkSoI16;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C0F606A31A
	for <shadow@lists.linux.dev>; Thu, 24 Dec 2026 16:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMkSoI16
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4E551F000DD;
	Thu, 24 Dec 2026 16:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798130937;
	bh=uDo8GAqVMVkFrmbdqAan4Xxb7Mc7Gc1yWdzOsqqgdTc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RMkSoI16TvGOB0pWGcTACSOMxTgVTskQpoRa5ch7EOTWZulQD4gX3bAXaU3A0gBdm
	 M+yC8th9uf+s97eUI2BlxxsNmuQY3TVGlyu9+xeL+wCIJQ33n4orXDu5OpqJYyeosq
	 AgRiWqkBU8dVv/2anee8SccLkdWq2tdRkvAPhH9MRG64UjNTq4mIdjJjTKiqJBqlDT
	 Q/dihlzvFVcSsloDUq1aLlLs6chDLHvEd9ZeGEhST8jxfiKHln+VJdZNpPb3P1n8e/
	 ty0gOjifrmnmGNQtEYRQ0OvAfPnympWAIid832FmmXu7Vi6Cz8DwwwKo7GUH8UZtat
	 44VsHevysL1zQ==
Date: Thu, 24 Dec 2026 17:48:47 +0100
From: Alejandro Colomar <alx+shadow@kernel.org>
To: shadow@lists.linux.dev
Cc: Serge Hallyn <serge@hallyn.com>, Iker Pedrosa <ipedrosa@redhat.com>, 
	lwn@lwn.net
Subject: shadow-4.21.1 released
Message-ID: <ay1LusiZ-4CA9CyT@devuan>
References: <ay0eEVbskIcYMOCz@devuan>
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
	protocol="application/pgp-signature"; boundary="hwr5ispqxoqrgp44"
Content-Disposition: inline
In-Reply-To: <ay0eEVbskIcYMOCz@devuan>


--hwr5ispqxoqrgp44
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+shadow@kernel.org>
To: shadow@lists.linux.dev
Cc: Serge Hallyn <serge@hallyn.com>, Iker Pedrosa <ipedrosa@redhat.com>, 
	lwn@lwn.net
Subject: shadow-4.21.1 released
Message-ID: <ay1LusiZ-4CA9CyT@devuan>
References: <ay0eEVbskIcYMOCz@devuan>
MIME-Version: 1.0
In-Reply-To: <ay0eEVbskIcYMOCz@devuan>

Hi,

4.21.0 had a regression which was a security vulnerability.  We've
published 4.21.1 with a fix for it.

Here's the vulnerability report (slightly tweaked by me):

    > From: Dickson Wu (SEAL & CertiK) <dickson.wu@certik.com>
    >
    > newuidmap and newgidmap: a login name can be read as someone else's
    > UID (4.21.0 only)
    >
    > verify_range() passes the login name to have_sub_uids()
    > (src/newuidmap.c:38, and the same in newgidmap.c:41), and the
    > lookup in lib/subordinateio.c also accepts a UID there.  So a
    > user called "01009" is treated as UID 1009 and gets that user's
    > subordinate ID range.
    >
    > On 4.21.0, useradd refuses "1009" and "01007", but accepts
    > "01009".  In my run, user "01009" (UID 1011) read and changed
    > a private file from a rootless container of the user with
    > UID 1009, and killed its process.  An ordinary user asking for
    > the same range was refused.  It also works the other way round:
    > the user with UID 1019 could use the range of a user called
    > "01019".
    >
    > In 4.20.5 useradd refuses "01009", so I'm not claiming that
    > release is affected.  It needs an unusual login name, so I'd put
    > it at Medium.  The fix would be to look the caller up by the
    > real UID, and to refuse names made only of digits.  I haven't
    > tested that.  The scripts for this one are ready if you want
    > them.

Since 4.21.1 had only been out for 3 hours and distros have not packaged
it yet (AFAICS), I'm avoiding linux-distros@ and oss-security@, and
instead publishing this email to the same recipient list.

4.21.1 is already available:

Tarball download:
<https://github.com/shadow-maint/shadow/releases/tag/4.21.1>
Git repository:
<https://github.com/shadow-maint/shadow>


Cheers,
Alex

--=20
<https://www.alejandro-colomar.es>

--hwr5ispqxoqrgp44
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmstTO8ACgkQ64mZXMKQ
wql3AQ//XY58hIX+IgxjVpqaugjePijz5WbIIJ2Kbze4KxEPehQ0SGqefyAYAqA2
VEuNX2Ep9s+l5TiRzC4CLIhUBk2uUyH+zDPcCcEP5n97yAQfbts7rPfHSR2sNIGj
uM/+ykh0wd9X0dFrZ/sSyrY17KRF7eiRl4Cu6NnR4XF+4WrdmvdaiWTNqqppDUeM
xr3Pmy8fVZNLnvA8Bp94TJ7IwuBxdQnFxks8WgcFZh14zM4SnhbXKGl/bAR0NCaD
icmc7CyJJiwTx9PQKNQ9fEB2bF41MFRfA8PZY0XDZOmC+CpaUpW4J188qzPyprpD
ztX/4JtGL1pEfWli4S4j0detcwJqHIMSSBmfwJI9nMDmLwELalIX5MbgeRu6a9al
alajqm+13XTlhbuDSKTDIr4tK1jmzctI9hTY8aDCAzNRi0MQTYfSiRTILd528JRX
eIK1ufL8QBVtPhKia8NvMmoZ/0ix4O3KrcZO3hWC+u0qt+ngbtWGWVwbZ1/buAy8
1ja2cCqdbOFt7x83vhvaT3OHTgGFfAu5F0KdNSZgbCTeuVGbkPxD53EyN9eIl92Z
71nr3TYTrX3Wdo7aRgayd0JHRTn1bVr1p9tg1OOJezdLa5+wdojjMFf4RJPGuZoo
bEsEvqw9sK6IT5DXO4TFKk3o66t2iB2P1rOPnA0rYU5XQ8lg3XY=
=1mHt
-----END PGP SIGNATURE-----

--hwr5ispqxoqrgp44--
