Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595261;
	b=Ej65+7mdrW8iXmPtFjkXNCFvBuoMHEWkDNrqh854GHbCZkBX8/ztSPuxhJJkr60E4fqd
	 B0IgOAySTiUSkhSwoJpL6NGn79O7JOnBaP9fqCKVVOmwOOGbjICd1IcTZ4AKxH+YUGWwU
	 maAKV4JfrsOONFsQPdKN0WgIIHMYC7tsNpL6Umkl2Ak47I5Tz7Og6XII20UFWZVxPGfjc
	 dV1az8inA/Bzqdw3dcRLVS+PAKwDqpi/rAeLr+CYrOQy7RGqatNr02yLsDfF6XXjGKTac
	 1yzVejUy24KaJToZO2hmUKVL/IX+h+i+eZ2KGA5iqkPW4cyuvpUa/HiVfXni6HHgZDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595261;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9t2ptSnzlSySt8qUuC14dnYFH/V+Ttf8IWDL65bG7tU=;
	b=Gr5d8ZS62l+rWmp8VeIbD/6lBGfLz9BojfuFrg8ctET1gVYY6XObEzzbub7U9ZLnM6NF
	 mZTitU9NHTgqNsV6Pt2PlysVzG1E/OBvUBHXFe/IrsNOSMF1oADQn4KSjhIj+AEtq7NKQ
	 bRnH5u0AYSKiNb1q2nnrkjVvHuWk2QBhAbVB3c5sRo23ScZJTqWGx0J3b2Vd+JO/uK/w0
	 BLO0uq2PFLoWVXyndIBudikcV0Qxd42KfsAEUXBqUcxnc2+d/T/DaQQPtSsI/HAaiOjhD
	 Nq2EaSoBFbMfzKsLpd9JrzSwdWUqB4c4WnNjs8CItxiNeM9pFLjaRgwdxrIrHWMUsqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1xLKQLb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C02BE606A684;
	Wed, 30 Dec 2026 01:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1xLKQLb
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 116391F000DA;
	Wed, 30 Dec 2026 01:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595261;
	bh=9t2ptSnzlSySt8qUuC14dnYFH/V+Ttf8IWDL65bG7tU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=H1xLKQLbBx47GZWWng75+m+31KW+ahe+J2azAz5FCHk9uS0hhsw2uaY1K1cEnudLw
	 MKdc9mctm6b4Q7lfz83Lesn3gFIltpz4AEL5ynr7L3nfppRPZPdscmGzmJ6tDwayBp
	 gJh3pGFunky3iFfOXzSE4ilcqC5LyHMst4ea6+OayH4CUcyzADg+Q5f35rZWe5NFDs
	 HnfuZP0FY1OJo652wYldCd7R82NZWfFHyCTdgcQg59hlFWGTGcG9iTr9go/BhBbiWV
	 QzvVIDnQItaA5I1gd5K/pXv6kYWL8WZlINUkHMn2VZXLikVM93gtMqkkfc6TzUoVz0
	 U4x12GZNuAnfQ==
Date: Wed, 30 Dec 2026 03:47:37 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Ma Ke <make_ruc2021@163.com>
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
	peterhuewe@gmx.de, jgg@ziepe.ca, stefanb@linux.vnet.ibm.com,
	jason.gunthorpe@obsidianresearch.com, linuxppc-dev@lists.ozlabs.org,
	linux-integrity@vger.kernel.org, akpm@linux-foundation.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] tpm: ibmvtpm: Fix IRQ and resource leaks on probe failure
Message-ID: <azRiuVB0X6FQUtnr@kernel.org>
References: <20261224043843.2826441-1-make_ruc2021@163.com>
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
In-Reply-To: <20261224043843.2826441-1-make_ruc2021@163.com>

On Thu, Dec 24, 2026 at 12:38:42PM +0800, Ma Ke wrote:
> tpm_ibmvtpm_probe() requests the VIO IRQ and stores ibmvtpm as the
> handler cookie. If probe fails after request_irq(), the error path
> jumps to init_irq_cleanup. This happens in vio_enable_interrupts(),
> the CRQ init/version/RTCE-size commands, or the CRQ response timeout.
> The cleanup frees CRQ memory and kfree()s ibmvtpm. It does not call
> free_irq(). The IRQ handler can then run with a dangling pointer.
> This causes a use-after-free. A failed tpm_chip_register() also
> returns without running any cleanup.
> 
> Route all post-request_irq failures through a new label. This includes
> tpm_chip_register() failure. The new label calls free_irq() before
> releasing the CRQ, DMA mapping, RTCE buffer and ibmvtpm. Keep the
> request_irq() failure path free of free_irq().
> 
> Found by code review.

It does not matter. For me these are equal:

1. Code review finds it.
2. AI agent finds it.
3. You find it.

The problem is this. They are equally good.

Often people are merely throphy hunting at LKML these days i.e.,
they completely skip the part where they would need to do  some
work and thinking.

That is comprehending the AI dump. I.e., the only stretch that
is needed is just delegated to me.

When a patch comes to me it should be equal as if it was made
let's say ten years ago, and unnoticable from any AI markings.
And clear as silver. 

Not blaming here. I think the commit message is OK. I'm just
saying that the emphasis is not who does what but we cannot
accept this AI efficiency by work delegation.

Here I only demand removal of the last sentence, and perhaps
a proof-read of commit message so that you get it, it is nice
to read and you can proud of your work.

This was not directly pointed to you. I just use this less
horrible patch to make this statement.

So send +1 and I'll apply it.

Br, Jarkko
