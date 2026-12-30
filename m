Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659538;
	b=Z0QDLOJ9AnlsPhidG9tRbNMGhgAsB0mmfBZbugK7BBpVChI829LBTg5ZJOR6CLR8IP8C
	 /JV5Y6PxC12SjCfS/mDB1ZvSe8rdfvGZ/LVFTCdeZXjtd32W6KJ/O6IW7l0klPA2904k6
	 o8fWsJ2YpTZTo97U2wliaqrWmsHYgw9bPczWiRC8GskYt1eunYGoAHqwGqODfghEKGmKx
	 6SP76OI0qGLeKIKiP0+piAzMaEo9g+c3QRmKmuNQf0kdFn5wqxjQtqP/XHMudgW7hx+2r
	 yG0TjETQ3feYqFYh0eotcOC2aYw28lRcEN6tB1n1rnN+87xeYWS6uo2gVrvz1dBKa4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659538;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hP+XS4I92aKX6h8auxrahO9xjoCn6C69+9eV3kQ4Iqc=;
	b=nbtHg0vG8qYv0YI/GaWOmofbhMIa3sfCVCrB+Bdotul1ky6Cls7JItRMVNB1H34kfvHd
	 BlYDkvqBvHCGrP2QvM+puLxGA1rnda4zBEXj0YGXHHn9/x7E15MNNEPQvCCNVN/R/3ktN
	 mMzxoxf7s1bsU0YgYf3h5e1L1FbhJhO/b9Noc269UBBagUThZ40jv95G7Epv4wNhNy0tw
	 e82Z29BIbe3tW9a7crMah3aCxQUhFKxdhPXUNLO5ykzArP6YUk4aZp96TsAhAbIpysYhI
	 k2PtoEUDTBiNb1WUhzv69z9imYfrFZ6nks0eCtT1xfc/D+5c3aRO7sgOSG2dTmj8p+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gclf66jB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6E044606A31F;
	Wed, 30 Dec 2026 19:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gclf66jB
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 31BBE1F000DA;
	Wed, 30 Dec 2026 19:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659537;
	bh=hP+XS4I92aKX6h8auxrahO9xjoCn6C69+9eV3kQ4Iqc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gclf66jBOeND1ucMN2E5n20Ie6JhcOxtEjJZnHWwI2THZE4MaQOumCxcy4/1yD2vT
	 gOjANnMxbKuzqaEdrlYvFdGN3tL9G9yE3+y0u30HeHrt2FgkGRadksS5qpF3nf/iAS
	 tYXKL29u/9WZ+mmaURT5XPghsVzB5oxnh9TyDgOkR2qDglpuYlhkovLokAKaBwzH2w
	 sAo0sgV4n5V1jFB0PHInjrhGvoxtD340nOoNUOkmNpiJrRs2YbC+2+3rnOonTt+t8t
	 5x/c92bOVq4VY8B1K0OpUrltl/F+3L3q4o5LqSf+36vcY+PXjru1xzEJzebotix6x1
	 favnLXvr72/rQ==
Date: Wed, 30 Dec 2026 21:38:54 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Ma Ke <make_ruc2021@163.com>
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
	peterhuewe@gmx.de, jgg@ziepe.ca, stefanb@linux.vnet.ibm.com,
	jason.gunthorpe@obsidianresearch.com, linuxppc-dev@lists.ozlabs.org,
	linux-integrity@vger.kernel.org, akpm@linux-foundation.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] tpm: ibmvtpm: Fix IRQ and resource leaks on probe
 failure
Message-ID: <azVdzvKLS4LytogX@kernel.org>
References: <20261230120715.1005297-1-make_ruc2021@163.com>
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
In-Reply-To: <20261230120715.1005297-1-make_ruc2021@163.com>

On Wed, Dec 30, 2026 at 08:07:15PM +0800, Ma Ke wrote:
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
> Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ma Ke <make_ruc2021@163.com>

Much better.

> ---
> Changes in v2:
> - Drop the last sentence as suggested by Jarkko.
> ---
>  drivers/char/tpm/tpm_ibmvtpm.c | 22 +++++++++++++++++-----
>  1 file changed, 17 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
> index 98e0fea94b59..f0b6d573d5f3 100644
> --- a/drivers/char/tpm/tpm_ibmvtpm.c
> +++ b/drivers/char/tpm/tpm_ibmvtpm.c
> @@ -662,7 +662,7 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
>  	rc = vio_enable_interrupts(vio_dev);
>  	if (rc) {
>  		dev_err(dev, "Error %d enabling interrupts\n", rc);
> -		goto init_irq_cleanup;
> +		goto free_irq_cleanup;
>  	}
>  
>  	init_waitqueue_head(&ibmvtpm->wq);
> @@ -675,15 +675,15 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
>  
>  	rc = ibmvtpm_crq_send_init(ibmvtpm);
>  	if (rc)
> -		goto init_irq_cleanup;
> +		goto free_irq_cleanup;
>  
>  	rc = ibmvtpm_crq_get_version(ibmvtpm);
>  	if (rc)
> -		goto init_irq_cleanup;
> +		goto free_irq_cleanup;
>  
>  	rc = ibmvtpm_crq_get_rtce_size(ibmvtpm);
>  	if (rc)
> -		goto init_irq_cleanup;
> +		goto free_irq_cleanup;
>  
>  	if (!wait_event_timeout(ibmvtpm->crq_queue.wq,
>  				ibmvtpm->rtce_buf != NULL,
> @@ -697,7 +697,14 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
>  	if (!strcmp(id->compat, "IBM,vtpm20"))
>  		chip->flags |= TPM_CHIP_FLAG_TPM2;
>  
> -	return tpm_chip_register(chip);
> +	rc = tpm_chip_register(chip);
> +	if (rc)
> +		goto free_irq_cleanup;
> +
> +	return 0;
> +
> +free_irq_cleanup:
> +	free_irq(vio_dev->irq, ibmvtpm);
>  init_irq_cleanup:
>  	do {
>  		rc1 = plpar_hcall_norets(H_FREE_CRQ, vio_dev->unit_address);
> @@ -707,6 +714,11 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
>  			 DMA_BIDIRECTIONAL);
>  cleanup:
>  	if (ibmvtpm) {
> +		if (ibmvtpm->rtce_buf) {
> +			dma_unmap_single(dev, ibmvtpm->rtce_dma_handle,
> +					ibmvtpm->rtce_size, DMA_BIDIRECTIONAL);
> +			kfree(ibmvtpm->rtce_buf);
> +		}

Can you explain this part?

The commit message addresses only free_irq().


>  		if (crq_q->crq_addr)
>  			free_page((unsigned long)crq_q->crq_addr);
>  		kfree(ibmvtpm);
> -- 
> 2.43.0
> 

Br, Jarkko
