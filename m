Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087247;
	b=21FC7XNnHax2cD/y2gYly5UAGTfSeYbrtjjxlea4JAwhG1ushOTP0MdzAg4smrkL4sTZ
	 cOAxregKnvhs+AUkhRt9QjN+sK87ADCCt+WzCdDqv9uY2K5rzuazYxHbC+sAZpdRxlJM9
	 UGWCcZA65pbrISPu+xClvlYjBTJvRiUMmowwo3MsgCHHXrQuLARDdBtaXlbbB1j/VDPSu
	 cEEUhIvGdA82l8DfRvspMORFWvOWo3WvZZ4ewbt3X9H/2gC0Zh0mImOJhbPWvD6ijTF6h
	 zWoYyRNuCn8J3sJ1BqEZG7OFit8Z347G9ptyz3x6gNzY6QTYTWJnG6ffmyKaOzOkJuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087247;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5csSmL+WG92MZMul/D6R5vWozRnuBSA0R9bWZzAafQk=;
	b=z0ipKEQpKvYEzc8Nlut+YkcI5KcpZTkUhWvM0DPQYOKTEYVDZ39OkwfG6s5jbdyssJ/w
	 2BhtvV+G3eeABBXDy2qX2WWCNlZxmrxXPda+lGqxaW/CYHw9D3oF86i03QL4pJkKi0GJb
	 W1TctJtETe5uDkBgrD6AMevQE0bw+favgc5giNeSsioyO1OYdOB68ecW+M4TLsRknUYBf
	 iyYpnk5VV49AOUzyTRRkQ9zJxx+XpX9DV51EKkRj5nrAP6ehv6YGLPDJB4bsMz0CVheBR
	 HGN+Ij7L3ipfkISjAPMHrKa+VJY3cgj3CSaP4Gsl+NL/vb+GzK8xkMa+MIi2ZavB6Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eREjrlO0;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4AF606A31A;
	Thu, 24 Dec 2026 04:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F4AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eREjrlO0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5c
	sSmL+WG92MZMul/D6R5vWozRnuBSA0R9bWZzAafQk=; b=eREjrlO0v4ux9tQ5I7
	5VIU8BpNnRRh9fgiVqlqjnSfewTcdqz2C0belTeHF0pqMW+ZUbI1Xw3VVsCOWtoq
	lmfFB/cmy5J42k6A1Lp+DScdYpXgu/EZziU6NzwgYtYiY6I8vqe3PF1BWhYfiJPv
	LtDjwKhwfST2E8D02r9q6j/3o=
Received: from ubuntu.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnT6TUoSxrxuQmRQ--.54261S4;
	Thu, 24 Dec 2026 12:38:51 +0800 (CST)
From: Ma Ke <make_ruc2021@163.com>
To: maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	peterhuewe@gmx.de,
	jarkko@kernel.org,
	jgg@ziepe.ca,
	stefanb@linux.vnet.ibm.com,
	jason.gunthorpe@obsidianresearch.com
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-integrity@vger.kernel.org,
	akpm@linux-foundation.org,
	Ma Ke <make_ruc2021@163.com>,
	stable@vger.kernel.org
Subject: [PATCH] tpm: ibmvtpm: Fix IRQ and resource leaks on probe failure
Date: Thu, 24 Dec 2026 12:38:42 +0800
Message-ID: <20261224043843.2826441-1-make_ruc2021@163.com>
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
X-CM-TRANSID:_____wDnT6TUoSxrxuQmRQ--.54261S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF1kXr45ZryfCr4UAryrJFb_yoW5Ww15pF
	4vgF98ArW0qwsYgrsIq3WkuF1xGFy8Kr40krZ2kwnrZrn0kF4Y9r18Ary2vF4UJrW8CF4k
	W39YvF4fuFyDuF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_D737UUUUU=
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC9RuEj2ssoduFPAAA3h

tpm_ibmvtpm_probe() requests the VIO IRQ and stores ibmvtpm as the
handler cookie. If probe fails after request_irq(), the error path
jumps to init_irq_cleanup. This happens in vio_enable_interrupts(),
the CRQ init/version/RTCE-size commands, or the CRQ response timeout.
The cleanup frees CRQ memory and kfree()s ibmvtpm. It does not call
free_irq(). The IRQ handler can then run with a dangling pointer.
This causes a use-after-free. A failed tpm_chip_register() also
returns without running any cleanup.

Route all post-request_irq failures through a new label. This includes
tpm_chip_register() failure. The new label calls free_irq() before
releasing the CRQ, DMA mapping, RTCE buffer and ibmvtpm. Keep the
request_irq() failure path free of free_irq().

Found by code review.

Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
 drivers/char/tpm/tpm_ibmvtpm.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
index 51c7e2add3d2..389a93be758a 100644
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
@@ -668,15 +668,15 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 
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
@@ -690,7 +690,14 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	if (!strcmp(id->compat, "IBM,vtpm20"))
 		chip->flags |= TPM_CHIP_FLAG_TPM2;
 
-	return tpm_chip_register(chip);
+	rc = tpm_chip_register(chip);
+	if (rc)
+		goto free_irq_cleanup;
+
+	return 0;
+
+free_irq_cleanup:
+	free_irq(vio_dev->irq, ibmvtpm);
 init_irq_cleanup:
 	do {
 		rc1 = plpar_hcall_norets(H_FREE_CRQ, vio_dev->unit_address);
@@ -700,6 +707,11 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 			 DMA_BIDIRECTIONAL);
 cleanup:
 	if (ibmvtpm) {
+		if (ibmvtpm->rtce_buf) {
+			dma_unmap_single(dev, ibmvtpm->rtce_dma_handle,
+					ibmvtpm->rtce_size, DMA_BIDIRECTIONAL);
+			kfree(ibmvtpm->rtce_buf);
+		}
 		if (crq_q->crq_addr)
 			free_page((unsigned long)crq_q->crq_addr);
 		kfree(ibmvtpm);
-- 
2.43.0

