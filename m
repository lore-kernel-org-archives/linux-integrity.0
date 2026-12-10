Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889333;
	b=qkeGYr8GxLUVSRkkoax16B9hL3fU9JUjrR9S3S6q9pk13zZKnd0q1ZC+Nn+IBuJEwtsy
	 bjbIRZjMXsGjJqdh0joJOeHztM0Pau3bGsFmt95ORCTChVNiEY0MaVLlYvdxu3WA+2T49
	 zXIZlot+qc/YpGckopKLbH/rFNvDwXJ74OQzdc8l04tKzfLqe7+F4BMSk74HPOfFUSVKg
	 l5hb94kBn7dwyjLB9ocJT4ZZhTVpk2PBtr6adpzI10QPnzakyMGV9Iqo9TPYUJXd1HfEM
	 8b4zLHjb/xRby1MtbQeRRxJbOs5bsgyQQMjKCK3C2aePAb+iGkaz7oWakCsxUOhENkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889333;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=PVZ2xE9SQXPwdagyBjkxkkjYmXwtjCiQMe1vQQFFB5o=;
	b=oFGCecD7+zriLqN/DGOd15ipSPxP3KSPVkgjUeO6+nGE1V6AaReWvxihUhKnjbeOzb/P
	 9xvh0Tq/4Vwetwa5GdKMF3UWxJ7IKXtO09mk8U8QpBQRwb+pJCU4TM63WV4tpDtomE5ef
	 f56Px71ibbLygPnduq/c/5Zwcegk3qz/62OC5v8RTKd8roqxpe+TYQQTu+loIQSeWlE6y
	 D16x7eusgPIF5HZbyRlnGhVmx6Vrk0HNeRZQZIIyub9ol05PCv27/BM1LQ0jLgTD3py2u
	 6mrPAhghE98sqKVW1o8rBf67Wvr2k/cmm4LKso9tTekT/TlMgYOVnvbMThfog2ocxcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gP4ouCE5;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F25606A31A;
	Thu, 10 Dec 2026 07:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gP4ouCE5
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706cece72;
	Thu, 10 Dec 2026 15:55:26 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kent Yoder <key@linux.vnet.ibm.com>,
	Ashley Lai <adlai@linux.vnet.ibm.com>
Subject: [PATCH] tpm: ibmvtpm: free irq on probe error paths
Date: Thu, 10 Dec 2026 15:55:18 +0800
Message-ID: <20261210075521.4174162-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25ef3329703a1kunm6407fc5e824ab
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGk0dVklITUhKGh4ZTR8fHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=gP4ouCE57jjMTZ/5h0bZzAKIcN6LQTQMgsHYGng++iCBVW8n/kLBHVv9j/de6XgEr8ciYIIfOKp1yeE0NRqIRCr2u6iximaw2KZqxcYhzasZ666VEsrx0lL8s4C78Nj1YFW5ImS+l6CMnjtodff/C57zIWq7/4z/WEmGWs97ZIM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=PVZ2xE9SQXPwdagyBjkxkkjYmXwtjCiQMe1vQQFFB5o=;
	h=date:mime-version:subject:message-id:from;

request_irq(vio_dev->irq, ibmvtpm_interrupt, 0, tpm_ibmvtpm_driver_name,
ibmvtpm) in tpm_ibmvtpm_probe() (drivers/char/tpm/tpm_ibmvtpm.c:648)
registers the interrupt handler with a pointer to the driver's
struct ibmvtpm_dev. When probe fails after this point -- failed
vio_enable_interrupts() at :655, failed ibmvtpm_crq_send_init(),
ibmvtpm_crq_get_version() or ibmvtpm_crq_get_rtce_size(), or the CRQ
response timeout at :681 -- the error paths jump to init_irq_cleanup
(:694), which frees crq_addr and kfree()s ibmvtpm (:704-705) without
ever calling free_irq(vio_dev->irq, ibmvtpm). The handler therefore
stays registered while holding a dangling pointer. A failed
tpm_chip_register() at :693 is worse in a different way: probe returns
directly without releasing anything, so the irq, the CRQ mapping, the
allocated rtce_buf and ibmvtpm itself are all left behind. The remove
path does call free_irq() (:353); only these probe failure paths miss
it.

An interrupt delivered after such a probe rollback reaches
ibmvtpm_interrupt() (tpm_ibmvtpm.c:569), which dereferences the freed
ibmvtpm_dev while draining the CRQ queue. With KASAN this reports a
slab-use-after-free read whose allocation and free stacks both land in
tpm_ibmvtpm_probe() and whose use stack starts at ibmvtpm_interrupt().

Add a free_irq_cleanup label that calls free_irq(vio_dev->irq,
ibmvtpm) and route the five failure paths after a successful
request_irq() there. Route a failed tpm_chip_register() there as well,
which also makes probe roll back on that path for the first time; that
is why the cleanup: label now releases ibmvtpm->rtce_buf and its DMA
mapping, which can already be allocated when that failure happens.
This mirrors what tpm_ibmvtpm_remove() already does and leaves the
successful probe path unchanged.

Gaosheng Cui posted a fix for this in November 2022, but it was not
merged; the error paths still lack free_irq() as of v7.4-rc6.

Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
Link: https://lore.kernel.org/r/20221119104642.3964551-1-cuigaosheng1@huawei.com
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux v7.4-rc6 (commit 292ac9b693fa) with KASAN enabled.
Because CONFIG_TCG_IBMVTPM depends on PPC_PSERIES, the driver source is
unchanged but was built as an out-of-tree module on x86_64, with the
pSeries vio interface, the hcalls and the TPM core calls
(tpmm_chip_alloc(), tpm_chip_register()) provided by a stub module.
The stub allocates a virtual IRQ, calls tpm_ibmvtpm_probe() on a fake
vio device from a kernel thread, and injects one interrupt after probe
returns. The probe fails at the CRQ response timeout (:681) and
unwinds through init_irq_cleanup, and the injected interrupt then hits
the still-registered handler. Without the patch the KASAN
slab-use-after-free read in ibmvtpm_interrupt appeared in 3 of 3 runs;
the excerpt below is from one of them. With the patch applied and only
the ibmvtpm module swapped for the patched build (same script, same
IRQ injection), the probe rolled back the same way, no KASAN report,
WARNING or oops appeared, and the guest shut down cleanly, in 1 run.
Only this failure path was exercised; the stub's tpm_chip_register()
always succeeds, so the new register-failure branch and the rtce_buf
release were not run. scripts/checkpatch.pl --strict reports no errors
or warnings on the patch.

A reproducer is available privately on request.

[    9.663236] ==================================================================
[    9.663239] BUG: KASAN: slab-use-after-free in ibmvtpm_interrupt+0x2a/0x4d0 [ibmvtpm]
[    9.663244] Read of size 8 at addr ffff88800bb88810 by task swapper/0/0
	...
[    9.663323]  ibmvtpm_interrupt+0x2a/0x4d0 [ibmvtpm]
	...
[    9.663337]  __handle_irq_event_percpu+0x115/0x430
[    9.663346]  handle_irq_event+0x59/0xc0
[    9.663349]  handle_simple_irq+0xdf/0x100
	...
[    9.663654] Allocated by task 81:
[    9.663666]  tpm_ibmvtpm_probe+0xd3/0x7c0 [ibmvtpm]
	...
[    9.663684] Freed by task 81:
[    9.663695]  tpm_ibmvtpm_probe+0x4ef/0x7c0 [ibmvtpm]
	...
[    9.663708] The buggy address belongs to the object at ffff88800bb88800
[    9.663708]  which belongs to the cache kmalloc-512 of size 512
---
 drivers/char/tpm/tpm_ibmvtpm.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
index 51c7e2add3d2..4ed49be5ad70 100644
--- a/drivers/char/tpm/tpm_ibmvtpm.c
+++ b/drivers/char/tpm/tpm_ibmvtpm.c
@@ -655,7 +655,7 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	rc = vio_enable_interrupts(vio_dev);
 	if (rc) {
 		dev_err(dev, "Error %d enabling interrupts\n", rc);
-		goto init_irq_cleanup;
+		goto free_irq_cleanup;
 	}
 
 	init_waitqueue_head(&ibmvtpm->wq);
@@ -668,29 +668,35 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 
 	rc = ibmvtpm_crq_send_init(ibmvtpm);
 	if (rc)
-		goto init_irq_cleanup;
+		goto free_irq_cleanup;
 
 	rc = ibmvtpm_crq_get_version(ibmvtpm);
 	if (rc)
-		goto init_irq_cleanup;
+		goto free_irq_cleanup;
 
 	rc = ibmvtpm_crq_get_rtce_size(ibmvtpm);
 	if (rc)
-		goto init_irq_cleanup;
+		goto free_irq_cleanup;
 
 	if (!wait_event_timeout(ibmvtpm->crq_queue.wq,
 				ibmvtpm->rtce_buf != NULL,
 				HZ)) {
 		rc = -ENODEV;
 		dev_err(dev, "CRQ response timed out\n");
-		goto init_irq_cleanup;
+		goto free_irq_cleanup;
 	}
 
 
 	if (!strcmp(id->compat, "IBM,vtpm20"))
 		chip->flags |= TPM_CHIP_FLAG_TPM2;
 
-	return tpm_chip_register(chip);
+	rc = tpm_chip_register(chip);
+	if (rc)
+		goto free_irq_cleanup;
+
+	return 0;
+free_irq_cleanup:
+	free_irq(vio_dev->irq, ibmvtpm);
 init_irq_cleanup:
 	do {
 		rc1 = plpar_hcall_norets(H_FREE_CRQ, vio_dev->unit_address);
@@ -700,6 +706,11 @@ reg_crq_cleanup:
 			 DMA_BIDIRECTIONAL);
 cleanup:
 	if (ibmvtpm) {
+		if (ibmvtpm->rtce_buf) {
+			dma_unmap_single(dev, ibmvtpm->rtce_dma_handle,
+					 ibmvtpm->rtce_size, DMA_BIDIRECTIONAL);
+			kfree(ibmvtpm->rtce_buf);
+		}
 		if (crq_q->crq_addr)
 			free_page((unsigned long)crq_q->crq_addr);
 		kfree(ibmvtpm);
-- 
2.43.0

