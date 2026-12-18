Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630823;
	b=TvfdayO0pgWU2j8D1SoUXQWFYu50+6pbCRUhf/HHUgDhjWgxAVJpSt7NCAorNTRQvxIE
	 DuDGjXhg9uXIkURc/ULjw0XTxN0p20+ezGxp3n5jVqMocBpJLy6NLK8OQ5eUQRzBPj2PD
	 /rqJC82un7/f4TH1VMF47LWl7G/paSJ/aGeREQImt1O83f8iYH2gsI1Vdja6+lXe27Vq7
	 PVnOw9nmLvWgt/qO3VanuOj7hXLDWUvBecRmlm8ayQZRLTLtYx8wHWAVXIYA3alzRcJFA
	 peG4l8u32qrUrcSMBoNwZ+CYagAj33NcGrYFVg0YrVx6cmv6Lm+b652AZIYrKnssnbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630823;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uIGmY5Ia9c0r0+u6Dl/x2ePnf2+DKJreqFWpMqOiuf0=;
	b=WQsPKV9SraJwD6ZnxAWWE0/jYTk2K83+Ek6qPZt1PGkSVfRt6kp3672zdF9fV4K7L7us
	 PK/uElH6Vp/JTan06T+JCd5B67l6XjC63M0oGtuZLyNtio3+crnFMsHiuRKR3ei9971TN
	 C0yh8nWkWDwvfm2Ok1qJGcv5hbtC+rNzIP89MPUnkP7KbMDlXfIKn1HrML8lOVul3jQD0
	 h2uRbCSnfwLolKgiqgIoy86bhpFz8RBc4qJDd96wEc54id9Aib/F1AYD2rzatxkZI25OK
	 djm1jvRIAp4fOoziQKwXH6oVGfNnYuu3i81/iVG+CxxftSX5DspuZ9lEa1fe++muQLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AG6O9TnU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A276606A32D
	for <shadow@lists.linux.dev>; Fri, 18 Dec 2026 21:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AG6O9TnU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C54C61F000D9;
	Fri, 18 Dec 2026 21:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797630822;
	bh=uIGmY5Ia9c0r0+u6Dl/x2ePnf2+DKJreqFWpMqOiuf0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AG6O9TnUudKw2DI7ndRd1IuQE87rOa7JglSQlSz0XFgDG6iqtMy6keVGSN46l8zop
	 pD3a2gJ7ldF/arZ3SRwFJME+eP8E7OgT9WrjQTip3YjzcTZ3T/1L7XPMHiPkDs0rR/
	 KL8ksxGf2fOIIFy12kUiCtC2+TPwjSSVOxvUlCS9Ve4nK6YhabFJf2SQGQhu2tU6NP
	 OklORp4UJtYaivr2/g+L53zaFup/v4Ehu+NkMBYYvlNu9HweF4xG4hyToMXHRMybmA
	 OZqlMmnRuMRjlg45fNYq000YXDZgFE2j9kbQX3Gn/lpYva1ORPEKcjFZvKiiYW6Fb4
	 Iav/Iiy583Gxw==
Date: Fri, 18 Dec 2026 22:53:38 +0100
From: Alejandro Colomar <alx+shadow@kernel.org>
To: Rafael Fontenelle <rafaelff@gnome.org>
Cc: shadow@lists.linux.dev, serge@hallyn.com
Subject: Re: Question about shadow's man pages translation
Message-ID: <ayWo9_BFOz-5Eyya@devuan>
References: <CAFPa+S=2qKUgvT07b1UZ=UErjLH_iHDdo5=hpsF_47DKBpS3tQ@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="mwpiyz6oed3azzqt"
Content-Disposition: inline
In-Reply-To: <CAFPa+S=2qKUgvT07b1UZ=UErjLH_iHDdo5=hpsF_47DKBpS3tQ@mail.gmail.com>


--mwpiyz6oed3azzqt
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+shadow@kernel.org>
To: Rafael Fontenelle <rafaelff@gnome.org>
Cc: shadow@lists.linux.dev, serge@hallyn.com
Subject: Re: Question about shadow's man pages translation
Message-ID: <ayWo9_BFOz-5Eyya@devuan>
References: <CAFPa+S=2qKUgvT07b1UZ=UErjLH_iHDdo5=hpsF_47DKBpS3tQ@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAFPa+S=2qKUgvT07b1UZ=UErjLH_iHDdo5=hpsF_47DKBpS3tQ@mail.gmail.com>

Hi Rafael,

> Date: 2026-12-18 14:27:10-0300
> From: Rafael Fontenelle <rafaelff@gnome.org>
>
> Hello,
>=20
> I'm working on the Brazilian Portuguese translation of the shadow-man
> domain from the Translation Project
> (https://translationproject.org/domain/shadow-man.html), and a couple
> of questions came up.
>=20
> ## Build translated man pages
>=20
> I see there is a man/pt_BR directory, an awesome job done about 20
> years ago. I'm working on putting the translation (updating,
> obviously) in a PO file to generate the man pages from it. I enabled
> pt_BR in man/po/LINGUAS and created man/po/pt_BR.po, but I failing to
> figure out how to build pt_BR man pages.
>=20
> Can I have some instructions on how to build the translated man pages?

I don't know.  The build system has been consistently a mystery to me.
I hope someone else can help you.  :)

> ## List of man pages in languages' Makefile.am
>=20
> I noticed the man/<LANG>/Makefile.am lists which man pages will be
> built in a specific <LANG>. The list varies between languages and I
> assume this happens because only man pages reaching a certain
> translation completion percentage in that language are included.
>=20
> I noticed that languages that are 100% translated (i.e. 'lv', 'sv' and
> 'uk') don't include some existing man pages in their Makefile.am
> (newuidmap.1, newgidmap.1, getsubids.1, subuid.5 and subgid.5). I
> don't know if this was unintentional, so I would like to understand
> the process of including man pages when the translation threshold is
> reached.
>=20
> How does one check if that list if man page needs to be updated? Is
> that a specific script, or a set of commands that shows the
> translation percentage?

Here's some recent change to one of those makefiles.  That may help
clarify this.

	commit 68bf7189e05b78d2a07fe6d8d9a5216d817cda67
	Author: Serge Hallyn <serge@hallyn.com>
	Date:   2022-08-12 13:11:56 -0500

	    uk has no limits.5 translation
	   =20
	    Signed-off-by: Serge Hallyn <serge@hallyn.com>

	diff --git a/man/uk/Makefile.am b/man/uk/Makefile.am
	index 9c2c17c66a34..30c862720d73 100644
	--- a/man/uk/Makefile.am
	+++ b/man/uk/Makefile.am
	@@ -45,7 +45,6 @@ man_MANS =3D \
		man8/vipw.8
	=20
	 man_nopam =3D \
	-       man5/limits.5 \
		man5/login.access.5 \
		man5/porttime.5

And indeed, uk doesn't seem to have a translation for limits(5).

	$ git ls-files | grep limits.5
	man/ja/man5/limits.5
	man/limits.5.xml

If some page has been translated and is not included in the
corresponding Makefile, I suspect it's a mistake that should be fixed,
and if you find any such cases, a pull request would be welcome.


Have a lovely night!
Alex

> Best regards,
> Rafael
>=20

--=20
<https://www.alejandro-colomar.es>

--mwpiyz6oed3azzqt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmslq1wACgkQ64mZXMKQ
wqkibhAAqxT4KDEUFP7jEYDQhqriPpjwDwPBeP6JGWnD7XG9opGMiawJfOi4LcEu
uYPWr6g3Kt59ZIwdXFSiRygcDQ8gVbtdPh6EynEzWJexJ4kTwnap54F+DlsSXIZj
4MkFHwnsg+Ecw29dyrC2ngUgFlDfCj2eRxWHmSYPbLdeIISRR7LHg0+GQEWCV/MV
a7O3pPt7EQw/B9u2ZlfqfvMeoj7M9Vg/BvG2nsoFLzmIlFf71VtiL1APChQuxZf2
OqzB6lmr77Jy/pcOmwCNHAqASURzCutDKrdoClVeVdBDSxFHF9nvuP+yhBsg4RDC
1jD4JZy6gGWAfwurqVrksKgxCpVt0IOucLP/d4pbZywpcuGsWsOm+Crl4eSuvunk
KFPOLFpLNHI0jCBxS71ppqgaNUHcNm2dVzsjgVbZUCi5RROydSUFzVaEiN+fp3Fb
+7XCfi/mByKR85nKhy0qeSA2sq9H7rH2Oyl+V/Wbx4XsfBXTix+FHbg6jCoLchOg
1OQGUbkGqlI32J5AT5IJhARXIGExyL2ahgcnwP+B/Lx1731xM96oIgOpN563GPIc
1iH5CcLNzyGr/WR6m7vj+ye+MHasrsI/q3l5FstjO0SXGbQqZM84835ZkpTwnWdt
JOuQG7Z+QJUZ3T+iu/u3CVpjAH/nDjwSJjLtvWVDN6wG4nGeq3Y=
=4DVj
-----END PGP SIGNATURE-----

--mwpiyz6oed3azzqt--
