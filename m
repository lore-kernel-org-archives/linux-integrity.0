Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043824;
	b=KckiqDV91HiHXF6IdRSqSr4bount1OSeYVgEss7YukD9mqzOCrU+SaTuRWOCNIp5I6xx
	 9HiltaABYNHsDXR/Hg+bIVLLMHXsf0L2AmLBDIBdH2LxSSX52Ggvce0l191B9j7D1Y6sh
	 qCybW8t8HQavxGhvX0Rr3M+Sg0bvc0T51/uBL0Ek2hINHnPz9KII0/9mynpHDHGel/g6m
	 OF4cVv1OzWCjmrG+9RzEdZLiw9ub0+yLjtD/PCp/G4Ko1xmYSiiahBVtzRlDfsPPs+Aeo
	 6h2gSaAR0HNxEPSCVoGy5QrrdWWjB/ICLd3CYz3ZGhU9HowMFcigpGo4qrId6VUf3bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043824;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ag+/0dL+88YSuT0YczU3tfR+Ht8rfsO8WsAEfS/G2Kc=;
	b=U4v6cNbCSi0PMfGaHf/uN18FysmKPHzSPAxKYO7mKTRj7IZoizLRWAV07Mddu0oSW3Ic
	 WnRScfqTzu3OVtdQQSpMXkOoqv2HCn682eYtRK6wMzm5Gu9B5yLtjMSGiXzbWYAnzHofu
	 dDz/IACnoFkqSGiUXsgnWc6dUuvNDuNlsIJJ9gkXRlYrSCphgUOLYsTGfGytVruzAhNZe
	 itY+J2tey7aVQHcsWFxKoIYryneAsCzN39kjPtik2t04bIemymfZ3Ul5Pw29vSM2vZUhG
	 fLdLrAEf4oROUBIyHon+IqB6Aujz42IX0/v1O45sBR90eyEDv7X07JNIf1LI8ra8RKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdqDmgyq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E82B0606A683
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 16:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdqDmgyq
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 381031F000DA;
	Wed, 23 Dec 2026 16:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043823;
	bh=Ag+/0dL+88YSuT0YczU3tfR+Ht8rfsO8WsAEfS/G2Kc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TdqDmgyqP4GKU7jzJtjlAEBO1+uixz5IzKwgvhxR9TVlBjSqF8QSXWta08WBvYT3y
	 l6ykCoXeq/E/8Vga9jKxw+E8KJKZTDfXu252r0yNfaUJkbAko+yoYLHZ7vMBHdKa8v
	 mbacuMC5EVmGzU5iWXIfuObZs7jEoRgmMiStH4P8GFd+k/T2jlb2rWay6ZT4lW8BGp
	 qW0ePSlm4ncO4kiMHaR9JC9AUdDx09TpcI5Yy8Mo9tijIjfq/SKZW5FP+7b6u0AXMQ
	 lF+0Zls/l9773qs9f6pFJIHqjavqu5M8XNKr/CphVLStejJ273EZ/Yq3zvI5LGI8p9
	 CI7OsQKwoeQCQ==
Date: Wed, 23 Dec 2026 18:36:56 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: linux-integrity@vger.kernel.org, Peter Huewe <peterhuewe@gmx.de>,
	Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH] tpm: free the command attribute table when the chip is
 released
Message-ID: <ayv4qA7vRQc5bcUo@kernel.org>
References: <20261223110354.587783-1-zhenwenliang@google.com>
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
In-Reply-To: <20261223110354.587783-1-zhenwenliang@google.com>

On Wed, Dec 23, 2026 at 11:03:54AM +0000, Zhenwen Liang wrote:
> tpm2_get_cc_attrs_tbl() allocates chip->cc_attrs_tbl with
> devm_kcalloc() on chip->dev. Since
> commit 699fb50d9903 ("drivers: base: Free devm resources when
> unregistering a device") it is freed by device_del(), which
> tpm_del_char_device() calls before it takes ops_sem for writing.
> A /dev/tpmrmN command that already holds ops_sem for reading keeps
> using the table in tpm2_prepare_space() and when its response is
> mapped, both through tpm2_find_cc(), and reads freed memory.
> 
> Allocate the table with kcalloc() and free it in tpm_dev_release(),
> like the other per-chip buffers.
> 
> Reproduced on next-20261210 in a QEMU guest with swtpm and KASAN: with
> four processes sending TPM2_CreatePrimary on /dev/tpmrm0 while tpm_tis
> is unbound, KASAN reported a slab-use-after-free in tpm2_find_cc()
> called from tpm2_prepare_space() in 14 of 20 runs; with this patch
> there were no reports in 20 of 20 runs.
> 
> This problem was found with AI-assisted search for siblings of recent
> fixes; I have reviewed the analysis and the patch.
> 
> Fixes: 699fb50d9903 ("drivers: base: Free devm resources when unregistering a device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> ---
>  drivers/char/tpm/tpm-chip.c | 1 +
>  drivers/char/tpm/tpm2-cmd.c | 3 +--
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
> index 0be5dbfaa72e..db490659f935 100644
> --- a/drivers/char/tpm/tpm-chip.c
> +++ b/drivers/char/tpm/tpm-chip.c
> @@ -222,6 +222,7 @@ static void tpm_dev_release(struct device *dev)
>  
>  	kfree(chip->work_space.context_buf);
>  	kfree(chip->work_space.session_buf);
> +	kfree(chip->cc_attrs_tbl);
>  #ifdef CONFIG_TCG_TPM2_HMAC
>  	kfree_sensitive(chip->auth);
>  #endif
> diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
> index d58c306f7d93..f4ad7d4b75e4 100644
> --- a/drivers/char/tpm/tpm2-cmd.c
> +++ b/drivers/char/tpm/tpm2-cmd.c
> @@ -627,8 +627,7 @@ int tpm2_get_cc_attrs_tbl(struct tpm_chip *chip)
>  		goto out;
>  	}
>  
> -	chip->cc_attrs_tbl = devm_kcalloc(&chip->dev, 4, nr_commands,
> -					  GFP_KERNEL);
> +	chip->cc_attrs_tbl = kcalloc(nr_commands, 4, GFP_KERNEL);
>  	if (!chip->cc_attrs_tbl) {
>  		rc = -ENOMEM;
>  		goto out;
> -- 
> 2.98.0.rc2.307.g244b56dba8-goog
> 

This looks solid.

Reviewed-by: Jarkko Sakkinen <jarkko.sakkinen@iki.fi>

When it comes to AI, I'm not anti-AI. I'm for 3X quantitative benefit
aka 3X "some entities" check the code.

It's the only AI benchmark that objectively holds (by a fact).

And also as per AI policy, I'm 100% acceptance for AI with one
condition: 0% decrease on quality what I'm used to see before LLMs came
along. It should go other way around.

I don't think people actually "hate AI"; they hate more like "AI
excuse".

It's good to state these out while all of this is still new, so
excuse me :-)I.e. early encounter friction is better than slow
cooked frustration.

Br, Jarkko
