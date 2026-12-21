Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822360;
	b=OfRvqJ2L0NrOS2UfcMy9cD2ih6dd20C32jIdNT/eLso+UoI/VmNUISVF8G2CfOXnhDiY
	 Nxl9lD32WjTQs1nAISIJ9m0AdTS62iFT+l51auze/ze34nOnX7mvYm97vv7689tSB+1mn
	 FMGfBEVJ2BeFxarid2kZEG13QKad8mZVHC8ArbZTNTRJuGO8ft9IeDaO5B6DvmtfdB+GQ
	 k2p0oEs5UxmfqTswgaB1deGEa7Unri2ml7bLkroiaoi4JU6ElmZcV+imF0BHzbjNigfT/
	 yoHNQOrjbTuNARgG0ZfwbzVRsZvGoxPEMz/hdAM1hD0JTzMlrmeNwv/FUHsOcH7rZcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822360;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=gGVATaaeW4hM8R1qjd+4fktVZx90dcwTOXVdTJy56TQ=;
	b=KafzH43xcu6u0/wX/+waQivPEM7ygDVOod/lNHvW4epzl6vtgvx932V9Mxfz6p7/cASM
	 MCGYyaVCKIsYNtsRSsTCyKaDLx0A5cnKNFMYxIJj9dBi9NoSjAwvJvGJdraoDgAaQx/vv
	 HwX8kn/QapZV6ggV+5rSPEFrflHN8rk8QckndlN64fuTLA7S/IuUf0g6SHv/CWaDO1tU2
	 Hxl8uhoUZdJDHyQE/oaxibeUN2oy8bhqSjGEF13VTr83/AI1tv72FusKLkG1Xn0TuIpXD
	 b8opQbxT6tefvZCry6TGFugUECQGmwAD1gUae7tbsuHTcbAfE9VCkqahYNvi1TReiYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=pass smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=r81ok6JF;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FCE606A31A
	for <shadow@lists.linux.dev>; Mon, 21 Dec 2026 03:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=r81ok6JF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1797822357; bh=RHX/g8Sdn2j5ydKZjv2SLjhrl9upiXTR6BlS1xzUTPY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=r81ok6JFP1sX9nCDPOQM9wRf5Z20yBBHtvXNuqnQiBGpHiSfmi7jh+suIe0bcr1a2
	 W5ao+Evr7tt4XkWlHNF4PKMPgUgv01En40aMT39lY3SdXjw7CdxSrqZnqolfCzjvdz
	 NKq7/TI5ja5wd9ATrD+bqBYbM8anmekKFHbQb1VH2bBzZ4mmmJP6pq+i92APiY/yn7
	 OzXeMMGA9Wai9BS7zg5BRAE7HFpw55BZ4upooh1J2dI4+Xf+IbWsomZ4OF1E0LdP0r
	 PzPxLVPEH1zbA+G2/OOAKo8SqL1zwroD6AxXXyB0bQxm8wUHnd50TbjcMGuXGRybrw
	 xFxWM85VIx2ig==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 76E089C4; Sun, 20 Dec 2026 21:05:57 -0600 (CST)
Date: Sun, 20 Dec 2026 21:05:57 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Alejandro Colomar <alx+shadow@kernel.org>
Cc: Rafael Fontenelle <rafaelff@gnome.org>, shadow@lists.linux.dev
Subject: Re: Question about shadow's man pages translation
Message-ID: <ayiXlexfg7D4fWRX@hallyn.com>
References: <CAFPa+S=2qKUgvT07b1UZ=UErjLH_iHDdo5=hpsF_47DKBpS3tQ@mail.gmail.com>
 <ayWo9_BFOz-5Eyya@devuan>
X-Mailing-List: shadow@lists.linux.dev
List-Id: <shadow.lists.linux.dev>
List-Post: <mailto:shadow@lists.linux.dev>
List-Help: <mailto:shadow+help@lists.linux.dev>
List-Subscribe: <mailto:shadow+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:shadow+unsubscribe@lists.linux.dev>
List-Owner: <mailto:shadow+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayWo9_BFOz-5Eyya@devuan>

On Fri, Dec 18, 2026 at 10:53:38PM +0100, Alejandro Colomar wrote:
> Hi Rafael,
> 
> > Date: 2026-12-18 14:27:10-0300
> > From: Rafael Fontenelle <rafaelff@gnome.org>
> >
> > Hello,
> > 
> > I'm working on the Brazilian Portuguese translation of the shadow-man
> > domain from the Translation Project
> > (https://translationproject.org/domain/shadow-man.html), and a couple
> > of questions came up.
> > 
> > ## Build translated man pages
> > 
> > I see there is a man/pt_BR directory, an awesome job done about 20
> > years ago. I'm working on putting the translation (updating,
> > obviously) in a PO file to generate the man pages from it. I enabled
> > pt_BR in man/po/LINGUAS and created man/po/pt_BR.po, but I failing to
> > figure out how to build pt_BR man pages.
> > 
> > Can I have some instructions on how to build the translated man pages?
> 
> I don't know.  The build system has been consistently a mystery to me.
> I hope someone else can help you.  :)

The following should suffice:

./autogen.sh
make -C po update-po
make -C man/po update-po
