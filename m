Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668389;
	b=3FFRvHfiHb6LmRTqgOFbFGi30L4ZW9rZNgOGrlqZNJkQlQl7sK6JMz9Lse15I2zsNTh6
	 FMcyK/0PK8U2Pr1faI4DmSXGP1TXgS81suMuBkhf1dQUSL/doXACQZAKr1fxQhnDC9cFT
	 PBAfuqAN6bU/g6eqBOIJ67EjiIsC3LUUee8Qm6TmBMnXItPZdfvujppoh9eI+8aQQp6Or
	 X6mMccYgR0zYqR2kv1NSWepaXZ+MMBh4jX9BfguFkC888+IXdfYvU8eu+t7T8rSwuMGbt
	 BiKBmf9s5AMC1bpF3YB8s1vpZUrsLfDnz5tvQSpqfpsZ5/v0kaEtgiBoz2m1YKWb5lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bachpKpsTlZRp71G3xudYlZ6CQqTCvd9+08XqA89bFM=;
	b=Kr1OKS2K3GMnos14655lmy5U6Gj6KbdTbVORHsQA20s/bPZ9IcD/fgYpE9wpK24CCYqf
	 b9JDj7UQUy4ar0pyBxSOuXgnyTaNOv0+aMbTeo9WGOjk3XleHbnRyocHCYR3/0XIZyA+h
	 gl6ZMtyaAr0NweSuDLcvzy+g+ZQxsLH5KhZh7hgT2FC59/hmuHI9/OsY+bZivmXYA9ajY
	 pqB9JxwKH4pl/zT9T8ob4dQLUvv/mcJOGlBu9t+Km5ZrFZVYMxAKQkaXVJzo/ReE1tD45
	 rYKzF3IX6taA2AHmE1kvFp1n7qxnEy20lazJP6kIiqPkv34yg6/6nw+XjvUFDYK1G4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=laIVeQ14;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE89B606A331
	for <linux-integrity@vger.kernel.org>; Sat, 19 Dec 2026 08:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE89B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=laIVeQ14
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f547c20a19so20737655ad.0
        for <linux-integrity@vger.kernel.org>; Sat, 19 Dec 2026 00:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668388; x=1798273188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bachpKpsTlZRp71G3xudYlZ6CQqTCvd9+08XqA89bFM=;
        b=laIVeQ14xCU7l0jsdgI9WwS6/QiYVVQtFQeg53GrqZdTFXpY+NaQhCb8Pa8WNBiAZ6
         1mDVCeMj62e93Qplu1bdRDd2HfxOOwk1WTWTLF28PnrWLADmD3t5WHy6Ee4AwO0mVAJw
         ShQs2dZA71oU56pbx9aSXGeseTk56HvxTblRHOvQZ/DghicW+2lyaOHrs4OPLFkl07li
         S58hKC+5GJUyww7unwg9MuFcJCN7cUe9AiBcJ8xstL2zba49Bzm7+MAJiBDCoUUtin7R
         3pu8E9euL/WCFF8RD4LkGM4hcmnKKYRPXZKdEzfLcretpCkfAW2D1f2H/wQXY1sPIr3g
         i0jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668388; x=1798273188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bachpKpsTlZRp71G3xudYlZ6CQqTCvd9+08XqA89bFM=;
        b=0pklUEfD2+/n8SfbGuzvMCUhlgM1HNvg/9u4JqkMjVhTG7toKh3/QICa7Ee3qykSoN
         IKfzjtSPpBOmJJWWMqjRbcg4M4k99asip4izs286FaVZcqXP79fBJGujIL1FCpOxUxaw
         145P0AiU+9R+2kT37fBWJUG/8mLvtt+TeHBTdTrwbfXilcR8pnctVcQnPIW3mVAJdT8B
         Dc9jvHYevHGRIGG6bQ6wPI3rv2DFlY5jdjDAIW7BOWVX8g94MQC0/7oMowzEdaRvnB7G
         fzj7UVDgAs/87mqIBQ6x7Z/3bjucJHSh2JOCvCxA2llVAbmp1LJWgc06xjYPrpC/BmLP
         smKA==
X-Forwarded-Encrypted: i=1; AL+hErGm2d0ZSW83lmgV6t9dlJ7KY3ShPSRDlv+v7VInWYtb5cDdi3gG9xPknSlTskIPS/T/MDx38bcG1d83BsJouh8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk1L2JDjwPFamgeu7DQxwIdz6JlcveLWMPR+V+xyAWcJ5LOoNw
	c7MmdLOYffh1U3sBU57rWATUtJVYoWi2GCZKGx5KGcd3bH/jSjqXDOgX
X-Gm-Gg: AZFdTZfx5VTS17On79w5Q3a4x42Eo4L3LpRg0u2NheQXPdXF2xBxQ4OBvKvXnb6FEKk
	xRMlV7JYZzuTxPQzb2WEUGLWKj8yPucfqnFhlWuzZgaWgEI/V+DCXGiD4bB3V4GuX9I3Vfeo200
	/anfHO1Iu0gHOFpjPljyj0L/JwONFt4zkmvpizYERK53cVEAEn2J1Pa3Z+OZ3RB72ITGYa+r3jM
	0SrxbalTOtIA3klo9wH8vYaSbkEEjvrLIh7+IcqvjjEBtYkLS9G+ufWTmr9dLOsL+rykI9Z4ZIY
	F3fypImysEsofqGB1Gxy0RiXrR79Xwx8rOcKmRp6cPhMcWMFJzIgdcAXYwgH5dMnRtb5kMONBxT
	2gedxRbu+WIkmBQmIHJpXsKSel+t0GiZYP/MrBtGUCA/wrm5Eh7hfdYbXxS/i9k1fcFsv+8gSM8
	8f1ZD8gxM7EEqGlgDCMWuWquEAy1atsnBZB28ni3Jy3dZoKj/tss1LzYiB8JuLJEshoLUrYRrUr
	1mMx3j8yJVVA64CHbDV1LTst7ZVbFdCkPZI1MMYTbpYD0o8aGkcujY8SYteR+9PGtpfgpHaW4Dr
	NskjniK0/Jhn3JazYmS2TtUDHN2Dr3RoN/x0lqmLNsil6LJ5O2lUr7jteos=
X-Received: by 2002:a17:903:3d05:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f590dc57a1mr8162255ad.46.1797668388221;
        Sat, 19 Dec 2026 00:19:48 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212a6dsm6934095ad.16.2026.12.19.00.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:19:47 -0800 (PST)
From: l1za0.sec@gmail.com
To: peterhuewe@gmx.de,
	jarkko@kernel.org
Cc: jgg@ziepe.ca,
	ae878000@gmail.com,
	mhun512@gmail.com,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] tpm: nuvoton: balance IRQ disable after a raced interrupt
Date: Sat, 19 Dec 2026 16:19:37 +0800
Message-Id: <20261219081937.720847-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

An interrupt can arrive after the wait expires but before disable_irq().
The handler also disables the IRQ, leaving its disable depth at two.
After synchronizing with the handler, detect this race and balance the
extra disable so future commands can enable interrupts.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 705c4ed06433 ("tpm: tpm_i2c_nuvoton: disable IRQ on wait timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
diff --git a/drivers/char/tpm/tpm_i2c_nuvoton.c b/drivers/char/tpm/tpm_i2c_nuvoton.c
--- a/drivers/char/tpm/tpm_i2c_nuvoton.c
+++ b/drivers/char/tpm/tpm_i2c_nuvoton.c
@@ -184,6 +184,10 @@
 			return 0;
 
 		disable_irq(priv->irq);
+		if (priv->intrs != cur_intrs) {
+			enable_irq(priv->irq);
+			return 0;
+		}
 		if (rc < 0)
 			return rc;
 	} else {

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
