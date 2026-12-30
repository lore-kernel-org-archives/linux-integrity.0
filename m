Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657285;
	b=kcpK5Z9zhKazCgMwUxFT28S/MenkSpIvwE1L6kCFlkJ806bzv4STS7Wspqby1HT+yg1z
	 2z0L9SWIr/F+WKMDm9EyAySfeW9AFdnG0yXNnDKCjR1V1PzacL2lJyA/pZSq6Ur+QgVle
	 kZVvONskJbUW1JS8fQh2MHFubqujE4GAFpriDW5rdzgeOmKqzFYz4ReJbUQpco4cEljuI
	 nbnFrYG8m/8yXVxbgnFEGM/ynYQHYMUTd4yPAdj/deWQpIlOOrlw9rcMWmvkDx3Or2J34
	 C7UHLe3abRFhf4iCrtDwnlUqTnPGMS56O8tX7u1lIE3b1cFOq973Cv27k4dxDThMyWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gMzY97cr6DAzB1bRqjp2698Ud0dbzjqRAVIis7HE6P8=;
	b=xN0sFc0cpu7h5EXHFUS1WdUkYt8/9pCZJl/aZMjuPHJorzYhMy+/2AaRRB2Vt6QG0Gg0
	 gsSihTDqgpYw1uh+F0j1EdAQ/xDNYPLdY1ve9Z4O2l3pzD1/8jWkBQ+hWR3wweU63dWW9
	 L8sUlB5zeKFpRXEYIbho/3voV7Yt5hA9hRi5SzwaVLEoEg9eT8RVQ+UVYYbwkVkyiT3XD
	 kN8oqlX6VU8N+jHKBENaWVsPhn5f61iDtgtI6+y7plMjB3xWjCJOUWOsxFQpExqN3I+3Q
	 XUGjSj1hNR2x/+sDor0ueUa93ItT+6m+EhvXxXDLbQS9vwgamrbmw11iIX4j34HJONA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=HwpGv6c6;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11782606A31F
	for <linux-integrity@vger.kernel.org>; Wed, 30 Dec 2026 19:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11782606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=HwpGv6c6
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-560a9616537so56739381cf.3
        for <linux-integrity@vger.kernel.org>; Wed, 30 Dec 2026 11:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1798657284; x=1799262084; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gMzY97cr6DAzB1bRqjp2698Ud0dbzjqRAVIis7HE6P8=;
        b=HwpGv6c6jnOnYpGzdnexX/+BkbQ7bZbJ3wR2byz5tKsPqxxQzc+acH1I5ULK8vQoh9
         EZ3oQuVRfW3Z0Omm2+ItHHjw9/bxwei8P8rcP/4ykrx38TTmsDZghc9Lur5H0jWy/8A3
         3wHT6AXz99J7uCC6uC6jpZutR6WcR7ebLTqP4lWN1GZkKRPKhAGL63pHHn1h97tLPWS9
         5sl4LrfSnRXzNyxHZ62opQ+oR+s8AuvQtOshC7bbGpf7wO6u8rUufZ047NrFi9S5+5Co
         FSIyQpJqvRIRytgqneFDRIL+l7ha3vEe9lrcyb/3zf0Sn1hEgeZqnIwWcxRlRCBOCtY+
         uaiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657284; x=1799262084;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gMzY97cr6DAzB1bRqjp2698Ud0dbzjqRAVIis7HE6P8=;
        b=i2xs+YZ5kX6KPY1zf51S8dw0tP0QGEiCuprQAYkozIZFyFFx2BwDHH2tkU7Z9KEJNj
         6VlNmkNk2XnDGw/YZ11NDEm1ge7qVSJMn4X4hAQY8kOAJ8xxjHr1baYCYnulx9AXnFqk
         6g0DTaj4vVihGQmZuqu+h3lyPvzhLxZfbQYSdMMOLSk5lOnPit9OPNWxR4s5nshlyG9G
         QpJNAmSymhO5xkS0UZZ73ssGe1ot5aXV48lKLEInQVRTBTdjiKsn2P7BG7RFBwmKJwgZ
         c58IfF1SUs6e+6XidKXtPw+gEqeJf3as+um0Ou3s8fMM7xsfptPMiiN/B3hjOz8oif0f
         tnUA==
X-Forwarded-Encrypted: i=1; AL+hErEU8HtKCD+l0IAlmTyRCQ/seVKETure90q2h18lnBIWOWwZFI8Y8lJ9QavQAtSMms2IrSwr3V/GsqyXUesYfoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNJoYS64gIFB6VZL4FE4h2t1zXg6/N2SESpDl0P6/S64QDLUMY
	frvJcXAHn/bDGSGf+AB8Uq5YQg8YfrGdJShCqwM+BTTs5RDxkl3ET33XfYcCr+zn+O4=
X-Gm-Gg: AZFdTZcTFvvFG7kmV1lZvzJL8xXNXS80kenfanOkWAfajaSZZlNHW41WUNvAin3Hg72
	aZPLmqTMfKhbZMMJaLGjmpzsZ3dctVQAoGgi1+FyQk3VuhGFnu5Cz8olB54KXLf9eftIJ5a5lj7
	oO/wj98MShLP01kPhtX4u01/u77Qg/XegzrzAGcOnVediUAgmFb6psY864MZTIVFV+8afyqNDRS
	Uq8p8juyoVdqXEdv2FkuQZzSCZJvfZzO9KZGYLSQkn36fCHk95P9g4pApMCio5g4p0RZiy7y7C5
	R++rnR+jKoRkpZXp2kiV10MJnmqFw2UrbmAZqbeQPPKCx1Fs5XvBRULaE1XidRkrEADHoMuV/Ib
	RceLvIJeY+em6a6BhSTsvowncTVTZi3+AV2Hqpl9z6ftuJ5tj1mt02Y7s9WwMBmecHNzoswCLAI
	XecCUp9aCtWF6EVrych/fFGxyVZu/svg3WxpCkVhzkLjLVRoHbC762pZBfqTN0ZWPsvQIzHZbd4
	Lq95CsMeFHOEiTbHR8kRrQYTvcpZJ14FwzhpYSLFskcUWrrQSifzC1pwAhsqYcGwsHSXcpJyClZ
	EXBqIBykdFV4+pCu2PyIxRInZ25R0ufl8Ns0hxtq1EhPVaBOYST479vOO65TsWzuqmUkzCgd1Sp
	gAssGZF0eWAJYyy0gXWaP/OBeKr/LomAa
X-Received: by 2002:a05:6214:850c:10b0:926:87e3:d7a5 with SMTP id 6a1803df08f44-92687e3dd87mr122184576d6.1.1798657283850;
        Wed, 30 Dec 2026 11:01:23 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f56sm291699986d6.10.2026.12.30.11.01.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:01:23 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xiyvK-00000009xzY-1wYF;
	Wed, 30 Dec 2026 15:01:22 -0400
Date: Wed, 30 Dec 2026 15:01:22 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Nandan Desai <nandan.recruit@gmail.com>
Cc: peterhuewe@gmx.de, jarkko@kernel.org, linux-integrity@vger.kernel.org
Subject: Re: [PATCH] tpm: Fix use-after-free by delaying character device
 removal
Message-ID: <20261230190122.GK134039@ziepe.ca>
References: <20261229044130.2930603-1-nandan.recruit@gmail.com>
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229044130.2930603-1-nandan.recruit@gmail.com>

On Mon, Dec 28, 2026 at 08:41:30PM -0800, Nandan Desai wrote:
> tpm_del_char_device() calls cdev_device_del() before removing the chip
> from the idr and draining operations under ops_sem. device_del() then
> releases devres attached to chip->dev, including the TPM 2.0 command
> attribute table allocated by tpm2_get_cc_attrs_tbl() with devm_kcalloc().
> 
> An operation admitted earlier by tpm_try_get_ops() holds a chip->dev
> reference and ops_sem for reading. Neither prevents devres release. If
> the operation is waiting for tpm_mutex while the chip is unbound, it can
> later read the freed table. An asynchronous /dev/tpmrm0 command queued
> behind a long-running /dev/tpm0 command reproduces:
> 
>   BUG: KASAN: slab-use-after-free in tpm2_find_cc+0x10b/0x130
>   Workqueue: tpm_dev_wq tpm_dev_async_work
>   Call Trace:
>    tpm2_find_cc+0x10b/0x130
>    tpm2_prepare_space+0x142/0x8a0
>    tpm_dev_transmit.constprop.0+0x7b/0x260
>    tpm_dev_async_work+0x11c/0x230
>   Allocated by task 1:
>    devm_kmalloc+0x73/0x230
>    tpm2_get_cc_attrs_tbl+0xb7/0x610
>   Freed by task 85:
>    devres_release_all+0x10d/0x190
>    device_del+0x5dc/0xd50
>    cdev_device_del+0x1d/0x100
>    tpm_chip_unregister+0xa1/0x290

This patch is wrong, the cdev has to be blocked early, like it is.

The bug here is that something has put devm on the cdev. devm should
only be used on devices that are part of a probed driver. That used to
be the only thing that worked...

Looks like it is this:

 chip->cc_attrs_tbl = devm_kcalloc(&chip->dev, 4, nr_commands,
 				  GFP_KERNEL);

Just get rid of the devm here like James said, the core code can't use
devm since there are virtual device cases where we don't have a parent
driver to hang the devm's off. Manually free cc_attrs_tbl in the
remove function.

An explain it this way in a future commit message, not the AI slop
about ops_sem.

Jason
