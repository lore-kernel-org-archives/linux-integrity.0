Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067308;
	b=w6AmuWjrw6TDZ6Z2gAAY0YTKwPTIzmVsDwHdpp+cOJEYylFKmTfwxLi4bO4ldDXStimQ
	 EtiXu/2d9AlhvOa2HM90eVIwbbnz6NlbTkUdmMCISYaFq2iII9KvHGUTzq4YyuVHMb4wR
	 LPQeW8RWXLM3gx8RbvV4B2Z/zaEvGK0/UWjA5UALXqbe7YTdjRT1DwRHuN33rbHVxWZXQ
	 OdhLs/fRt1AlhhbKknijAnXeOoBcwS4dFuCv+MBfPovMWN2GSsR22yGDRdCOoJlXgpxq4
	 r85rQQ9X8vv8ZfD6BTKlwbv97mqVwyRG8f0GtyI+e0Xnal9qYzaJh60vZ5m7zKnk79Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067308;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j6ILo5CoBPeyH3tbpWyiJxLnGXeu1xUaXko2m2YO9vA=;
	b=DZWqZKSfpS0hbsppdBCedLFJs5P6jQ7zRpQVbB802tWMzKHCxdW9aFqb0vDr2INU+l04
	 nQHyb/gmnfPHOxsCkh5FQkSLeE3X8TpFKxU6CpL75p9gIMWVoqiJ367G0/T6j7v8pWhs6
	 07tx5sjGiGXmhF9qJUBEiBuJXwQ9AhseQESTqZ0DTMotqI7if9jKyaDvaG48PH85VP2T7
	 pPCxzKMm9SCexmcRJmK8VFMSBMMmTTtz2zswdYfAiTfQ/M6PK4kvLKkHNmZ45j332MCOa
	 +Op2a2+5hlpWX189saGfGv61jxJ0PXIvE++mxo6dlDg1u4HUeE4FELOeYncLR72kj4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOBRYzT6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0B60F606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 23:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eOBRYzT6
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 565F11F000D9;
	Wed, 23 Dec 2026 23:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067307;
	bh=j6ILo5CoBPeyH3tbpWyiJxLnGXeu1xUaXko2m2YO9vA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eOBRYzT6zR7uGVG2Zwfo9NPI/KtFNzckrAxtvkv/oUSiPbUnsmjreISWLXmjqIFPP
	 5RaaT8ebvIjycvMhgG+4+TI5dcTR1MZJXnAMUTCqrwLk4Obf0KcNfp5pQmzQ+8rrrc
	 PT9MFGzr4biUsiJwUoFE7DR8SELKZWTJ1pjJw3kA4/tGLOhxiNuDbxbLKi2DV4ZBkQ
	 fQBOUXjQ9RYq9eiiK0unHWQIzugGHBSznL4TTXBfKulcNC4P2PuzIAFWCM714UR0sB
	 kv+67/GydL+BOt/T1myQBif2KXy4xE04wZxDml4waKh/nw/byimAYxpynaDxLN2oUy
	 Ebdb446uUFxAw==
Date: Thu, 24 Dec 2026 01:08:23 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>, Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
Message-ID: <ayxUZ0LS23wGz-Sr@kernel.org>
References: <20261220174406.2545901-1-jarkko@kernel.org>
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
In-Reply-To: <20261220174406.2545901-1-jarkko@kernel.org>

On Sun, Dec 20, 2026 at 07:43:58PM +0200, Jarkko Sakkinen wrote:
> OVERVIEW
> ========
> 
> I ran into long TPM initialization times a few years ago while working
> on a RISC-V SoC prototyped on an FPGA [1].
> 
> VTPM_PROXY_IOC_NEW_DEV on /dev/vtpmx returns a file descriptor. Userspace
> reads TPM commands from it and writes the responses back to it. For each
> command issued by tpm_chip_register(), the following can happen:
> 
> 1. tpm_try_transmit() finds no response and calls tpm_msleep().
> 2. Userspace writes the response. vtpm_proxy_fops_write() wakes up the
>    waiters on proxy_dev->wq but not the task in tpm_msleep().
> 3. The response sits in proxy_dev->buffer until the next status poll.
> 
> With TPM_CHIP_FLAG_SYNC set, vtpm_proxy_tpm_op_send() waits on
> proxy_dev->wq. A write() on the same file descriptor wakes it up.

I wrote a benchmark that I represent better later but:

============================================================  ========  =============  =========
Commit                                                        Startup   GetCapability  Shutdown 
============================================================  ========  =============  =========
204d9a62039b ("Merge tag 'liveupdate-v7.5-rc1' of git:/...")  21271.21  1142.71        254910.28 
e4e5b77aee4e ("tpm: vtpm_proxy: Use atomic bit operatio...")  12558.34  1061.06        251683.88
2a34877da3b3 ("tpm: vtpm_proxy: Allow /dev/vtpmx after...")   17013.07  1112.14        252103.75
6e0d334fbebe ("tpm: vtpm_proxy: Honor O_NONBLOCK in vtp...")  22289.57  1135.54        251821.02
0c4c6bf39400 ("tpm: vtpm_proxy: Gate EPOLLOUT on STATE_...")  13388.28  1094.05        251855.85
663c6c02da0f ("tpm: vtpm_proxy: Cancel proxy_dev->work...")   12596.94  1064.61        251911.65
743ba3465f6f ("tpm: vtpm_proxy: Queue proxy_dev->work a...")  12583.84  1063.96        251633.75
a1a983ed5cde ("tpm: vtpm_proxy: Wait for the response i...")  4549.09     6.98         251755.59
66f9ac8f4eb2 ("tpm: vtpm_proxy: Queue proxy_dev->work o...")  4764.94     8.61         251660.05
============================================================  ========  =============  =========

Based on this I'll drop 08. 01-06 are all bug fixes.

Times are median us times.

Br, Jarkko
