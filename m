Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971353;
	b=Gns7TvxVR3AsxnCd6f0s/HIVyDiNiUdhMOnKeCR2yJFvTa9w5TX30IlbUT+BrEcOP/Sa
	 ycMCgE7oA4Do5zdrd9Pyg5xxT/4/E8oQhQRHy611VIi+zkn37jzp5Vet/ccua9MplrVj7
	 Hc8dcg7V+lgLXyKpVXCmvUh6tOUBvZvGcIe+cxl5f6GENi8qwsjsDForI9aZZWfNFV60T
	 cY+5guaX6Ws9ukQtKYO41PWXDIFexbBoJtQHQd51ZythJFxuu9hhT5XNNIxYEdq3srxZX
	 MoSBJYvhyhqhG0OoU50MUL3aq+CAUNmQD+0LNhP0DWZt30iE+9qEc6J2vFVaGXt0Gcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971353;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+lpn1xktFO0s3J1tKEEmXfnt8jD40OwqsOcx79mXKtI=;
	b=wVqqDqFq6FUxxTmIU5WvYUX1YaOnC+4smS0myIGL8kR7uooxtlatlDab/JtggEBQ4o07
	 UaPgyvWDZv67hLPl9Y/eQqZJ/dqY7OgoLozjXI912/2v2mbAHPd/RrV9V1FGXb83GiW0W
	 FCkjX1S8X0PtE9gF9WCn9EGPFuXjp3tKr8qENiCSNiNvmH+oLmmjO7ZpSTT9u/Dq2M2R6
	 CD1EBZpasXXy4NvD+JwwobhmC4N8RNaXsoFAwW11qrB5o+B+Pck/2qrFGO0wb+nTxST5x
	 eO8NOISj5hUODYuoRcSqvRdxlK/67Km3IRHVEKXiwX9d8DILa7VzQ66dqI6D4fKXC3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfMHXYsV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 10A7E606A337;
	Tue, 22 Dec 2026 20:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfMHXYsV
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 649C01F000D9;
	Tue, 22 Dec 2026 20:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797971352;
	bh=+lpn1xktFO0s3J1tKEEmXfnt8jD40OwqsOcx79mXKtI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TfMHXYsV2ugHl8u1JCgq+9iw7pA3R8KJyUQGAHUIYeEfUklC3hHYNrMVo+/FZ37Vt
	 W8RUcWgjSMud2m31HMZOpRnK1T1cewknIjDCM8uFpX50jY1s+Uz7T3lDPQksAZrZkF
	 qfHrUX86ch9HAptN+bm09a2qPFx3IWsRVD2IrJmYm0NsZ4KpLbWcanux6Espo2VOXA
	 oQm8YK7DYvC7V7MkqZXfk8V+6+ZMBxjw/PeSYiI5Kx5EKVVf88e/QBLpTdxGQdlky1
	 fuka/DiICfoFft7JB4nRL6Qb1ylyn/nbM2BbgDMUqEwDf8k6hB7YAb7X9Task48Anz
	 5JfzKvfxFeYWQ==
Date: Tue, 22 Dec 2026 22:29:09 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Peter Huewe <peterhuewe@gmx.de>, Jason Gunthorpe <jgg@ziepe.ca>,
	Ard Biesheuvel <ardb@kernel.org>,
	Matthew Garrett <matthewgarrett@google.com>,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] tpm: efi: reject a final events table with an
 oversized preboot log
Message-ID: <ayrdlYw8mk4KiKWW@kernel.org>
References: <20261218032848.791385-1-guozh23@xiaopeng.com>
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
In-Reply-To: <20261218032848.791385-1-guozh23@xiaopeng.com>

On Fri, Dec 18, 2026 at 11:28:48AM +0800, Guo Zihao wrote:
> The preboot portion recorded in the main event log is subtracted from
> the size of the final events table taken from the firmware:
> 
> /*
>  * The 'final events log' size excludes the 'final events preboot log'
>  * at its beginning.
>  */
> final_events_log_size -= log_tbl->final_events_preboot_size;
> 
> Both sizes come from EFI configuration tables and are not validated
> against each other. A final events table claiming a preboot portion
> larger than the table itself makes final_events_log_size go negative.
> The size passed to the following devm_krealloc() is computed in
> unsigned arithmetic and wraps, and the memcpy() that appends the final
> events log uses the negative value as its length, running far past the
> buffer.
> 
> This is not pure hardening. The subtraction is a regression from
> 166a2809d65b: before that commit the preboot size was never subtracted,
> so a malformed table was harmless. The same underflow is not
> hypothetical either: commit 48cff270b037 ("tpm: efi: Use local variable
> for calculating final log size") fixed it for the repeated-load case,
> with an __memcpy() oops in the commit message, and went to stable with
> the same Fixes tag. That change moved the size to a local variable but
> kept the subtraction, so a single call with a self-contradictory table
> still underflows. Firmware tables in this function have needed fixes
> repeatedly (05c8c1ff81ed, b4f1874c6216, 80a6c216b16d), and nothing in
> the TCG spec constrains the two sizes against each other.
> 
> The boot path has no way to fix up such a table, so fail the final
> events log instead of appending from it. Warn before dropping it, so
> a malformed firmware table leaves a trace instead of a silently
> missing final events log.
> 
> Fixes: 166a2809d65b ("tpm: Don't duplicate events from the final event log in the TCG2 log")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
> ---
> 
> v3: Explain why this is a bug fix and not pure hardening, as asked by
>     Jarkko Sakkinen. No code changes.
> v2: Add a pr_warn() before dropping the final events log, as suggested
>     by Ard Biesheuvel, so a malformed firmware table leaves a trace.
> 
> Sorry for the delay on this one: Jarkko's reply ended up in a mail
> folder I do not watch, and I only found it when I went back over the
> thread.
> 
>  drivers/char/tpm/eventlog/efi.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/char/tpm/eventlog/efi.c b/drivers/char/tpm/eventlog/efi.c
> index 4e9d7c2bf32ee..76860f9a25de4 100644
> --- a/drivers/char/tpm/eventlog/efi.c
> +++ b/drivers/char/tpm/eventlog/efi.c
> @@ -82,6 +82,13 @@ int tpm_read_log_efi(struct tpm_chip *chip)
>  		goto out;
>  	}
>  
> +	if (log_tbl->final_events_preboot_size > final_events_log_size) {
> +		pr_warn("UEFI TPM final events table has an oversized preboot log: %u > %d\n",
> +			log_tbl->final_events_preboot_size,
> +			final_events_log_size);
> +		goto out;
> +	}
> +
>  	/*
>  	 * The 'final events log' size excludes the 'final events preboot log'
>  	 * at its beginning.
> -- 
> 2.50.1
> 

LGTM

I think it is good to discuss matters through in such a critical piece
of code; down to be exactly sure whether it is a bug fix or not. Now
we know.

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
