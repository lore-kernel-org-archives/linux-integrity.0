Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655616;
	b=OijdWL9rFrIEW4W9x0o/qnLsbml6xagufROPZ2xB9W3wySajk9sw/on6APVuOBDieOe/
	 cQaFbORLKK2b1anzPYD6Fi7srrxEOdDY9FPl0LDs7hysjEyd6xm8nOFsEFkJ5p9gXPro4
	 BwpLsH/n7rjlFoFpc7oS8KxOrohhos2K/9OY9S8RjlCnMUASoGj7WvKBnqkLP3MOzYcwM
	 zP7PgFyY+b3KvXTT6jx4bAQ/7lNaTc59andKJXlcLvnZEL50WFMj7ZAWP6GACYA7fhd38
	 AaGyA8CvzN211Z8dunc5PozxJ7DbkYmrUzegMV2/ySAHisM8w5f424egeaiN5nqI5CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LgltFQ8fWBCNsDTnvqOJkvjZrfuYstRMLgZ9+2S5V5k=;
	b=Qv7I/RqAkOBeaY4bzTPFTFA+M1pnKWuRkKBawPJongRZ2DZ+QeuPMkyAerDGn1wTSWZC
	 l2XCwg4oq8eLdU67MqaVkPANadcD6Pm1stBS6XhJclTv45VIqwGKnr/d/H10GAXn4AXFf
	 2pUygUm8Z6MvH2yRMQeUU3AL70m9J5DoyM+Po4MsnLSxSMxONCPehGTUVUI4yNiBh4oQF
	 6PGhT4RMwhyciCYxvBIu1TZKIkDfeb739qIsHUpMmzypcWLpi/AIRwO/hwA8mqWbeK3Ii
	 moDPfb23H98K+TlxfoiCbYzvfP/71QhUEg1cP+J847CKPDx36xWRh/vCIAdKMZM9nKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYAZl0CJ;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DFFC606A32F
	for <linux-integrity@vger.kernel.org>; Sat, 19 Dec 2026 04:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DFFC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYAZl0CJ
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b532dd0fb2so770569a91.0
        for <linux-integrity@vger.kernel.org>; Fri, 18 Dec 2026 20:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655615; x=1798260415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LgltFQ8fWBCNsDTnvqOJkvjZrfuYstRMLgZ9+2S5V5k=;
        b=SYAZl0CJEV/T9K+8+6FUiL40n4RzZduHR/qAvQq3DVn7kl0lrocA65F0oNvSmHb9j9
         YuytvSSW7ln2znWtKiw60KFYDMXeV9hjWFFDnFaPyhbNbXAUQkIRE8c7hwDRV8XsKlod
         /NyD3WSVPcbkjVXPDQWAm7eInH28Lhm/29bvXyo3i7YOfVZmYnyOLgE8alM66wgrka0l
         LESHI3l34GbeJV8vJRlsbOLddqfR8huLd5HK+k9SKZ0kI3Pz4OlhrUSOezYbDvS/MinV
         0MF/uWGFcbLdX5CDs8h3acdOVt7Dr6jy0nES0W6nISFTqQA1ub86D77VM64Uh8K5owgx
         M2EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655615; x=1798260415;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgltFQ8fWBCNsDTnvqOJkvjZrfuYstRMLgZ9+2S5V5k=;
        b=ILxZ7Y7GhbrQkFWvhwqqKwIjFQrhni4Q+Gs4Ys9a3BJNcRYBO9DlkGauerFcV7vyTy
         64t5Cf3kFb3su5tXdLuVBoFBCsEWosnvSZUkrjCn0lBuLU0n3XnS6h1E7UAbrEyhI0iJ
         VH+co8ow9EYLfPdqepYq//t4naL/8fRpgviITsBxGo0bkgEva1YJaMtqVyKXgKOqZsBA
         AcHU9kIkRd9D0wyNlQNd3b2UL2D3vfNRQ5hWuq34yAILMWHlLMQp2UkIzuQs6d6gdIdu
         v6S4IPn5AyXneUQG+ey+9bVTrIe0n4kke+/7oQWYm+YfLXqZpXulGLVJ5hUNwzXpjyZv
         f9Dg==
X-Forwarded-Encrypted: i=1; AL+hErHQro55vuwvmrHktXXqSn7PfBrYSZoa2jK6IlP51a+PzwkfvEqnJ6WCdIS4840/JrVTamZqAokkSVkJ7pGhjl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXnIfBGdt/41adXSauG9Y1L+4GJbrcwnCm00iln3Tb/4qSLwPt
	PCKOOF0wpcfrhvQpxiNCTd8O0QhyUz0dwGBE1aEn+PJto/LPsZywTPMn
X-Gm-Gg: AZFdTZcKymCNMPYHtdyQ/prd9/7CJ4CKae++ancGNR0XnpIxTqONoFrhFBkH1NEcFxH
	4QP0K0x6AfwKgkZx/sfxOGtyAIt1Y5ozGCV2bhq5D5mTEtYawSWMe6LkFHRPd4lYWVQeupPtblA
	8DdPBAndfJzZRQZ0rP5Xjyo/hL305ja9OjKKgh1Li4Ypv8WG4zLOTQxHbvnqnA+o76zA3d6WSVt
	pQRRVxRdQM2EFlHX72oBAmPjskvSlbd0T+TP3Cjj/FshLGn5ksgK6xW6kXX36jKjhhULakKF1r9
	xpI/OSQ6Kwb3X6B8AqysrY6XSCSqHN9lK4krTTtTHnfGUUNM7NUJo/CjV6k6Yk/soIy8tlvRDgs
	HfwAuwmj66rI1WKnsxZXP81yZWrhzsMnoFkfgr0KKbNjmPmIF2+W1SiAFZcF7n4lBrVy3d7ouBT
	5fW1K869eR16vr3LnQf0FVkk3fZWU5UR8256MNW4gu6iJwGXDwaChJn2SVx4kJCBX9NdWlz+byz
	pDZIkvnvmDL9++yKiBNiXDgEmhumy5EJ//czmwmsZUNRBu8SqPpoie9I29EqugsJU5tXiybJU1P
	R/qQndN5GaJItxbqBzcOJt15MTO61QjyukDzADYiUd7ep94ALSkcZEP04MfXvkc7X4GqMnRKPts
	41y+40A==
X-Received: by 2002:a17:90b:1c0a:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b9b35f1895mr635071a91.4.1797655615480;
        Fri, 18 Dec 2026 20:46:55 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c52b78fsm3518435a91.4.2026.12.18.20.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:46:54 -0800 (PST)
From: l1za0.sec@gmail.com
To: peterhuewe@gmx.de,
	jarkko@kernel.org
Cc: jgg@ziepe.ca,
	noodles@meta.com,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] tpm: flush space only for resource-managed commands
Date: Sat, 19 Dec 2026 12:46:43 +0800
Message-Id: <20261219044643.3921444-1-l1za0.sec@gmail.com>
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

A failed command sent through /dev/tpm0 has no resource-managed space.
Flushing the chip work space in that case can invalidate sessions left
there by a previous /dev/tpmrm0 command.

Only flush the work space for a command that used a resource-managed
space.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: e3aaebcbb7c6 ("tpm: Clean up TPM space after command failure")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/char/tpm/tpm-dev-common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/tpm/tpm-dev-common.c b/drivers/char/tpm/tpm-dev-common.c
index ee91f45..5c12a11 100644
--- a/drivers/char/tpm/tpm-dev-common.c
+++ b/drivers/char/tpm/tpm-dev-common.c
@@ -50,7 +50,7 @@ static ssize_t tpm_dev_transmit(struct tpm_chip *chip, struct tpm_space *space,
 
 	if (!ret)
 		ret = tpm2_commit_space(chip, space, buf, &len);
-	else
+	else if (space)
 		tpm2_flush_space(chip);
 
 out_rc:
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
