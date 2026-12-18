Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797576528;
	b=u+8dMgQ953fdNDEkWZD4oB5qQMCYTAgjq15jPzoOKulNm0JiJoIaOpFU+O8xJK9eqy2C
	 cP1d7mPkNV08rwa4cdAEJZJQnXPyb35VuDcarX3wxTKTCK1YcoiBejft8gim3fd6EvJK4
	 MqR+PtdJBuBHT8ka5RkiC8yJ2GxWeh3TazZE4nUmYPISr834vi5h6JXqBz+t8Axl224sG
	 WciC2qyO6MMva7EhElmAsYp3TZIFvLh/KM5uavNZ8BHNEgZyRCdbV3sSXF1gkcopMHuiQ
	 PS+9g2vZqp0FdeTSqjLGZO7x6IjwUtzJzWJzzCK1NrVSbskAGm14s4m6mDnNI47uW6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=6O6/9QwZzu8ldTaAViaJbSiWDuD3xPt8/XqYdQdcePc=;
	b=SuhUN1sLCiBZSx4NPg/LUUeD857JxPgBniEfV9xhibYF8bgPE8xLR2bxlMAUR9Nvq2Ao
	 5vfWDYrfU4FcEcwi2CXbadZaK68pkBGL/Odekisu85W0wbx/tl5Doyty6ApHw7Z8eAmNt
	 +KyXsRKlZENn2QgU2HKbgpHCsv5sg9OQzPcWyNX1tv9oT9EKFQeXlu89DJ18hEnWTGUs6
	 G80O2qnYaey+fEUGfIMi3mlchzhOSeLku7IwOhBEXVQuJaIiXANWAVfYWWHjJHoZg7Uzm
	 km/hUZvwiUhCIGPPF4abDicSibZ6rXfV2zhmw3wT32Xvml4AP82+h+IlxscdYg6/YOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=hoTFiGN6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD1E606A32D
	for <shadow@lists.linux.dev>; Fri, 18 Dec 2026 06:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD1E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=hoTFiGN6
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-48ed188ee81so937622fac.1
        for <shadow@lists.linux.dev>; Thu, 17 Dec 2026 22:48:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797576526; cv=none;
        d=google.com; s=arc-20260327;
        b=sdUgrpBlTWtK0BLjBglQwxoR1Qa9QEca+QJg68Y3zYjIYmlq+AWdFokIYQRJW8QN6y
         lepOp6LDgH+kxHkfz9gcY3CQou+wt7jf1rSf/QcEs2Fcb5j+66PYrA/WLIzl7kILeOGL
         qD1HVTt+/sb7Ls9lTU9p0O7YQCh5LauOCbEWArXjEW+3F3/PF+QXu1NdGb/DB1i7mhXE
         1qq1obqYsa1FLLQozzjfvp117o4xjxmow3y6lXXveKwnkALUvFvbjFnxs5GKVXfTyo5N
         aVy90q7dKjSXTtI5o0RdLSVAs3/+xFdoeimZbwLrK66jNTq5M344oqHh/hsjAYj80hQs
         /STg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6O6/9QwZzu8ldTaAViaJbSiWDuD3xPt8/XqYdQdcePc=;
        fh=oPWNDKqNJzPyR3zXcUVxApARuEEyIrYnIoc94nL3cxU=;
        b=ZuAoUj1cARlqQvkHdaYLVuVDFwIISIeYh88PEY7ldanMwqEk9qEQ7+fMvdtn4SWu3I
         5evUIC0GUjZQeig47dA93Vn+8Ty7KAaRBy20wpQEBW3Rf1bqZGhZ1EKu6NLAAJ4i20Yf
         Gr4TxOQBfkEBy9hMOLxC22LGJ7Fyad6+GjrdSIbiZO7MRejHaz2grzv+AFdvVcijab8p
         iQ5eAKhjyGodZVUNgCRudiNzA4HOUNTDzjXnXl42ijNGWupYDQzIYH0Kyq8Uss2xXp1E
         eDK3K2M+AYLWECA+K5aGNnQGubUoVTkr2bGccKr9E/G1rk8kMhTPMaTtg0m7CGCKPuW2
         IaXA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797576526; x=1798181326; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6O6/9QwZzu8ldTaAViaJbSiWDuD3xPt8/XqYdQdcePc=;
        b=hoTFiGN6Lc+lEiHREC+vQp8lb4CfBFxumT8reyYyBc2aFUDF33mDfbPBp8oQlYpewd
         +APKrReh+aD1He4OfjPHKuQgz0jMFr+9cA9lz4L7OcQJ7kMiPPO29sG4sUb8BP/myDjq
         cgaqFPmbBe1KPYWcfxRsVBN0TNTNYxkyfoJiw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576526; x=1798181326;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6O6/9QwZzu8ldTaAViaJbSiWDuD3xPt8/XqYdQdcePc=;
        b=vfYI6ic9l0BebKQNh8BjphU50jxqFHkkEoLGOa09wNeBFe5jKoV6DbDy+mVUTEYTY9
         7A1pOvHEMHd3ID6f5yKV/sz6xrB5PONBlxu/JKLMSL3vEvsQpx0dbYUoiARzzjaKtCBw
         JYhDtsPFeR3oES94xu24VwPrYCkdY2C9gqocCcCEsPz9+vz7oCauFNr5vZfGVZgolSZt
         +Hxq/jBRZ2rhT3jNkuRoogs9bUqDTWMYeDa3D45uQaNafbPH+ry/q3QjRibvzfxyzrKV
         nuShVT/ufrHQ/rYWNaG5qjbY8nj0HYxycP2Ex1vZvo/y+Q9GhCV+5om0yNQ2fMYxCA85
         Oqvw==
X-Gm-Message-State: AB4q+uHWc0pMMP0AgNkhxcGqOhwYAzhgcHG7bOTlhr5XYowgz8QdCYRh
	za0pfD0NLMPYRqgBAC+BLxmiXVSqVUPwmQrNnSjOPXSMqijQwW+UYiNGSVUdjxmCDtT6bquLX5x
	MW6NNVHeyUUUIyp/eTrNZ4KXqCISfsY0j0egCikjMWQTrnu2xpUKDAcBPYYti
X-Gm-Gg: AZFdTZdrIozUwmPnZse4B4v9v48qszv1K8Yp5fWhvcNwDQQTuptm64NLlGa8ihHg2+1
	RgxoaqTpyDaiBI0eYm5t+O6zy3URM+eOwp9R2by+0vD0CoZ3M8wkGIMw3RqwdnCpp6dflRBFQhp
	gj6jrcvJkROiz8eeABFfNf0zyOh071TzsrVe6OtXf47MI950TfcDJEw0n8An8u+Z3Sw8c7iSkHa
	GsiCOGD5dfZY8dyUa7oW1+zogcaa07qOT69xLE7oDmEN8YR55srpzn9h3UQCG29PdyWsUUCYTAL
	ShkszwzA0H9czeDlvCB8xH9a2btBx/pC3TVoOXQgXDrr5KqllCFjhoXofvScWFZYq11ZXGXnljJ
	zIUKQwm9t1d2VqLyAViHKgZCmPTf9D0LjyGYljVYtSdYHeWXsPM4mi985RqyqHogIzeFFaJKNoM
	yTimMqI1hesxU=
X-Received: by 2002:a05:6808:4fdf:b0:581:b833:6c82 with SMTP id
 5614622812f47-58272670cbemr3182483b6e.67.1797576526305; Thu, 17 Dec 2026
 22:48:46 -0800 (PST)
X-Mailing-List: shadow@lists.linux.dev
List-Id: <shadow.lists.linux.dev>
List-Post: <mailto:shadow@lists.linux.dev>
List-Help: <mailto:shadow+help@lists.linux.dev>
List-Subscribe: <mailto:shadow+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:shadow+unsubscribe@lists.linux.dev>
List-Owner: <mailto:shadow+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Chris Hoy Poy <choypoy@linuxfoundation.org>
Date: Fri, 18 Dec 2026 14:48:34 +0800
X-Gm-Features: Aa3M54obtGSRHmnQQws1v2_N8wQ_RzIT4sAgyBYqhj0ew04ePQbzYGq-QAAoLR8
Message-ID: <CAKkv+gwxvF1aVEKh1oj6qxtLBgWzepFBTDcCmupvGZcBqvheVg@mail.gmail.com>
Subject: Initial post, please ignore
To: shadow@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

This is a test message to check delivery and start the archive for
the list. Please ignore

Chris Hoy Poy
Senior Systems Engineer
Core Projects
The Linux Foundation
Perth, Western Australia (GMT:+8)
