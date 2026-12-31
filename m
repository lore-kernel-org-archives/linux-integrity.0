Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749034;
	b=iCnbAJ+YAq/Y3BQqnrAou4egB58TQe6R+iEv37+TApYtTZtkpdPpEnNjDReg91YjtJON
	 qY+k5laRrtsT9KXXar+uce/1oLj6KWhXZw7mmtzAO4lbm7WMNmv9mDbsEVNJt/qAn0mlT
	 PlF6mDTc/+pEeppOeYju37YmqgvCaJB62q6nEUQWFfot2tkRkT3/d/ShKwQYca2MXnJLB
	 cwDOjKYBTpq8wTC8L28EizbXUhGYnIDttyMFXz7cjq5i7mn0P24ViC7lSMoSHGZslZHWS
	 HvIRBZnJ+d9/1fzS9Gy0Y40yW1AhSRsN7j+1BgpnWJ26u24WwhhupSKo2RYVe+Ui27Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IVgRw1dYiWFt/vGhBl/a0LwYhY9p8YZhNsWPCrIcnY8=;
	b=AF+fQKpxLcN0KE/EzbHGJ3RuLUwbHIOdnTlMKLOiX3iRDGOVIf3lcHWvzkSEFrrf1cdi
	 VT2kGFcdBhQ1ThE8z+J7gxfq3bOLMHvPCqT8RkXeHOHY5MffURf5R2M0zzrefWgIu7BV0
	 tbijJxK2kZ8YxT+2ZBwE5iOVqXF2rXSGh0Kdn/3ay289bvXiO8QXfakgTbzXil8EnwDoC
	 yMXuD3y9iP5x6K0IEsR6uIvTP1Enn32ey9r6LHKLYcCKl7b7jPXl5yjIuj7ITwal/AZBN
	 PM16L6b2ievF63jfM+Gl0SQ6U1mx8xBcSWFlwFKFFAyz2f4iMCYfcI1kSl+oWHbTTqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFjYEeZH;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED16606A683
	for <linux-integrity@vger.kernel.org>; Thu, 31 Dec 2026 20:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED16606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFjYEeZH
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso4353214a12.0
        for <linux-integrity@vger.kernel.org>; Thu, 31 Dec 2026 12:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749033; x=1799353833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVgRw1dYiWFt/vGhBl/a0LwYhY9p8YZhNsWPCrIcnY8=;
        b=qFjYEeZHQCWuYaqrz60uL6liV7uTdqA7UP+DBGWARIW2OKRn17TKv35kPU5Sw77jB+
         EMediBhXnMmeFtqoEESpebfv+ago6mDfEz32v12hHGuFcWyI2RlJ+1EvsAAVYGiS83vw
         X21+jVDIhA7aKKriWJHgaXBYXdTcEtwUQ2yf3QInrEltfhNEvv6A3jOC6V1pjF26gwHx
         jWPA4bffZCILkQt/O6IQGnUGUAqY3zLA8z6e2MthL0jZkEe4XGGdgjLZydMJjm2KOSdp
         /ciH/WtO6RvUL5FG3z7VPQ0RvYFRrOEKvgzS9lDw/cIsjMOyhN7W5GA5c5zQaNHYhRVw
         AYUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749033; x=1799353833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVgRw1dYiWFt/vGhBl/a0LwYhY9p8YZhNsWPCrIcnY8=;
        b=0secTqAoy8TXHn+nJq9BNJMpcUJLHIlnX0IrelHTonadNgY5SBaROXF+yULZ9jVWwk
         tkQOd4Y+NAG//yrbOwEGXT1zMPJdg4vXJPS8GarV3A80IYGyDe+ebLrMRLy1tptaVh7R
         xRupghrE4JcCsX/IvXRCzTHFPgR+mPCuVvk0TUVdD+whzUSFJLjeMFs9CqiP6MFGjwim
         iOVx9dj9pflGk/vijc7zqKoKzqyPlnHDt/JbWNi4EEZprtBX+dNQys5SSR9F/aL504nQ
         2PNTvD8FWinw5RTFVo1nmEHErF8KfOvhyU9AgVCj7umBXTFQnffQVpbB3c193Ec/CoD8
         zjVg==
X-Forwarded-Encrypted: i=1; AL+hErH2Seks3B6mg2togavWQwUCDAcXTlFOFp9WT6ONSZXWsxSRxkv62vJ6rQZm8quV/73FCcV5OeHwV8w3IN7G4oI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrvo2P27/y1TFC2r0X8A4+xG92ZNuSWz/vVNMRI6i8lGi44/kP
	17p8Tp+/G5yvY1XHdCbdFouvoXCLdi6KBo6DrAcjOGqte5oZCZG//IrJ
X-Gm-Gg: AZFdTZcpUGXWEI/BlYFUeA5jgbluTMMlsUh4Apq8VNrJ5q3uaeIRlVUXwY9gKuyzpNR
	rqPFDn4zFrgJ4giE5qu1hxLwOGqulkUl+8LSs5g/LeQvLYAhnxwGcLmO1NEyLYoieiHabDH7PA+
	Nl4ei/YjuXBio3CsS9jhnejkL30udGS8vC3IVqfQ/Y1xr8/UcgsCsUvaFIECbms+waiOSjqVI3h
	idQo9cjt7PCBkc91q8mPam8hAqoVozt6ba/tnSMd76lgWt6IfiJXzlJtodjfAVo2efGEBI3H+SV
	yOSnFvuFUIbr5QM9MXll7ULos8xRUQ+zcw82MohPucN4dwkCQUx7rKSUVFXrh5WG0p/xMLp3TuJ
	4OlgF/rbehC4qPB+081lMJbh4HEnKL4O6NvZfI62Yw2IhJ5CgaRPB408qL/Hl+9uZo8NYT1NMwl
	P2gRUrhuNK6iPHzC9Ea5CFPVpFKtpDAuQM7byLRJvH6GORI7HwZ3SV7LPMHJOUZrGjjT/Tj7gFI
	JsNWlSX2sxqY7zLZjlFYEGSICeQdYpnQbPsS3WqwYi0rJeeSWtrGW1WEkSpnD5F163rUiZCeBb7
	IPyPvCCAGmHdrPenYGFpjbRqrn0/hr7ZB2mI
X-Received: by 2002:a17:90a:ec87:b0:3bb:e710:32f9 with SMTP id 98e67ed59e1d1-3bbe710343dmr20238711a91.27.1798749032783;
        Thu, 31 Dec 2026 12:30:32 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm16769313a91.7.2026.12.31.12.30.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:32 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	linux-integrity@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] tpm_tis_core: free the IRQ before flushing free_irq_work
Date: Fri,  1 Jan 2027 04:30:27 +0800
Message-ID: <20261231203027.3227386-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

tpm_tis_remove() flushes priv->free_irq_work but leaves the shared IRQ
registered until devres teardown.  An IRQ arriving after the flush can
schedule free_irq_work again, and the work item then runs after the
caller has freed priv/chip, dereferencing freed memory.

Free the IRQ with devm_free_irq() before flushing the work item so no new
work can be scheduled.

Fixes: 481c2d14627d ("tpm,tpm_tis: Disable interrupts after 1000 unhandled IRQs")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/char/tpm/tpm_tis_core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/char/tpm/tpm_tis_core.c b/drivers/char/tpm/tpm_tis_core.c
index 143ef16..43d64a6 100644
--- a/drivers/char/tpm/tpm_tis_core.c
+++ b/drivers/char/tpm/tpm_tis_core.c
@@ -1047,6 +1047,10 @@ void tpm_tis_remove(struct tpm_chip *chip)
 		interrupt = 0;
 
 	tpm_tis_write32(priv, reg, ~TPM_GLOBAL_INT_ENABLE & interrupt);
+	if (priv->irq) {
+		devm_free_irq(chip->dev.parent, priv->irq, chip);
+		priv->irq = 0;
+	}
 	if (priv->free_irq_work.func)
 		flush_work(&priv->free_irq_work);
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

