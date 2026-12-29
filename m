Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583580;
	b=gZ4R1aaSp8ZjVZJrowKvltC6UTpLyqifCP989UhHrLOq+OliYhw1t7TtyuzZyk/drZ/D
	 GSjXFD1kYaGJyozZfWDRgLaddSum7cevwcYHlL0YP0+PHK91bEbG67LiyZIFNY21562Qf
	 viU6VN+8GgUMfJGWSvQB0UkhrwJAcIPJDtCFHfQILlIBUfxXV6T/wvQ+qmueByeu+Soup
	 NJhgM9xNrn04NfkW5D2IOIs2l/BUEd4tk+fDylgHGdcFFsI1rRvqHgl3r1/DJFrIuyxqt
	 /uy+3oh1rICoy+DVcwFLuRzQgL4jWC62bbA52Sglm8Yed6zRJiw/PZyyOBBHsCPFh0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583580;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PyiWQ4Bz0CRhlX9vzkwL4HfNUObw5bv4jV82VJh0ZPE=;
	b=PrzBs3YB6X4PJKXWD1o71NNdE/IVLO8xVcRIyzneeMyPVIYFiIlRrOqdFy96Nnll9UZZ
	 JfnxXvI7m0lAXDG8uMB0GdGozurNnx35p0qCGx8E98PGpJbvfWVByTKcsp0rgLSGAtaWP
	 bZOLq8gQCkm+ZPeKWKT1SY+0hUzqkCK6KhjtbCrneEe85B/r0OYVwiNzLqPbrT/pYW9V6
	 MdlxUyn7c0/ZF7RrGTUA38owS9hT9p1oLPfUbnIh8CQ6NSgYA5pcsFmswpcaZefODcWab
	 /sxb6dTTW/DREKcIMIY17FoZoPrjO3fdJJMwP8r8MBDSq05/ncNRICNBtq1oMS2LgEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rl2fTRl3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6F509606A31F
	for <linux-integrity@vger.kernel.org>; Tue, 29 Dec 2026 22:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rl2fTRl3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7F7051F000D9;
	Tue, 29 Dec 2026 22:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798583580;
	bh=PyiWQ4Bz0CRhlX9vzkwL4HfNUObw5bv4jV82VJh0ZPE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Rl2fTRl3lvEMcUy43C5+8cppMli/xXsEZNUZr6JOwmDts/mT5XiVB7UpZ4UbRE9WX
	 D3DZsizE2xQ+fUJ4PGpKZW+wet82rSrm/lq3isr+l/2M8vd6fbQkxHZ3uKetw+1TGe
	 6zikTpeuu2vNd1nHlMbI5jnTEyUS4pPPm6I/Jb1E5KHjqAZv+fhGyLFnp6Skj4m5Zl
	 5NUvNrF+0mWvo2fd+6tN8YZ/96N2FRNLuz6WUyxRJiZaOuk21klj1kRLOS9iikiKE6
	 PkXgrRZxluhUuSxExrC7rOT2tjUHrnRUTvtqB6mu1L9W20GtlJF1iNdqf/NtcUaT8W
	 uwi1vlhc68G/w==
Date: Wed, 30 Dec 2026 00:32:56 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Nandan Desai <nandan.recruit@gmail.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, linux-integrity@vger.kernel.org
Subject: Re: [PATCH] tpm: Fix use-after-free by delaying character device
 removal
Message-ID: <azQ1GDgMPmjCRArv@kernel.org>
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
> 
> Move cdev_device_del() after the ops_sem write-side drain and clearing
> chip->ops. This keeps the command attribute table alive until admitted
> operations finish; later attempts cannot acquire chip->ops. The chip
> still leaves the idr before TPM2_Shutdown is sent.
> 
> Before the fix, the reproducer hit the UAF in a KASAN-enabled QEMU
> guest using swtpm. Three runs with the fix had no KASAN report.

Why this LLM boilerplate is here?

I'm tired of reproducers, qemu versions and swtpm noise.

I give nak every time I see the word "reproducer" in the commit
message from now on.

> 
> Fixes: 58472f5cd4f6f ("tpm: validate TPM 2.0 commands")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nandan Desai <nandan.recruit@gmail.com>
> ---
>  drivers/char/tpm/tpm-chip.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
> index 0be5dbfaa..4b3f1a524 100644
> --- a/drivers/char/tpm/tpm-chip.c
> +++ b/drivers/char/tpm/tpm-chip.c
> @@ -394,8 +394,6 @@ static int tpm_add_char_device(struct tpm_chip *chip)
>  
>  static void tpm_del_char_device(struct tpm_chip *chip)
>  {
> -	cdev_device_del(&chip->cdev, &chip->dev);
> -
>  	/* Make the chip unavailable. */
>  	mutex_lock(&idr_lock);
>  	idr_replace(&dev_nums_idr, NULL, chip->dev_num);
> @@ -419,6 +417,8 @@ static void tpm_del_char_device(struct tpm_chip *chip)
>  		chip->ops = NULL;
>  	}
>  	up_write(&chip->ops_sem);
> +
> +	cdev_device_del(&chip->cdev, &chip->dev);
>  }
>  
>  static void tpm_del_legacy_sysfs(struct tpm_chip *chip)
> 
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7

Did not read.

Br, Jarkko
