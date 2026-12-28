Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480185;
	b=y7nOq9osPn3VWw+zzOi2Rh9+JkxcPwc5CRdfxtyunQj1m/zfpEPRTRV1uNIrlf56zFt1
	 wWAaQIHk4bF1mrrgWQpYVvMiKQg2I+nYfF4ZYCcjVeKj/7IVnyRm4USw+gH0FoyzPHrqv
	 pgQj9pX3o7TvyzfTSU433ZXNeYdcm6d4YzC34hQ4ecTpvei+l861N6po+RKBplx8DyyWS
	 yaQTq9IajjLLKOSdFkA0DzOf6eS9DA9SLySVf8R51jHqjLKrrPy9H/yjGEFMILamJXh48
	 XcRVDC8txXWl3ezYPVsPOfohRA4pEqWi6Bwo2S2mvKshOVDP5W2geKP/At7j5W2p5cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eHNEjQ7QqN4U63fbd3JX30Hliz1bM+D7x5gCnnL65Nk=;
	b=S4bryiD6t9yk6WfnZz/9mCJgYm+IFvX0FkKQ2MZ6UQy3figywmP7IxPBLsfTRBdpOKCQ
	 PK28Kyn4XcEpdoIJmeeMnJeYcMC2/QbhpWfkXtqoN3z+38BBNPChcilUfXbK2CSiTAefR
	 jcSj8hefblM0w6aZg6tqUGcNPeTKp/0TrVR11TAua1hZhW9Q4dsc80sjsx/tK0rao3RMP
	 lbOP0gMY81JNZ5yOY/MqJvZNx6ULPzOOQMaBBRbdhJTTK6E5dKHPoYGwIcD7st5bt9fTn
	 InsBMyQMDXxgkkITNhFlpGsAM9QFdRpxfhg7lRvRGRr7qQfdVKbCq58yjSk74f0dVdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOtWzwuR;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE69606A682
	for <linux-integrity@vger.kernel.org>; Mon, 28 Dec 2026 17:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE69606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOtWzwuR
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3163063c88.1
        for <linux-integrity@vger.kernel.org>; Mon, 28 Dec 2026 09:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480184; x=1799084984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eHNEjQ7QqN4U63fbd3JX30Hliz1bM+D7x5gCnnL65Nk=;
        b=aOtWzwuRHg4uTjJzt9+4z58dCMiKaLSx1WU7oD2UisGXag6/m0huIGzpbsqgj1+oEp
         QojGWyjyRTYSvT+k5Hp0Ii9OWtDREuwQEW8T07rNAh1biYh6E9QEWOSJ3/zJjznQ3euT
         j74a0l8G2TLexN686Q4OyRoqikG0KK1elh4Qvj2YcSCmdFBNZC4aSvfboCcMifOg0/aH
         aHkP9ST5gjEo/Ts+4UhsJdeaFnRCNvOQx4uTY54tjkWhICfdzWuLNdo55nc7iMHESXHM
         37Uckwwn2HkT5mefOOb6vDNUU0+fPF/vGOtXqMXRiUKza9w+uBGxg+A1GIn356PfWndz
         AzBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480184; x=1799084984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHNEjQ7QqN4U63fbd3JX30Hliz1bM+D7x5gCnnL65Nk=;
        b=d1QG58AZi7M6BVSZstcTXZG8ln1mfSQasXhBhchxMyt1a/69HBT9LJr9cYGgmdVXb1
         5MOk1bW+wjV9Ygk00POO9tPHPpRLCmPYW5nqXCW8K5rZyqmJ/5+Ls/68d/Qr/YqEeBqB
         HKWKEI5PMUA3DoBXEeiirjYXCgeEZKe8NnqR6FDRmf+b7R3PyZI6s3FkCbBytA7ILkhl
         i/SBmXl/t/h2Yel+Hlu1H81ZGoWtR6WPoU1B3/eM8cFhGwUgYu0itXVlRL4nedRRDoff
         HqCEFJ8Xbhz7rnuYuNUfd/1nA9uKEDK/P6XweMDp8MvZkcqC5ZQVNrx1pkt9JuZVkvwg
         zyTg==
X-Gm-Message-State: AB4q+uHlAE1sSmLh/8Kpq9048e3eTAj2sw/7TuaMHSkovrqi6fv6XsvK
	09adKO6QzBm1YWfYZKgJz6c/efQJfN9eYCoPSX6BGI7nEyDL3PAwluKb
X-Gm-Gg: AZFdTZeQP+pEWlZiDoiqIvyeF7N2lbbJ9XXrHCppPVQvZOz2ySf6GbPv2H1GAW0xLf1
	NQ+7HJ4s4lew1z/nvo55CM5nOpn9IEyB8NsEQipX7Xz1q6b1CxNXh06wq5Sj1KbiQsP6KcNUrVj
	abZpgYJZE6Ed8Q/UmOdXM0Vky1kt9dfrTPKaDrwse8bwULa9GgPBsPqIIFeSvMy3Yz1VbeNgFAE
	hofi0iUAUqefJI7IlPS1B2fltrEPU8crySIX6UCqXszSfcgtRcEIHFG72juS2pcofcEf3ndIcDd
	aIi+WlwhrLjoaRcjjDb5jtXfCoku6nhoVBYKC7b5AJhHs+jEQ65RVBrKVwXk1b6nDS+mapgdoXJ
	MnQLCKozrQhMLxMHvZi1rzxUsEzcWwk1XsV+tv8Lv4cCzP4JJGCwuALoNWV/eAxPQuDpU+syh35
	CQK4hbs5P+aXvVRWsPYP3JFEJcv/gFruAkAfN+DgLdWtkSniM2PP24cs0vaqbt/k+AkqK/8bO0l
	gNgIN9IeGrqELR9f8u5Z14uGtenL8gvp0WtzjlxGW1YvzvPRzevBj/djmHC0apimaNhpCiEA6GS
	KBlivAyFjk49ZbQCL+EMagV+eRFAAGD0uGEfj4t4rhbT2ATuo4Lzs7znKTIFiI+eb40WgwPLVop
	oSeFG+Ohc9LPeI4FIiBlvtnQ=
X-Received: by 2002:a05:701b:2714:b0:1c8:2165:2c97 with SMTP id a92af1059eb24-1c9b7f9cd1bmr23728202c88.13.1798480183980;
        Mon, 28 Dec 2026 09:49:43 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm82100706c88.3.2026.12.28.09.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:49:43 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linux-integrity@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	co+f1852cd9e7afa305@bugs.sh,
	stable@vger.kernel.org,
	Weiming Shi <bestswngs@gmail.com>
Subject: [PATCH v2] tpm: ibmvtpm: Initialize waitqueue before enabling CRQ interrupts
Date: Mon, 28 Dec 2026 09:49:13 -0800
Message-ID: <20261228174911.1571684-3-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

tpm_ibmvtpm_probe() registers the CRQ, installs ibmvtpm_interrupt(), and
calls vio_enable_interrupts() before initializing ibmvtpm->wq. A
VTPM_TPM_COMMAND_RES entry arriving in that window (such as a stale
completion after ibmvtpm_reset_crq() re-registers the queue across
kexec) makes ibmvtpm_crq_process() wake the zeroed waitqueue:

  BUG: Kernel NULL pointer dereference on read at 0x00000000
  Oops: Kernel access of bad area, sig: 11 [#1]
  NIP: __wake_up (kernel/sched/wait.c:106 kernel/sched/wait.c:132 kernel/sched/wait.c:153)
  Call Trace:
   ibmvtpm_interrupt (drivers/char/tpm/tpm_ibmvtpm.c:551 drivers/char/tpm/tpm_ibmvtpm.c:579)

Initialize ibmvtpm->wq and crq_q->index alongside crq_q->wq before
registering the CRQ, which also avoids resetting crq_q->index after an
early interrupt advances it.

This change was developed with assistance from an LLM.

Fixes: 132f76294744 ("drivers/char/tpm: Add new device driver to support IBM vTPM")
Fixes: b56665027008 ("drivers/char/tpm: remove tasklet and cleanup")
Cc: stable@vger.kernel.org
Reported-by: <co+f1852cd9e7afa305@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
Changes in v2:
- Trim the backtrace in the commit message down to ibmvtpm_interrupt()
  as suggested by Jarkko.

v1: https://lore.kernel.org/r/20261217184504.3315792-3-bestswngs@gmail.com

 drivers/char/tpm/tpm_ibmvtpm.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/char/tpm/tpm_ibmvtpm.c b/drivers/char/tpm/tpm_ibmvtpm.c
index 51c7e2add3d2..08efc48a5a5c 100644
--- a/drivers/char/tpm/tpm_ibmvtpm.c
+++ b/drivers/char/tpm/tpm_ibmvtpm.c
@@ -625,7 +625,9 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 	}
 
 	crq_q->num_entry = CRQ_RES_BUF_SIZE / sizeof(*crq_q->crq_addr);
+	crq_q->index = 0;
 	init_waitqueue_head(&crq_q->wq);
+	init_waitqueue_head(&ibmvtpm->wq);
 	ibmvtpm->crq_dma_handle = dma_map_single(dev, crq_q->crq_addr,
 						 CRQ_RES_BUF_SIZE,
 						 DMA_BIDIRECTIONAL);
@@ -658,10 +660,6 @@ static int tpm_ibmvtpm_probe(struct vio_dev *vio_dev,
 		goto init_irq_cleanup;
 	}
 
-	init_waitqueue_head(&ibmvtpm->wq);
-
-	crq_q->index = 0;
-
 	dev_set_drvdata(&chip->dev, ibmvtpm);
 
 	spin_lock_init(&ibmvtpm->rtce_lock);

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

