Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124578;
	b=fyK7xY7JYxd61VpO2Vq2Avgz5d8nQxZKrboMpm5H1LMGWNK0P2lccWeNdomEfW2Ih8cO
	 rdz+EFUfgDviayr4rZnSSylMJxSfeLUz2CRf4WvV4wdkfixD2Tf1AMORAuoLFgIyJNHd0
	 kw13GuGH5U+Yl3bGRl/JR5z2dlv1muPT0q/fYumLRGaH+rPpU8O65shl3JPfQUxcJrjYm
	 LaZAGGnAb371ikWiCH+aompyPfeMTDFlT+Ks1JH2QXPPEkI/tEE2pey5J2BzJ8PSUxovd
	 2gZTRWVZgrBOfgpnihiayV/SmlcAcZTyrgsFMuqwMkN4qC/rwKD+xzmw11EXPUEb5tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124578;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=Y7TAAmEza4jA+wUtWMfN+kKj1o+7gO5qng0tbuX+7bw=;
	b=DmZuyb4ik47xVMRyiHPQ/utwL6YlRqwub+ewMYCObVAHGhjUF/Qk+vOvMC8trf6jTkei
	 mbeW8Y9NGbimNpG5HPkW+QQkgnb08+3vdSQKRrflbPypM1hxTod5vJpq+fjYq/ifEhLYt
	 MNic4xsfGn6/EQtTEo2hdu72kYKbkpN7R7faKFYtkDbeOPG5rqVyABLhPSPNfCf4As1jb
	 y0xpvxOIjvRcZ5eiEcaAJOiZmyL+8aRt8S8GaXrmgIlbDyfVH1YvnHz55dqF6IYn9nRjY
	 UmtMrGPq+iavsduRPtrl6Fws27umUkGPn6hOnu0y64VrJkLGBT7ZW1OXzEXFkit5+qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MUfgaR4O;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B839C606A31A
	for <shadow@lists.linux.dev>; Thu, 24 Dec 2026 15:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B839C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MUfgaR4O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798124576;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y7TAAmEza4jA+wUtWMfN+kKj1o+7gO5qng0tbuX+7bw=;
	b=MUfgaR4Okv6LcdpfAKkdz0aFkRKRRd/QWewWSlIFWTyDNk9WUtwDRkl9+MMOA/6ljOPIGY
	8P5i0bWhXr8o1aZO3KOfoSnzw2ZxuP91naxxjF/xYXgN2oePX8sSqQhzu6SxR7U9uZMidt
	F4vD8JAhMKasAOKHEw/bpyLxEX5ThIg=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-638-yM2Bl_QQMOqQQwGyhpWwKQ-1; Thu, 24 Dec 2026 15:02:54 +0000
X-MC-Unique: yM2Bl_QQMOqQQwGyhpWwKQ-1
X-Mimecast-MFC-AGG-ID: yM2Bl_QQMOqQQwGyhpWwKQ_1798124573
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a17741243eso17238195e9.0
        for <shadow@lists.linux.dev>; Thu, 24 Dec 2026 07:02:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124573; x=1798729373;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y7TAAmEza4jA+wUtWMfN+kKj1o+7gO5qng0tbuX+7bw=;
        b=azdOdfupj0wEL3LDqITOC4rKHz74AF4jPH6zKdxjDzs7eLjny3ZUoYuOCXaAlKpnkE
         mOYMnCECR2tc26jZibGSLRZ7bZ8ymOlTKRN81uaww6/Cm7EXVgUziARxJq4pO1Rciznb
         fm2sxWlYSzv/kyMEjp+htzH1nv9NejTJI3UZSeOEjVypZT7C90BXGfqlScBRfGifw5me
         WLpWZAEqiU3xIbddGIbVSTg3BTaXuJXx+xLY9otPJijdzS9YUay9jf5RxjDqrXgHn/bs
         k/dO6Ahk28UcSusQS78G6sEl8mqkNQbjbD4+SoazKb+uitXLErUhljVJNxiQWGd5ON83
         rtzA==
X-Forwarded-Encrypted: i=1; AL+hErGEO81RLLtx+4voGLpRzWDifLslzxV5NSG5Q8OE5SUIEd5YA5bZ+xrXhGkD+niaMwYhKoLO3bQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uFWHzy7G28SZFWvJhzADtzXolv9UGUOWU/Zfffmph3ZeftRVhUC
	sp/cyQhpVIrTgw7uulkioNcQY2oka3A43XJJw/YOZwCbMMimGfKrTp4lbxPQPsFYKpUyTaa1FcG
	8RaTqdeu4eHN14Q0GL3s2PCIEbw8jr3YNgPSQ6GdpSOvi4Dy5jdRD9m70rQ==
X-Gm-Gg: AZFdTZcEy+v1usNU3WSxOBvFV//G4TVgwNpLg8aRiYu2t9qk/yeq9rP0kM02dxcZl63
	HVOpbYkTtahcNOIP5gp0Y/+GBYReVFA3fH8Rl0k0tZgZIfvTT8fEEX+GZdjEQv33ywOgYgqVWl6
	q93m9K1vE7bnvTum0TQJTJGLJ93nlCIN4aX0r4bp8K7OhGwGwt6Uf3zUVZWxZLiZJPuoUrp+vS8
	rt1lkUIm8IW4wgmfZUSrKPoxY2e/T2UQXK6Bi6tRVJxMFLXcoPAQdCz8fN5oXht5tL/OzO7gLSm
	o12pzFWiQIxK6CiVBRY4q+h3zNBJ1Ny29VKIKgdCz90AZ8NVVr960I3GnA0bZjyy0QxyAAi4DvD
	Tk8ujDa8TIcdodJvqJteeOzDsSl+Z/mcTQGFLcNFD4vd3lk/NEfEGczvRoWntuT8Tlxtl8nEX1C
	/QCeZ7z2VfZLle4oliMMI/Flq1LO+ZnjODvspG3x21knP8bL/j8HQSTv5SPl8ghyulx7CkRCRzG
	02utbKydXn28aLUq3kp0n0q60P38UtzG8MgmtRl5qY+FlbAbBGPgL3a2eKwaRqR
X-Received: by 2002:a05:600c:6287:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bdcf80a2f5mr163699085e9.0.1798124572885;
        Thu, 24 Dec 2026 07:02:52 -0800 (PST)
X-Received: by 2002:a05:600c:6287:b0:4bb:e7b4:31e8 with SMTP id 5b1f17b1804b1-4bdcf80a2f5mr163698565e9.0.1798124572489;
        Thu, 24 Dec 2026 07:02:52 -0800 (PST)
Received: from [192.168.1.99] ([67.218.239.69])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm563823795e9.8.2026.12.24.07.02.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 07:02:52 -0800 (PST)
Message-ID: <cdbf2fa1-29ac-478a-b3a2-92c8fbb27722@redhat.com>
Date: Thu, 24 Dec 2026 16:02:51 +0100
X-Mailing-List: shadow@lists.linux.dev
List-Id: <shadow.lists.linux.dev>
List-Post: <mailto:shadow@lists.linux.dev>
List-Help: <mailto:shadow+help@lists.linux.dev>
List-Subscribe: <mailto:shadow+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:shadow+unsubscribe@lists.linux.dev>
List-Owner: <mailto:shadow+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: shadow-4.21.0 (Jumping Jack) released
To: Alejandro Colomar <alx+shadow@kernel.org>, shadow@lists.linux.dev
Cc: Serge Hallyn <serge@hallyn.com>, lwn@lwn.net
References: <ay0eEVbskIcYMOCz@devuan>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <ay0eEVbskIcYMOCz@devuan>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tuHokIjBbE16R9djVktgpjvL9qv3e1uk5GEF_NZsTHs_1798124573
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 24/12/26 14:38, Alejandro Colomar wrote:
> Gidday!
> 
> We're proud to announce:
> 
> 	shadow-4.21.0 (Jumping Jack) - shadow utils
> 
> 
> Tarball download:
> <https://github.com/shadow-maint/shadow/releases/tag/4.21.0>
> Git repository:
> <https://github.com/shadow-maint/shadow>
> 
> Thanks to all the contributors to this release (in BCC)!
> 
> The release was planned for tomorrow, but we've advanced it one day, as
> the RCs had been very quiet.
> 
> 
> Have a lovely day!
> Alex

Hi Alex,

Congrats on the release! Great work from all the team.

Have a lovely Christmas!

-- 
Best regards,
Iker Pedrosa
