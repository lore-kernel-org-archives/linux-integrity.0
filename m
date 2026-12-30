Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632596;
	b=Cd1AL+nsnhfpEz3OMpBtb0NTBG97Z8fEiZeifW/G/XL42yUUmJSBa2bVestkIH/+V7E6
	 53LP95eFuhTNIZqFnitNVv8O+7U7KIdFv5O0LzD3weg1BR8XIHaIaw9YZevC46ErY8jC9
	 sOeIr/zdeR8G4gbhFOODgjsJDt0ABHOrZKl9OOhuFoH7EKNDBM6HfkKpYjFUjVHUKsyub
	 +N0RTJYWEWPy0RPmY5B7nqWdMQTPSb+n5i1TYdKKm6932JPVdtRDcWhXNAd3wQJ378qnP
	 MKepQ0YkffMwnV0IoWiBQgUhElAHtzRJkicgTnDRivEFs5oFpAnR+UWAT1lMYtY/9Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632596;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=19f3BDBjwXkVNRFD6S1+sMJaMifErZVQNpeTdT/RtSs=;
	b=yYT9GPzH49SyZzQ/qVYIU7v1BSP1GPxoRmOMIweQzqlrXzVVe7QrgNFHgOpWlvqkHS24
	 mz82QRUNSCUkDlXshx9Pv6tqE8eBHbix9rl7nVS/rMaqVGJXwER6LGfv3Ro/XG8oT1sPn
	 rg6LQHcAW0FXnerP5G4dq5AEcEXooT3ZF8ZMzSNoZ9SJ3yonRGwj97CNkmFh4IS1nB9v3
	 SJfiAqx05ol8v3izEnDPvL/NKF/eFQE9G5xneQIjpYPx47Vg7yvMHF4G++JbVK32C1n2j
	 fXcAVTT27V6+V5LZO8PzXdpIp3kgQI/G9khoMMg5+NvgyZaUFdn4Hxu97zaB3kax8Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=anonq3Xp;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2621606A31F;
	Wed, 30 Dec 2026 12:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2621606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=anonq3Xp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=19
	f3BDBjwXkVNRFD6S1+sMJaMifErZVQNpeTdT/RtSs=; b=anonq3Xp8b6x0pv6yW
	ka1SWRQn8HWPVE3nUNdc1c8RJCYBtPtK2fCqnSPfyVU4bQj7U/MMVAH0qwIYJFvn
	b/4BxWejiV1jWkkrI/lWD0qjHpPl5UDh6U8KUbY3VtTDV47cXGXYJ1YHU3KqKTYM
	btQUcZkiWe6knKKCVWpEL2cwY=
Received: from ubuntu.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCHpiT18zRrNikJPA--.60459S4;
	Wed, 30 Dec 2026 20:07:29 +0800 (CST)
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
Subject: [PATCH v2] tpm: ibmvtpm: Fix IRQ and resource leaks on probe failure
Date: Wed, 30 Dec 2026 20:07:15 +0800
Message-ID: <20261230120715.1005297-1-make_ruc2021@163.com>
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
X-CM-TRANSID:PigvCgCHpiT18zRrNikJPA--.60459S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF1kXr45ZF1Duw4fGw18AFb_yoW5Ar4kpF
	4vgF90yrW0qanYgrsIq3WkuF1xGFWIgrW0krW2kwnrZFn0kr4F9r18Ary2vF4UJrWkCF4k
	W39YvF4fuFyDuF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi8hLrUUUUU=
X-CM-SenderInfo: 5pdnvshuxfjiisr6il2tof0z/xtbC1AElMGs09AGbowAA3S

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

Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
Cc: stable@vger.kernel.org
Signed-off-by: Ma Ke <make_ruc2021@163.com>
---
Changes in v2:
- Drop the last sentence as suggested by Jarkko.
---
 drivers/char/tpm/tpm_ibmvtpm.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
index 98e0fea94b59..f0b6d573d5f3 100644
--- a/drivers/char/tpm/tpm_ibmvtpm.c
+++ b/drivers/char/tpm/tpm_ibmvtpm.c
@@ -662,7 +662,7 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	rc = vio_enable_interrupts(vio_dev);
 	if (rc) {
 		dev_err(dev, "Error %d enabling interrupts\n", rc);
-		goto init_irq_cleanup;
+		goto free_irq_cleanup;
 	}
 
 	init_waitqueue_head(&ibmvtpm->wq);
@@ -675,15 +675,15 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 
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
@@ -697,7 +697,14 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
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
@@ -707,6 +714,11 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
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

