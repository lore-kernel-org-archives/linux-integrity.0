Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943721;
	b=DqhspAnnYXbAV6fn6WBAxesZwLqIFYp+1WKUMxtmEzPlMrwuqCXaMv/aC5yATP8yh7nw
	 pNv3is+usnZQHjBgKdftdzDCXYOsDh0ojAmESEarYa3YXhK4lV3wk+YPJG/8PkPxrQT1r
	 tLVh3rMFglcLCMdQz2KPF690ywgipcYnr+evFMARp3jS9WpVqP303+Iifv/cdrIAXrD0J
	 ZZU9eqbGZ6Cq4TYjbcLGfIkPspLcHNy/OJqYBpnvL7Bc1mezv5P6512Mh0locuaaWs4FR
	 Y4BXEFTw0iDL/H20sxJwLS4gb2fWjqqsMKkFqLfm8xJxeRKDaa6yDvIGm0xNz7oBwbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943721;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kbtp1xEKP+T+yqV68F7xXFkiJPjNflvP3fC2LWVga2k=;
	b=PzUkdi85bf+ypWUZM7+vwv6Cb9DYbTirrM7+0+M0NW9SJ9FWQfh40Qe++7JOos4XeecW
	 Aom0ikhZhd+7E13Owc0uymIMQOIVGyYWu0L4+dIwYul8hLLr1+osuDmnRuvQcIFghLt3W
	 PdkfCcQb9uCGjHURzOawW7bidYItnw5UyzaVR8hf1rWU3TpjRoe2rZgA8rVpS6uMnz++2
	 Sz8qaFX1Jw48Jhcj9ar6YiWnOFoojreAU8TpdWj0Z1GtegdKoggWyHPcm1+7Uc9+s5M+J
	 dW43JwRdQDKwDtJrCjDT54Qzs50L7EI6F1iuA7GdYhoU79fV7vTDf0naMZDn5MC4QHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLcHQHvh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9BC6E606A31A;
	Thu, 10 Dec 2026 23:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLcHQHvh
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E9C3F1F00936;
	Thu, 10 Dec 2026 23:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943721;
	bh=kbtp1xEKP+T+yqV68F7xXFkiJPjNflvP3fC2LWVga2k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DLcHQHvhViP5cCPh4xea6kLvi/vFWDoUbOFeuiEkGRHPrzHztuCitODPIHqjrGKHO
	 dZ5Lkm57ZtwAUwykcUlaDujV2zQFgz1pKUbhTAvXpXL08WdQINlwvp+NxGRWJG+Kq9
	 9Jdhge7NerDe7v+Zg5CxEClh3JF0+D0MsDeixYyd5+kYkVyAOav657smXDsqHks8Y0
	 qyZgF7rgtXpkq4WkIrJeAXVAVyND9R5GHeTqnXYkivKXnhMm2Ikh6NiqraOGQePzg6
	 2isQrOjJpwBBYdSZM407aPAk7Zii979tGSgyUXDQ6Sl1LCgaag3aEfBkMng2KDw2tZ
	 6prHkiShJe57w==
Date: Fri, 11 Dec 2026 01:01:57 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Peter Huewe <peterhuewe@gmx.de>, linuxppc-dev@lists.ozlabs.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Kent Yoder <key@linux.vnet.ibm.com>,
	Ashley Lai <adlai@linux.vnet.ibm.com>
Subject: Re: [PATCH] tpm: ibmvtpm: free irq on probe error paths
Message-ID: <axsvZaSHPfS7f5p2@kernel.org>
References: <20261210075521.4174162-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261210075521.4174162-1-yuanfuxie@stu.pku.edu.cn>

On Thu, Dec 10, 2026 at 03:55:18PM +0800, Yuanfu Xie wrote:
> request_irq(vio_dev->irq, ibmvtpm_interrupt, 0, tpm_ibmvtpm_driver_name,
> ibmvtpm) in tpm_ibmvtpm_probe() (drivers/char/tpm/tpm_ibmvtpm.c:648)
> registers the interrupt handler with a pointer to the driver's
> struct ibmvtpm_dev. When probe fails after this point -- failed
> vio_enable_interrupts() at :655, failed ibmvtpm_crq_send_init(),
> ibmvtpm_crq_get_version() or ibmvtpm_crq_get_rtce_size(), or the CRQ
> response timeout at :681 -- the error paths jump to init_irq_cleanup
> (:694), which frees crq_addr and kfree()s ibmvtpm (:704-705) without
> ever calling free_irq(vio_dev->irq, ibmvtpm). The handler therefore
> stays registered while holding a dangling pointer. A failed
> tpm_chip_register() at :693 is worse in a different way: probe returns
> directly without releasing anything, so the irq, the CRQ mapping, the
> allocated rtce_buf and ibmvtpm itself are all left behind. The remove
> path does call free_irq() (:353); only these probe failure paths miss
> it.
> 
> An interrupt delivered after such a probe rollback reaches
> ibmvtpm_interrupt() (tpm_ibmvtpm.c:569), which dereferences the freed
> ibmvtpm_dev while draining the CRQ queue. With KASAN this reports a
> slab-use-after-free read whose allocation and free stacks both land in
> tpm_ibmvtpm_probe() and whose use stack starts at ibmvtpm_interrupt().
> 
> Add a free_irq_cleanup label that calls free_irq(vio_dev->irq,
> ibmvtpm) and route the five failure paths after a successful
> request_irq() there. Route a failed tpm_chip_register() there as well,
> which also makes probe roll back on that path for the first time; that
> is why the cleanup: label now releases ibmvtpm->rtce_buf and its DMA
> mapping, which can already be allocated when that failure happens.
> This mirrors what tpm_ibmvtpm_remove() already does and leaves the
> successful probe path unchanged.
> 
> Gaosheng Cui posted a fix for this in November 2022, but it was not
> merged; the error paths still lack free_irq() as of v7.4-rc6.

Should there be co-developed-by or why this is relevant? The same
fix?

> 
> Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
> Link: https://lore.kernel.org/r/20221119104642.3964551-1-cuigaosheng1@huawei.com
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

The commit message is too obfuscated to say anything. Address that.

Br, Jarkko
