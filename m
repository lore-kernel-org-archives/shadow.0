Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595374;
	b=YdZC25Ft2EDtSridnI7h6EV16U4V1GXRyv8il+o7SYVTpKEI7ZgCO4WwxWC+C5Omi1iO
	 ibxaQzCnmEvbMN6oy7lq+ylLQWsvK4cWLiboeLiZIDGMasf6az4U9J7W6pkNY02/9G+DL
	 qy/xk13NJWR93AY2e5EbyhIP7RmgrOvq2vPriE2AsA9U32Ysem5xeHQcw5bNISD09ItSx
	 851YeNMWaBQT2RvfuThOVeY/3qlH2Iyug0DjsbJR6VHXIor5riGBrRB0ccIq47fpLoGaQ
	 JrpQGy1YaCTj82zwQeuCeKDOJeaXugFaLGGUq0pCrY3ZWXrpumG6G8C6ep1ASenuuFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595374;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=uP+etqN5xS1kfEGM1lUhwpM3EZ0hC7tMa9i46jKq7no=;
	b=ErnNZuC7zoP1fZbsFrDXNo25vO7lChbi/FL4EzXArCek89+uReiExX6vFiDJd0Mw5Lm/
	 lXCl93VmqO+K++uTx2Nnva+9rnyESQlm5mPSUuspnduF41/uv8rbwmrrDGke+BG6MO1ms
	 1g8fGADq+NlzfXKO76g+5AZRctvNMJ5Wa5voqPPbuKODLFtNcfH6htS+8irPfYveRC/0g
	 UFosPpWcs1MPYCk6SnnIsN6gFzJtroHM9ZfL3v6+fs8x8xfG9+raFUumrnXMsvzuNlW5G
	 hfdeVR9JE2EF7+SFm5aHMyQZxj7SBIzj7m+WruRboJpBMcuulJPaaES2UFk0gMlGQhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEtNDYnB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53157606A683
	for <shadow@lists.linux.dev>; Fri, 18 Dec 2026 12:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEtNDYnB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 572AE1F000D9;
	Fri, 18 Dec 2026 12:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595374;
	bh=uP+etqN5xS1kfEGM1lUhwpM3EZ0hC7tMa9i46jKq7no=;
	h=Date:From:To:Cc:Subject;
	b=WEtNDYnBlsVXZSMd9I+3GB20v/8QlWpHwj4l7FmggbJNA7Ks0f1wLBSLoC3ZDXChV
	 HUlQBGi4IkJFLNLGJNd+C8lxQ6gW9WS2WJKB6N7qVh0/YC6UfuoJ5fZR+zGta26VRq
	 wUKnxB+szhKyKeLgkSoWh1tTkNckUY4UlndcabtOHqimC74cWXkS5rSEJi1TT9yblE
	 65HewxrdKoIPv26NgDw3c/dRSgRxT2MMcULb0nGudbjFcI0pf4dadUG3jFzGPKAXAL
	 ew32ZS3HH3/CQ97cInJefjYNZF9g09cPSXZE1oWJ1KpFizTrmmXDf8BdP4Cce7ofRb
	 BQ/YvxwzjG9EA==
Date: Fri, 18 Dec 2026 13:02:51 +0100
From: Alejandro Colomar <alx+shadow@kernel.org>
To: shadow@lists.linux.dev
Cc: ~hallyn/shadow@lists.sr.ht
Subject: shadow-4.21.0-rc2 pre-release
Message-ID: <ayUfVZKYHWavkQwB@devuan>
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
	protocol="application/pgp-signature"; boundary="5n2gdxdb5i3snkrm"
Content-Disposition: inline


--5n2gdxdb5i3snkrm
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+shadow@kernel.org>
To: shadow@lists.linux.dev
Cc: ~hallyn/shadow@lists.sr.ht
Subject: shadow-4.21.0-rc2 pre-release
Message-ID: <ayUfVZKYHWavkQwB@devuan>
MIME-Version: 1.0

Gidday!

A pre-release is available:

	shadow-4.21.0-rc2 - shadow utils

Tarball download:
<https://github.com/shadow-maint/shadow/releases/tag/4.21.0-rc2>
Git repository:
<https://github.com/shadow-maint/shadow>


And we have a new mailing list:

Address:
<shadow@lists.linux.dev>
Archives:
<https://lore.kernel.org/shadow/>
List details:
<https://subspace.kernel.org/lists.linux.dev.html>


Have a lovely day!
Alex

--=20
<https://www.alejandro-colomar.es>

--5n2gdxdb5i3snkrm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslIOoACgkQ64mZXMKQ
wqltORAAuON7G1oyBfsmHG+tg4CISClBB7i7cTbSod4yhPzXEz0ebcWAQR3Gu4B9
3l/9WWHUzTsbFjUXmLHllBqtDRCnC925CC4hyAOZX0M/FM0QQHBXGLUbdTTBYUhj
qvfvq4n43adRYVaxWQAd4r2OkMULhkRovDg7clHNeFMGHhz2xg5uK6qGZs1vkh9o
7U5ZQKHr1k5CxtBvMzNV/Apt9P+GWgwalIwEAW2NzAWMOQHGysltJSxQIGG2v0Nt
QjVgyLMvY34NyByJ3MEhsf14OhP2Cv1B33epHCRv7fTaNlHi3ISgatsoiVbVj3jM
8Z22QqItnthIlsuGWMaIA3qovikjjCoTCYuxYxo+6xo6BiilSP2hJ259JJNHXfS9
9JK3XZvm3vqlksYDyIHYXjHDnlFE4os60MWhf6HcQ1ict/rC7WNl1Bio1APfKxWD
dO8qS3T0dvZ+RqStu0FC5Ig55yCduiAh136+Hci7GWt8ktF9HCixd7NVIckwI4/M
YPPamVNdoKiTPInR1RRdhMFcyPbiBkl1rT2MdPDlYvToh2grEcxfA1Yc9xgmy1Ej
aiOr3FZInrqnclx2O0bHPn8goPKmialWme4Lhwbtr2Bp8bqlnm2ztb8vmFxHXzMR
PNxgn+xL//CumcadqIhIAeDbtD/O1aoH4LxrFgvTszjpSmWeXsA=
=+WSG
-----END PGP SIGNATURE-----

--5n2gdxdb5i3snkrm--
