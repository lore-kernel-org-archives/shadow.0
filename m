Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120126;
	b=cpK1uDk+q0bp9L0TEZPrB/Q8ar5qoKGw5W0lzSMZMltGWCzXVSD8MUpoPl/5M4FaFEBL
	 jeBT/26m/1j79VyvaqpokmsZF8XkOLxLY1KKDJ2xLURXeFt/DK+N4gsCTfGsIuK7N7t6K
	 D68htoxk2ZGQ4j0HIacrvuByLFIobMJ2NAhYONKt5vRvKcNBXd63D84Fy++NmYFI4QKaU
	 bcN5tVPAA8WgG8pxZ/BEYr3rkyko/9VWIcxC9wL9bgF4BbI31VUMDAZdxflHypmIwlVWg
	 EvV45HfgZgvjeCGyOjvV0XenkU6c7HVtvI3vcEU5xkQ5V0m3X/oLgcK6zTP3wKb56GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120126;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=6d/EyVeGhgUYQuY4HZA9/o2GTRPicgsn+DQjCLBecCQ=;
	b=rFA5nhK86bx3GTRyLzHHdbi0Aw02f3fS0bT5lq9XTswT2MB3MModxqzoToO38Bi/JnQc
	 KPNxy0o+5/SvAGUnzENvEE7y0k43IxlYFXeQzvvtZho3w3bEfHwX+I3czc971G5RNGea8
	 AmSBeUBXO2R1eS3ZQ/oawjgtQeNxwd0Ke8RGZqtB5IP4hM+DzXvDgzF+1wIJgTvK0Mc9T
	 tIoO7005B9EVE5TCJNIwaPVFIV2sIGDtOy0AatbryDL2Qn0/qmgGYie2TAfcymt+5ZXCi
	 gHB1r2eNd+qPmlxsXSW6gPwdKL9jQjp49CiT8TRoMERnc4O3++mlBRRgm7SnSmItScg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=pass smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=urO2Gqvo;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED316606A322
	for <shadow@lists.linux.dev>; Thu, 24 Dec 2026 13:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED316606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=urO2Gqvo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798120122; bh=LM+857/jwgrVRecoc1ndtNNS76K8gpGHD1115U3/YyU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=urO2Gqvo+vOa3HRtgwO2+CYYQ6ndCZdsDAHkd4vf6ucWcpOBbCT7htfCTY9FotVvE
	 p5Emuy7cZh7qEEejq2RMpvXMm5Jjnhkw7jXe2jEW9ca6VNm9nFcgXcNBobWSUfHwrW
	 FsrDCWEEsId4NnN2vAt3dWoQ0EdQ+4vO8C/ppScBWoqp9dEzhFPYYe0MSeem7EQ6RR
	 OCJ6eQUVu22sK4yKEImEx+kzvaXRivG4fFbx6zVSrGuxcnn2xoeYNHBaWnEPcmBYro
	 0tHknVXow8kiCx399kuZp7IJK93P2v+rQwbx1Lp79sVbTqtQm2aQPAbtmZX39BoPIi
	 eS7Kiw74vlj6g==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 914D33FE; Thu, 24 Dec 2026 07:48:42 -0600 (CST)
Date: Thu, 24 Dec 2026 07:48:42 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Alejandro Colomar <alx+shadow@kernel.org>
Cc: shadow@lists.linux.dev, Iker Pedrosa <ipedrosa@redhat.com>, lwn@lwn.net
Subject: Re: shadow-4.21.0 (Jumping Jack) released
Message-ID: <ay0iuovNUoTLcEwr@hallyn.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ay0eEVbskIcYMOCz@devuan>

On Thu, Dec 24, 2026 at 02:38:37PM +0100, Alejandro Colomar wrote:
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

Awesome.  Thanks, Alex.

-serge
