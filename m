Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594004;
	b=dlfemy/JoswLTEn4PLKsC/4gMPtFVzL8E8xyCdMxGCXpWUcT6cqGPl0qXtfhrEFFek7P
	 GziFBLIuZ/4sbjUW4nVRxfqGnpAoXzXVxsFJsVywwfToAMZR4NqYfaOa2byZYpyo4AqIf
	 xKV/KqJ93T+mv87KbapoU0iylfAo6ZlNCCZmChXwJgwjrf4cGaDZY8Garid4jWRsafzi4
	 98KPY1F3HsLCrbiYixGzf0WGV9SuQEFg4vV+R6pS+KtxFiwChmE33vWUHfMoZIx+lV93r
	 DlGMXkQqJlAG85ZcVscLTLTrQe+GQFRD9gCCLcQWgGjXI/NJY39Z12JKm2CA5lbY6Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594004;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9J6zuSC5B2OhygCrGnYTKmxTAfrS4zAvSSOtHHGtAzY=;
	b=m3RUSwmh1gQJ3O0khd8YhuGWoxNYP5DbZkTuvxEtksCARUNvpeNcxKztUhQtyQU00wCj
	 pSqhQ8qw1jNK5FFXBb02u0TG0X0MGLdJqJZE62H+IvWB7XDxi1v+25kW04Yks9t0gSsXb
	 SwcxOR5n5YQiGmYyvFvzouXN7EqkHYUm+NRSyvAxMSdRPfSfw2+F8XsZ5fDlEGeXR+JOp
	 vd21XQREuW6R6kDuZ4dJ+mgOQjK8Y+2qmNMwaOpN/BCCuWxEu150u11Fg/puaNMzgyOx7
	 3Nz6V/1FLqp/hQc/R1YfZrnZmu5NkAWMeY3fCL6UzpoLZwyFTpR++SdMh6abASIokGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YddfosYA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 11C68606A31F
	for <linux-integrity@vger.kernel.org>; Wed, 30 Dec 2026 01:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YddfosYA
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1BE251F000D9;
	Wed, 30 Dec 2026 01:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798594003;
	bh=9J6zuSC5B2OhygCrGnYTKmxTAfrS4zAvSSOtHHGtAzY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YddfosYAUz6+HlQl4mCX18RjOAglgYKB5ftF14mQdpsKd5Gs/uhsBGFS0rSuo1nKn
	 LE656xOlkAYj5kCIw6Xa7608AhxINLx/o32de93aVQ7QKT13nCQr0Az1KZQTWJp5Yl
	 faoZzzYKNWKVKVikk1QKflpMV2wLJj3o9TbMT5D8KYokBFPcS53l6kzdSx0GrQmNDC
	 0PUVDP1he2lcXeHlrKIp4T9hcchi7KCnyRt+3LDQ29UJtY6ahc+ICgD1G6KjzhIii6
	 xGvDynQNThFP9spBnHmAxci9eanm/p0pAF8Sq1CVU0hWMR3bLLaBArAiIm3F7Y8GiZ
	 lEsc4259roYmQ==
Date: Wed, 30 Dec 2026 03:26:40 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: linux-integrity@vger.kernel.org, Peter Huewe <peterhuewe@gmx.de>,
	Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH] tpm: free the command attribute table when the chip is
 released
Message-ID: <azRd0A6y8CWPzYvr@kernel.org>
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

Write a commit message.

This AI generated slop. I don't care about AI agent or QEMU
configuration.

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

NAK

Br, Jarkko
