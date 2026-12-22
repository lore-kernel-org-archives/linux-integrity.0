Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971247;
	b=To4Uyuxce4HiF6eE5q7Be2f+NOIFtEWSuowW/zE/wjTPYT7hny242JwsGVCzCaJJiJqO
	 EH8MBwLM9/r5V7SfqO5xCDOD8bds7PeOrsUXE+rMFeiUYaF12UtMKEbkoIge/rgt3cKVG
	 NC7J1RzIahCj9M1lVZkbW+Tzcxj+Zos/95WwmDX1XnypwtKK7p1y0RgAM0ci36KTzs1kV
	 mXG5ZkePGJLgV/db29B2xTVO/88h2J8GkqUPDDbLWjIReUYvIDoPsv4obuHOjhol6Nnx4
	 6jsZY+WeWjFy/bxsyCwMgaaZRHRe/iQYu8bL8+uaPhtcIcDqiv1s/znLHbP2Edxa2+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971247;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gE/dq8n/urBXDU0tH/pLgxArZjrpClq/CBauSNeoTM8=;
	b=nAZ+jgNtDvVaUkPxttKWYwmdRS5V1CAF4WHJYI+JKc+fsdofJG4d9rE9wdG1pzL5e5fk
	 UFLirW7e3fu1KYE54wdzQPDBXd/icpr6w0UnPyW945MauR+eQMeDM5dP51f4SOITjMAbw
	 sP9HbU2LLGOIXuYbCo6mkL2unYboY6lRKwfYLaKowXrS0UlIQte62al1+wH45lRWpm4md
	 Yc/z5xjjF2Rd9DmcfUV270Kg0dnvdBuH6JEy1ha7Hpr3SDv6qL2VMPjN0Rc7F0yxVYCwb
	 56nv38RY0o2JBztLYVVacq+7gX3MKBaPM6tzsQh4gr0wt6AREMxDRwCwpRb0UpIDfiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnmdAq1O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 459E6606A31A;
	Tue, 22 Dec 2026 20:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnmdAq1O
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8FFFC1F000DB;
	Tue, 22 Dec 2026 20:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797971247;
	bh=gE/dq8n/urBXDU0tH/pLgxArZjrpClq/CBauSNeoTM8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HnmdAq1OfIuQFo7qEUrbH047ytAheBvPgDTQfhAOjyGngl25TUW5OtwsZez/jfKpw
	 D/ASVTLEu5ocbzLIm0uub2HOoHPo+FrjASDGhNc5dDsmYHB0ARQ/N2v5Hl+zMu7bW+
	 kG9bjsc3whlpf/zOahfY3Y+npaHHNvdF7ohKdLfL7FIS4lybQP/bf5rYQWvUXmq5lD
	 QulPWg2HOU5NRZUWjhNDKH2sQkw/Ix7tL7+xZP6LM10SvzV6yX14bZo1AyNmAKsCkW
	 3Z0YbDZJxFjcGWs3cQdOv9tcIf0FI+OBIwSAtWyF82sTyAarAqR7NGllMwFkcYshdY
	 AATiYZLyf1OPg==
Date: Tue, 22 Dec 2026 22:27:23 +0200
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
Subject: Re: [PATCH] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ
 interrupts
Message-ID: <ayrdK_V5BGsc-SIc@kernel.org>
References: <20261217184504.3315792-3-bestswngs@gmail.com>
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
In-Reply-To: <20261217184504.3315792-3-bestswngs@gmail.com>

On Thu, Dec 17, 2026 at 10:45:06AM -0800, Weiming Shi wrote:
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

I guess this would be enough, or?

>    __handle_irq_event_percpu (kernel/irq/handle.c:209)
>    handle_irq_event (kernel/irq/handle.c:246 kernel/irq/handle.c:263)
>    handle_fasteoi_irq (kernel/irq/chip.c:768)
>    generic_handle_irq (include/linux/irqdesc.h:188 kernel/irq/irqdesc.c:687 kernel/irq/irqdesc.c:702)
>    __do_irq (arch/powerpc/kernel/irq.c:259)
>    do_IRQ (arch/powerpc/kernel/irq.c:269 arch/powerpc/kernel/irq.c:308 arch/powerpc/kernel/irq.c:315 arch/powerpc/kernel/irq.c:313)
>    hardware_interrupt_common_virt (arch/powerpc/kernel/exceptions-64s.S:1652)
>    ---- interrupt: 500 at plpar_hcall_norets (arch/powerpc/platforms/pseries/hvCall.S:126)
>    LR: vio_enable_interrupts (arch/powerpc/platforms/pseries/vio.c:1712)
>    tpm_ibmvtpm_probe (drivers/char/tpm/tpm_ibmvtpm.c:655)
>    vio_bus_probe (arch/powerpc/platforms/pseries/vio.c:1240)
>    really_probe (drivers/base/dd.c:707)
>    __driver_probe_device (drivers/base/dd.c:869)
>    device_driver_attach (drivers/base/dd.c:1211)
>    bind_store (drivers/base/bus.c:267)
>    drv_attr_store (drivers/base/bus.c:125)
>    sysfs_kf_write (fs/sysfs/file.c:145)
>    kernfs_fop_write_iter (fs/kernfs/file.c:351)
>    vfs_write (fs/read_write.c:575 fs/read_write.c:667)
>    ksys_write (fs/read_write.c:719)
>    system_call_exception (arch/powerpc/kernel/syscall.c:42)
>    system_call_common (arch/powerpc/kernel/interrupt_64.S:289)
>   Kernel panic - not syncing: Aiee, killing interrupt handler!
> 
> Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
> registering the CRQ, which also avoids resetting crq_q->index after an
> early interrupt advances it.
> 
> This change was developed with assistance from an LLM.
> 
> Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
> Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
> Reported-by: <co+f1852cd9e7afa305@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> Cc: stable@vger.kernel.org
> ---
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

Br, Jarkko
