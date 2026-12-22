Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946758;
	b=SvN1+7SfXtA/CNrxfCLVWYgXWadH5UDHP2nAsJkNLmbgnNN9A12ydbLKdJa15oQd2PEH
	 OaC7nA42/1ld8FD9hsozOr2sNIaJ47mZzf5lUG8U1i9oJnvNzA3bWwkav4Nkodc7iZdot
	 +bGoXg1KR05YQohD43l1xdrSLMnz9HLyw4Q+Fxk/eECCWuL5NCU9YJIt2f1T6yXtZPrpi
	 nA2Xo/aeOHIte+UjUhm+hoTVGRTSK/QOmD33hLkoKERA1lcgTdv+I2Hzz0gzTAcfHD/oQ
	 soDvXkkUD3PDpcT+jP7DpYY412K/7sjlorFYeO21h7TmzPdLd1jIXFuMkcsWEP9HLRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946758;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FX4COcV0KxetYYRZV3rVp9BrKqx4OAtCvW45NGx/AyY=;
	b=zyXTkrp+X6ivepVcQlvi2sWyQt+zegA3/9JbjQRMgcxiNf5avIJUQ2iLRYd9zFPQlj9N
	 78GvHwFv+Cm6/sjsNjdX5A00HNyhIlNlogJZ1IwZRcVEMrtjD3nYCkgly5AXKZeVXonvp
	 n8KfFvt85dgm8RAec9q64xkW0gsEgEJjufUz8oxThjlpFIrB1gCjSNoWNC8Ip/m6BeoIv
	 GGKovX8R9NgHa+3GnMi17tJZgBikY01bV3/JXLEW9nploDM7xMNkOAU6Sk15/svBbPOLK
	 jxjo4tCZ/utM2HvFHdGdSW9n+ddhUW+NkhIejpt051hcaRKjxHA+m/IEYfmG6lq5RvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkCRkIn2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 27F2A606A31A;
	Tue, 22 Dec 2026 13:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkCRkIn2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2B6FD1F000D9;
	Tue, 22 Dec 2026 13:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946757;
	bh=FX4COcV0KxetYYRZV3rVp9BrKqx4OAtCvW45NGx/AyY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nkCRkIn2zO2zWSSOgiO78jo4W2SOGuOUupj4JhUc/NvRZ1lb3jsKpIPsuFyazidhl
	 KYSV4uPjUwv6tmN2gPPgGjxZSO0fNu9ixSSlIxzVhLHDydIfVgrMpln0Uw2Gk052bS
	 y8Q13MZpW4lA+KkBK6FnhJ0+4cZsFIKeoXoKQa2PtOiNKv7RqqqHqLTurjayC4QonB
	 dwPkiZl/C+z9r/ob1weaKzw6XZIFAvdKhPfgeoXD6twdZBSp7dYsNdboez+aKRoTsr
	 C1ejUGPfCRxDninJh+NeOZzB3tZcjELt/+b3vTnQFGcPJtCPoERnQWWTjkl3cAVvYg
	 bTqbYYdV6OmiA==
Date: Tue, 22 Dec 2026 15:39:13 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Luyao Bai <bailuyao1997@gmail.com>
Cc: Peter Huewe <peterhuewe@gmx.de>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tpm: tpm_i2c_infineon: Fix locality leak on registration
 failure
Message-ID: <ayp9gRjZ3pPB14Wq@kernel.org>
References: <20261221235609.1020626-1-bailuyao1997@gmail.com>
 <ayp7748Hub-UlDy6@kernel.org>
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
In-Reply-To: <ayp7748Hub-UlDy6@kernel.org>

On Tue, Dec 22, 2026 at 03:32:34PM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 21, 2026 at 11:56:09PM +0000, Luyao Bai wrote:
> > tpm_tis_i2c_init() claims locality 0 with request_locality() and gives
> > it up again on the out_release path when a later step fails. The result
> > of tpm_chip_register() is returned directly, though. If the
> > registration fails, for example because the TPM does not accept the
> > first command, the probe fails with locality 0 still active in the TPM.
> > It stays active until some later probe of the device: the driver has
> > no relinquish_locality callback that the TPM core could call, and
> > remove() does not run after a failed probe.
> > 
> > Go to out_release when tpm_chip_register() fails.
> > 
> > This was found with an experimental script that looks for probe
> > functions that return the result of their last registration call
> > directly although an earlier failure path in the same function releases
> > a resource. We wrote it for a research project that turns review
> > feedback on earlier kernel patches into search rules. The hit was then
> > checked by an AI code review agent, and I confirmed it by reading the
> > code.
> > 
> > I have no Infineon I2C TPM. I tested in a QEMU guest on
> > v7.4-rc7-58-gdb76e4b3b62c with a test module that registers an I2C
> > adapter without hardware. The device on it answers TPM_ACCESS and
> > TPM_DID_VID like an SLB 9645 but never reports commandReady in TPM_STS,
> > so the unmodified driver claims the locality, recognises the chip, and
> > tpm_chip_register() fails ("A TPM error (-62) occurred attempting to
> > determine the timeouts"). Without this patch the driver does not write
> > activeLocality to TPM_ACCESS, and locality 0 is still active after the
> > failed probe. With this patch it is given up before the probe returns.
> > Not tested on real hardware.
> > 
> > Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
> > warnings.
> > 
> > Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
> > Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
> > ---
> 
> I think the change is right but please try to understand it yourself
> and write a more brief and understandable description.

I wrote a reproducer means:

1. I did not write the code.
1. I did not read the code.
1. I did not test the code (because LLM wrote the reproducer).

That makes you an untrusworhy source for patches.

That is why it is important that you explain how you got it.

Br, Jarkko

