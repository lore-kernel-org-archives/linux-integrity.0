Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946354;
	b=LULQ40UBnFeaO73gmD9FNRCVSIlOnEgg+zFD2Cz6kIlP85uzTJn1y26ye2SOpjSHFOrW
	 xSH9xjeGUNn2vpvsAbQzc9nFLtCL6n5s3aHgxBorxVNuGKFdYSZwdB59w1lUNhXKzqBTH
	 YU6qIv0rN8UUyH8+9j5WQoCBfwlclSVsMRckpKkqsafTqc0yzPMS+VoshHY7l5YVoHepf
	 uWq77O6iprOYvpAa+c/nRsOfaYyXmlodKpK1LVfFcfDFCkXt1Vm2NxHSnhRMHrMBipXUn
	 8A6B6KmCY7J6V1vZfZpOCdPS8GdpU3KElswM4aVMixDmsaJG9G2UQiGoRGXbYL9SkIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946354;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=g9rGALOQdcS7afAp7WjhETraEgh9aF4rn1+AawW0oRQ=;
	b=VUKiY/ru2ruNblIaNi2t62g6uNRHszIAq57o2qonRQYg/GbnYp4+hQ1QekpsYvoV3L0j
	 RNUDmwqHY6VRV0nuDAhliLY73m6Wa/j2+O8sNqN2T2M8S6lLvN9LQjgikd3e2h609Mxqw
	 IeFuT/+2kL3lzLoWbf9bNqPSlbDOFYoIFF59uFA1Q3Rq5iC7Diju9UrYLSnHkptiVm3Uq
	 iYwUJra5eNuMB6Zy2SqnWi9ZDFTHwrXJ0j8HgCfD4KfrB9M4NZUBi92U9oPemxmUkk95I
	 NifgTqu/Wt1qg88fNHINpdAgXg6l7154AGMDMOuPV8zRyo/H+6PceHk77TFE30SYekQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIfAKu8C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B5322606A333;
	Tue, 22 Dec 2026 13:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mIfAKu8C
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0F28A1F000DB;
	Tue, 22 Dec 2026 13:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946354;
	bh=g9rGALOQdcS7afAp7WjhETraEgh9aF4rn1+AawW0oRQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mIfAKu8C2OMVYJ70qC4Z8/h9GfiKfJWooyycW6HIaj1Q3dpuVWoCkX63t4dE2y1kI
	 vAHRITr+b0peR66Nj0Mf0bWKqOIFDTMfMkeHxPJ+iRTuHtK4AjJIa6D2m6WYd0ieX1
	 l66l50x6M0sq76XIsKS7brNUpoYy0jrh+DDlSYH8okLHTDRjH3oWzjRUmipPzbyU8c
	 Ntqo1eNcg1qPNfJPZkt+SrdW7lFszkb/whogfV1TC2UGnCs9qEYRsLJ2ZezNOv/JkS
	 I+goIvIKj4189lfVx4TiS41MzMiT7t4yUpj5lZThJJG4bpkcC/7Nq3l88MrZ6azIVz
	 /YyapyOj1zQlQ==
Date: Tue, 22 Dec 2026 15:32:31 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Luyao Bai <bailuyao1997@gmail.com>
Cc: Peter Huewe <peterhuewe@gmx.de>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tpm: tpm_i2c_infineon: Fix locality leak on registration
 failure
Message-ID: <ayp7748Hub-UlDy6@kernel.org>
References: <20261221235609.1020626-1-bailuyao1997@gmail.com>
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
In-Reply-To: <20261221235609.1020626-1-bailuyao1997@gmail.com>

On Mon, Dec 21, 2026 at 11:56:09PM +0000, Luyao Bai wrote:
> tpm_tis_i2c_init() claims locality 0 with request_locality() and gives
> it up again on the out_release path when a later step fails. The result
> of tpm_chip_register() is returned directly, though. If the
> registration fails, for example because the TPM does not accept the
> first command, the probe fails with locality 0 still active in the TPM.
> It stays active until some later probe of the device: the driver has
> no relinquish_locality callback that the TPM core could call, and
> remove() does not run after a failed probe.
> 
> Go to out_release when tpm_chip_register() fails.
> 
> This was found with an experimental script that looks for probe
> functions that return the result of their last registration call
> directly although an earlier failure path in the same function releases
> a resource. We wrote it for a research project that turns review
> feedback on earlier kernel patches into search rules. The hit was then
> checked by an AI code review agent, and I confirmed it by reading the
> code.
> 
> I have no Infineon I2C TPM. I tested in a QEMU guest on
> v7.4-rc7-58-gdb76e4b3b62c with a test module that registers an I2C
> adapter without hardware. The device on it answers TPM_ACCESS and
> TPM_DID_VID like an SLB 9645 but never reports commandReady in TPM_STS,
> so the unmodified driver claims the locality, recognises the chip, and
> tpm_chip_register() fails ("A TPM error (-62) occurred attempting to
> determine the timeouts"). Without this patch the driver does not write
> activeLocality to TPM_ACCESS, and locality 0 is still active after the
> failed probe. With this patch it is given up before the probe returns.
> Not tested on real hardware.
> 
> Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
> warnings.
> 
> Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
> ---

I think the change is right but please try to understand it yourself
and write a more brief and understandable description.

>  drivers/char/tpm/tpm_i2c_infineon.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> The fix and this changelog were drafted with an AI coding assistant and
> checked by a separate AI review pass; I reviewed the analysis and the
> change before sending.
> 
> The test module used for the reproduction above is not part of this
> patch; I can send it if that is useful.
> 
> diff --git a/drivers/char/tpm/tpm_i2c_infineon.c b/drivers/char/tpm/tpm_i2c_infineon.c
> index fffa235068df..55b9e52059d5 100644
> --- a/drivers/char/tpm/tpm_i2c_infineon.c
> +++ b/drivers/char/tpm/tpm_i2c_infineon.c
> @@ -655,7 +655,11 @@ static int tpm_tis_i2c_init(struct device *dev)
>  
>  	tpm_dev.chip = chip;
>  
> -	return tpm_chip_register(chip);
> +	rc = tpm_chip_register(chip);
> +	if (rc)
> +		goto out_release;
> +
> +	return 0;
>  out_release:
>  	release_locality(chip, tpm_dev.locality, 1);
>  	tpm_dev.client = NULL;
> 
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
> -- 
> 2.43.0
> 

Br, Jarkko
