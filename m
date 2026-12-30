Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595402;
	b=aTesgDSHdw8wfwAPWgZ3jexiUqpuMq6tCqWjj9cELg8IMT1iuSmyfNVcZPsST+F2YKp6
	 HpzFmklysl31J1Aq5C89ZZbYTivaYb+Jjz86CzcrVo58CrwaUzGPBi+piztMTCHjX9Kty
	 +UbbFUF00RMbFUflkqPoRFoj0CMuHA8QFhXkBKKB4N0N0IM1nSxTpT9YPHostmcc4F32J
	 bfJZ7zTP8dfRlmI0t/sVrc8+aOVyIQC9ZbRQOmDNuB0w+J9Tghl30Uu694s0uJiLa50TP
	 NWox0kQuZsBBd8tLFw7ob4DjZF8P1Vr7uls+hTBeRnUU/P6PT9UXdVNGs+nOh/4fb0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595402;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uW1Jt4raG3jwQf59TjPSQAtw9XdQuBOoVfkLMpaTT+c=;
	b=OvvLbTC+0PLQVAhInxpbnBjJU39K+N9fxZVuo5CgItD630J4VVt4OtNXQdCBvdLE5+HA
	 zXtd4YRmESMq09rnpr3PQdfce5AvyB7JOrcjsuhX0HLp1OzAH3LKbCcNC6Lnz71EFaZO3
	 Opis859mdrWW5tqd2Q80PAxpWGCNNha1AVXdi49HZ1AymbK/GIwNXBQirC6RIdW/rZuEJ
	 y+az8uC5BN6YMCCX9/IjBTzVlTefIsQGtagWOqbI+pton1thL1U0Rgocf1BW9LeMXGDZf
	 A//y5dsS9Ba5V6VcCMyotVMDIhBjG5bbtfAvoxgnp4J50/sELlYUnVeXGVVTk1jUkYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHhRQoME;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6601A606A31F;
	Wed, 30 Dec 2026 01:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHhRQoME
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DF30D1F000D9;
	Wed, 30 Dec 2026 01:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595402;
	bh=uW1Jt4raG3jwQf59TjPSQAtw9XdQuBOoVfkLMpaTT+c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NHhRQoMESdo4UANfunXPMLnqMJSrSKo273Be9lckpUo9ZsNUNg5jTI9mnRM8DIyqM
	 m52lHLnIjGEfH+CQwT0JR6mqU7K/3yhVcDEJzuFz6FTUFMbkpdLt73fXLhw37z4g3S
	 DzYF5rH5tVR3NseXnD0+QogmuWICgM7uw90SQOi8zXBZA+jxiF/VmP8tGM4j2KRq7+
	 AJ1H64CdPhPRa2SOR2woBJ3a7RjGr9A62ujhx2+Gwp5V/aYhqf43r5hnKZ1N0x6dbc
	 f86x1r5NYv7SEEVftz8rSCPa72IGAY6fFugyGoAjPotr7ona4FWA1AMgRwxAyYxGnD
	 j2XnqRn54QGAg==
Date: Wed, 30 Dec 2026 03:49:58 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Ma Ke <make_ruc2021@163.com>
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
	peterhuewe@gmx.de, jgg@ziepe.ca, stefanb@linux.vnet.ibm.com,
	jason.gunthorpe@obsidianresearch.com, linuxppc-dev@lists.ozlabs.org,
	linux-integrity@vger.kernel.org, akpm@linux-foundation.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] tpm: ibmvtpm: Fix IRQ and resource leaks on probe failure
Message-ID: <azRjRiKKdK2IWIhm@kernel.org>
References: <20261224043843.2826441-1-make_ruc2021@163.com>
 <azRiuVB0X6FQUtnr@kernel.org>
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
In-Reply-To: <azRiuVB0X6FQUtnr@kernel.org>

On Wed, Dec 30, 2026 at 03:47:41AM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 24, 2026 at 12:38:42PM +0800, Ma Ke wrote:
> > tpm_ibmvtpm_probe() requests the VIO IRQ and stores ibmvtpm as the
> > handler cookie. If probe fails after request_irq(), the error path
> > jumps to init_irq_cleanup. This happens in vio_enable_interrupts(),
> > the CRQ init/version/RTCE-size commands, or the CRQ response timeout.
> > The cleanup frees CRQ memory and kfree()s ibmvtpm. It does not call
> > free_irq(). The IRQ handler can then run with a dangling pointer.
> > This causes a use-after-free. A failed tpm_chip_register() also
> > returns without running any cleanup.
> > 
> > Route all post-request_irq failures through a new label. This includes
> > tpm_chip_register() failure. The new label calls free_irq() before
> > releasing the CRQ, DMA mapping, RTCE buffer and ibmvtpm. Keep the
> > request_irq() failure path free of free_irq().
> > 
> > Found by code review.
> 
> It does not matter. For me these are equal:
> 
> 1. Code review finds it.
> 2. AI agent finds it.
> 3. You find it.
> 
> The problem is this. They are equally good.
> 
> Often people are merely throphy hunting at LKML these days i.e.,
> they completely skip the part where they would need to do  some
> work and thinking.
> 
> That is comprehending the AI dump. I.e., the only stretch that
> is needed is just delegated to me.
> 
> When a patch comes to me it should be equal as if it was made
> let's say ten years ago, and unnoticable from any AI markings.
> And clear as silver. 
> 
> Not blaming here. I think the commit message is OK. I'm just
> saying that the emphasis is not who does what but we cannot
> accept this AI efficiency by work delegation.
> 
> Here I only demand removal of the last sentence, and perhaps
> a proof-read of commit message so that you get it, it is nice
> to read and you can proud of your work.
> 
> This was not directly pointed to you. I just use this less
> horrible patch to make this statement.
> 
> So send +1 and I'll apply it.

I see, looking at git log that some subsystems are quite sloppy
letting lower quality crap in but here (TPM driver, keyrings)
that will not play out.

It's not anti-AI to demand as good quality as always. I mean
shouldn't AI mean equal or better? In reality it seems to
be equal or worse. That's just empirical observation.

Br, Jarkko
