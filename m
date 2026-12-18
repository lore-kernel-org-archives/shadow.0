Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.216.4.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614872;
	b=VU+vlJZVLRq7uY5QkHitSEOFLxUqdFwXMuiifv0h2j2n+NhJlJUWKw9+q+Jlv6N2Utcy
	 HTswmeic3BXr6E5SVtB5voi5mcA1X9ja8JTaaR38xiO1WgDsI9rdhaX56+NY0Mnx8qvwu
	 SVskXeR9/07KmUrQ0/4Zy9+zswMhbltSl/7JycAdOGCH1f0BopkYwMzY02rAy9RPX66W2
	 Rt0euUrwenP9bFG1rnoOvYHq+XwuSQ58tU5h0f4AzxtunbpcaytlfG3unzmsJGpnJ76tf
	 XUtfJ2aaJPrs2XREi5yTWKp1dlyHahOfFFmvbs7jbU1XEOL+GojqGGRMC/9qtJuYWyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614872;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:
	 X-Gm-Message-State:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=Hb2QKAH+1ZmiZ1DMrtW7g5qI/Vw5qyhg23TkfcTc4FA=;
	b=38nGS/tq4eqv0MndTckokdM+IjyrMRJS9IMGWCd/v/vxZLNri2uUnZWq+OkdOVmUELgB
	 GVVSOp5ku6vK0wcfMjXtaZWwKTH2vRBxM5wT5sBEQTRMACW3rJSF5+lgViyKQKWxosNlg
	 oO6MZUzn4aD2ijjvOhZl6gLXXnlGpFdIHIGqeQ/abYcj6gRUjW3AUbZBRQOGvP6su2TMO
	 sP7ycZxQqiPJkHD7eOlHF2uB+LzKQz7X2bI2mdz7xr71GQ/XkZf5nRNKRLAEAhuMJSL9W
	 smeoPqxQXAJ7rnVjQo8Pw1sRoGqG+0QoYBLkg6YHaxQ7yAo+jrEbZoNvIupNKrhYrwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnome.org;
	spf=pass smtp.mailfrom=gnome.org;
	dkim=pass header.d=gnome.org header.i=@gnome.org header.a=rsa-sha256 header.s=202612 header.b=VJu5RDPk;
	arc=none smtp.remote-ip=44.216.4.43
Received: from smtp.gnome.org (smtp.gnome.org [44.216.4.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD03606A32D
	for <shadow@lists.linux.dev>; Fri, 18 Dec 2026 17:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD03606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=gnome.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnome.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnome.org header.i=@gnome.org header.a=rsa-sha256 header.s=202612 header.b=VJu5RDPk
Received: from mail-pl1-f182.google.com (unknown [209.85.214.182])
	by smtp.gnome.org (Postfix) with ESMTPSA id DAE321096803A
	for <shadow@lists.linux.dev>; Fri, 18 Dec 2026 17:27:50 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.gnome.org DAE321096803A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gnome.org; s=202612;
	t=1797614871; bh=Hb2QKAH+1ZmiZ1DMrtW7g5qI/Vw5qyhg23TkfcTc4FA=;
	h=From:Date:Subject:To:From;
	b=VJu5RDPkm2++lwWMouhhtRwcBHcaw7BKrbGFlJgSRAueMVCoZgrE8DjCzRk7ZZSpw
	 ll8BjxsGxSvUdNY0WNdfxtoFida5EgRDIJULtslsIvDXgMgmim8LRO46iMXfngMv6T
	 0vwAdGE41bsOPy8QhobpA0t1Hmz7/j9RXHFXvaj2t0mmdibg0S6iWyKDwugSe9OTuL
	 2IVB/sfFeGYY4H3a0X+hCrYZf0cIqvNBoUZ4bP4lNEW3h9R6lZzz5zWeLPfq99GIwW
	 cjPQynydjAbxm+BfUoj2XQmDAieC+H4/AT7JhMnLA0GV7p7RWZA09s20WfUFlkZ914
	 yUrrpLV8xir9w==
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04e3bf46dso15383755ad.2
        for <shadow@lists.linux.dev>; Fri, 18 Dec 2026 09:27:50 -0800 (PST)
X-Gm-Message-State: AB4q+uFlACOOx5JBddt6x6r0MUylty4iitxvoDZ6KvK05H3d1aoh4Vo7
	Lt9zBs+pPhbqUoyfOvOYZ/AxJnJqlrUC+GHFEGgot0lwXZIVYrl7XvGoBz2b7csQZsibSlHyYo+
	F65tnI9qDrXpGYKr95dOblh4Km96W/Kc=
X-Received: by 2002:a17:903:3245:b0:2ef:cf8a:622f with SMTP id
 d9443c01a7336-2f548b6ea15mr58837865ad.17.1797614869127; Fri, 18 Dec 2026
 09:27:49 -0800 (PST)
X-Mailing-List: shadow@lists.linux.dev
List-Id: <shadow.lists.linux.dev>
List-Post: <mailto:shadow@lists.linux.dev>
List-Help: <mailto:shadow+help@lists.linux.dev>
List-Subscribe: <mailto:shadow+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:shadow+unsubscribe@lists.linux.dev>
List-Owner: <mailto:shadow+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Rafael Fontenelle <rafaelff@gnome.org>
Date: Fri, 18 Dec 2026 14:27:10 -0300
X-Gmail-Original-Message-ID: <CAFPa+S=2qKUgvT07b1UZ=UErjLH_iHDdo5=hpsF_47DKBpS3tQ@mail.gmail.com>
X-Gm-Features: Aa3M54ps3HT1fy58zVUcaRKShthEbjtqC0UxFjlt_9JmTMZm7M7K3nRRjrRUJbg
Message-ID: <CAFPa+S=2qKUgvT07b1UZ=UErjLH_iHDdo5=hpsF_47DKBpS3tQ@mail.gmail.com>
Subject: Question about shadow's man pages translation
To: shadow@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello,

I'm working on the Brazilian Portuguese translation of the shadow-man
domain from the Translation Project
(https://translationproject.org/domain/shadow-man.html), and a couple
of questions came up.

## Build translated man pages

I see there is a man/pt_BR directory, an awesome job done about 20
years ago. I'm working on putting the translation (updating,
obviously) in a PO file to generate the man pages from it. I enabled
pt_BR in man/po/LINGUAS and created man/po/pt_BR.po, but I failing to
figure out how to build pt_BR man pages.

Can I have some instructions on how to build the translated man pages?

## List of man pages in languages' Makefile.am

I noticed the man/<LANG>/Makefile.am lists which man pages will be
built in a specific <LANG>. The list varies between languages and I
assume this happens because only man pages reaching a certain
translation completion percentage in that language are included.

I noticed that languages that are 100% translated (i.e. 'lv', 'sv' and
'uk') don't include some existing man pages in their Makefile.am
(newuidmap.1, newgidmap.1, getsubids.1, subuid.5 and subgid.5). I
don't know if this was unintentional, so I would like to understand
the process of including man pages when the translation threshold is
reached.

How does one check if that list if man page needs to be updated? Is
that a specific script, or a set of commands that shows the
translation percentage?

Best regards,
Rafael
