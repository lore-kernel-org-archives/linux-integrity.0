Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556974;
	b=lLdOqdopa6aeyIZaXrL9OGe6Mi9Gs6sWP0CudYhmEvA6pBVe+NdraVrhaklKMYwYsb/B
	 P5bxRz5woevrCWjtWaAMqmXgoEJBub9/BKHNLXs/kpKVmG0UxiY9IWDnp02S7XnfMiOQ2
	 ZcmujsFQQbQHbZzAjXl/juCItT+WlcRjURmWboEfdMn8KbOR7gisusv2Qe6ov2dOu7cme
	 iFwym0m0yQpMlrQxXB4UrwH08m8cvnZBtiJOmPsUWwVXuX4cDOq4eiTo5KkhgFr4qSRx2
	 tFF2m0gzwgBgQ9anJbMIP3u1Gs890DuEjVQEN4WPTD4kXTeZtWBViSTDBJVi7SHAqMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556974;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zXIFrCXvDY1GWYYVOFpsDNXpbsJ2nTX+e+dX3Ao/9v4=;
	b=iXNxtQqOvqy5PlFNWBMXW24+PguSlg+Wxqi2NakVq4wW4MUxn/Ikt3v6YCWCfMaENDfu
	 i4uQ968v5uJWtPlu5JB4IfFE2Dzqp8vqLxh64gjyoc1saCLo/gQXiekmUJRCqDS4T1xhp
	 XSdRaKoxA3RKWW4BXHXv4hcvrPxDaHo7Pa1dkXJeQzbCxk2rBxU86Jb3GGVY/r0XpfeuL
	 D31kLB1bz4M8QrAr+vwcHCjZWaX2l/bDi71mgCrIyeRljkHWqZbI8h9M9+0+6KY4P55gN
	 NNPkjmaqPTZ0UaXjlVFlr1Gjob8kQxaefSw4ob8uX7R/tDQGeBK5lpBb/Ac0UwrxHWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZM3GIAF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0C9D9606A31F;
	Tue, 29 Dec 2026 15:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZM3GIAF
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1FF171F000D9;
	Tue, 29 Dec 2026 15:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798556973;
	bh=zXIFrCXvDY1GWYYVOFpsDNXpbsJ2nTX+e+dX3Ao/9v4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JZM3GIAF3sIeRKLlq42oOPsSqKxC8Zn82uvT5/bOB9+0T5VIY3xxROcczoK0BxvW7
	 AkHUdyJruqZxrb9rkDfJDqapa1ffTDvhg6UNx0yZhtNoLVmFGM5Xox8Rav11QBms+P
	 9MXGIW4LtGJIoW0Itmbl7Fj/IlRU3MQ4nmoqgY8kSWH/nGAs1VFbkjs5VIzqsfrOvj
	 6zzwTecExcUC47bak7YblEdrzcET8/iFmURV62cwp/lGhnA4AFjh8EQUJORg+wYeR/
	 ExNbbUSddQuCr2htn8WDqVi36pWlG3cjln7glbRsfFvCetSQjAEmiM3GKgBRL1+cey
	 ku9CKtj3sqhGw==
Date: Tue, 29 Dec 2026 17:09:29 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Weiming Shi <bestswngs@gmail.com>
Cc: Peter Huewe <peterhuewe@gmx.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-integrity@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, Xiang Mei <xmei5@asu.edu>,
	co+f1852cd9e7afa305@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH v2] tpm: ibmvtpm: Initialize waitqueue before enabling
 CRQ interrupts
Message-ID: <azPNKQGfRZ9D6_0T@kernel.org>
References: <20261228174911.1571684-3-bestswngs@gmail.com>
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
In-Reply-To: <20261228174911.1571684-3-bestswngs@gmail.com>

On Mon, Dec 28, 2026 at 09:49:13AM -0800, Weiming Shi wrote:
> tpm_ibmvtpm_probe() registers the CRQ, installs ibmvtpm_interrupt(), and
> calls vio_enable_interrupts() before initializing ibmvtpm->wq. A
> VTPM_TPM_COMMAND_RES entry arriving in that window (such as a stale
> completion after ibmvtpm_reset_crq() re-registers the queue across
> kexec) makes ibmvtpm_crq_process() wake the zeroed waitqueue:
> 
>   BUG: Kernel NULL pointer dereference on read at 0x00000000
>   Oops: Kernel access of bad area, sig: 11 [#1]
>   NIP: __wake_up (kernel/sched/wait.c:106 kernel/sched/wait.c:132 kernel/sched/wait.c:153)
>   Call Trace:
>    ibmvtpm_interrupt (drivers/char/tpm/tpm_ibmvtpm.c:551 drivers/char/tpm/tpm_ibmvtpm.c:579)
> 
> Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
> registering the CRQ, which also avoids resetting crq_q->index after an
> early interrupt advances it.
> 
> This change was developed with assistance from an LLM.

What should I make out of this comment and/or take it into account?

You did not read the code?

Br, Jarkko
> 
> Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
> Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
> Cc: stable@vger.kernel.org
> Reported-by: <co+f1852cd9e7afa305@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---
> Changes in v2:
> - Trim the backtrace in the commit message down to ibmvtpm_interrupt()
>   as suggested by Jarkko.
> 
> v1: https://lore.kernel.org/r/20261217184504.3315792-3-bestswngs@gmail.com
> 
>  drivers/char/tpm/tpm_ibmvtpm.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
> index 51c7e2add3d2..08efc48a5a5c 100644
> --- a/drivers/char/tpm/tpm_ibmvtpm.c
> +++ b/drivers/char/tpm/tpm_ibmvtpm.c
> @@ -625,7 +625,9 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
>  	}
>  
>  	crq_q->num_entry = CRQ_RES_BUF_SIZE / sizeof(*crq_q->crq_addr);
> +	crq_q->index = 0;
>  	init_waitqueue_head(&crq_q->wq);
> +	init_waitqueue_head(&ibmvtpm->wq);
>  	ibmvtpm->crq_dma_handle = dma_map_single(dev, crq_q->crq_addr,
>  						 CRQ_RES_BUF_SIZE,
>  						 DMA_BIDIRECTIONAL);
> @@ -658,10 +660,6 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
>  		goto init_irq_cleanup;
>  	}
>  
> -	init_waitqueue_head(&ibmvtpm->wq);
> -
> -	crq_q->index = 0;
> -
>  	dev_set_drvdata(&chip->dev, ibmvtpm);
>  
>  	spin_lock_init(&ibmvtpm->rtce_lock);
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> -- 
> 2.56.1
> 
