Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797130973;
	b=bxT3Bp9Hq03OIt6D1sNK/8P8Jwe/HxUmC9iBUrLL/95AtmdWZBEP0edr8tKhJS8pykIw
	 dUMXOzNDfPE4ib5hwk4rBOHfyegwv6+cFBEj63DXJxue/3z88/2BV83FvoyFKHif8H+97
	 rqpNht7wFBTjJ9x5aBTBNAqHlPcbrbZJi8ppt7jmCN2g40iex0J3VRRd9iFAeaAvrYFWc
	 MNUjVmfVvGkplJU+xmWUKOFdMt0/mnbjq52sI+3jyHuvC16K2N+LIean/BnG6u1Ce3KwU
	 94jVWCf0LGzHe5PHYqC+sTWnKo8vPFYY5RVIeJ4RQ1otz5SRNnEcjozC5kpddSeE7jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797130973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tmz6jnGhNf4a5bdmqHgheMmE9TILam2qLjW/p2Igp1Y=;
	b=C5TKRunkQRtCNyUkY7R79xuRMj4Er967gM6XqZ65gdptLiQrJH9ym897UWofqCJC4Lx8
	 1uYmSZAXMZC038LVLh6ML+iy2/iJajDERqtDm0GCslzjPlFGeZ3bGRwH2d1SNlzza41TO
	 CbQ6my4BBl05P3JrbGQFvG8K0H+mjnmJ+Q/bOpGk6ppyBI5Lxh9JRlIC+1aknC20ASWXh
	 GJHCmGIfF6tlsZnQm3Kfz8qBKVlXQWHpbJ7sbm21XgCMZua6/igaZFXw7HkD/6lzj6PEd
	 F8rzAeb0s4+3HTgHWRqHbOQTGWfVSniAfxyJvHmdGg8t7LVqBp3wKNqV/AhBcw5DRzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6aiRmdj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4E5BC606A31D
	for <linux-integrity@vger.kernel.org>; Sun, 13 Dec 2026 03:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6aiRmdj
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 430AA1F00936;
	Sun, 13 Dec 2026 03:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797130972;
	bh=tmz6jnGhNf4a5bdmqHgheMmE9TILam2qLjW/p2Igp1Y=;
	h=From:To:Cc:Subject:Date;
	b=D6aiRmdj4iAzsG7e7iNJTnynkT+UKVeulblt2257V+y8M8Au9Oi7Q8cABqnAebggg
	 3XxPGVUF86aAqtQU+EI9mw/1b/Stot2sCF0KIYuzSO51IQwK8mfiueN0MP/4u8wZNH
	 oXT5/yhcDKxVp5GNb23kTIvSQr+1KQcnxYdJNX2s98ZELe8kgAxw7xFZuGNBsAVF1z
	 WYvpobMa4zNPQGZS1c7K+C26ESuMxQEHiALF8Nqm/jynE8fL4/biOC0Ss9bR+FVgVj
	 ji7oB0kmWNsNG2dRq4u8E0u8JWHeuV23uBJijD4rToKOqqU/RYEQv9rK75BglCtytf
	 sInEgEZ18bnEw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH] tpm: Copy only modified data in tpm2_save_space()
Date: Sun, 13 Dec 2026 05:00:02 +0200
Message-ID: <20261213030003.428705-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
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

tpm2_prepare_space() and tpm2_commit_space() each copy the entire 16 KiB
context_buf and session_buf.

Load from the per-file buffers in tpm2_load_space(). In tpm2_save_space(),
use the offsets updated by tpm2_save_context() to copy back only the bytes
written to chip->work_space after the both loops succeed.

Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: linux-integrity@vger.kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-space.c | 37 ++++++++++++++++-------------------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 947731e14386..f2454a871917 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -158,7 +158,7 @@ void tpm2_flush_space(struct tpm_chip *chip)
 	tpm2_flush_sessions(chip, space);
 }
 
-static int tpm2_load_space(struct tpm_chip *chip)
+static int tpm2_load_space(struct tpm_chip *chip, const struct tpm_space *src)
 {
 	struct tpm_space *space = &chip->work_space;
 	unsigned int offset;
@@ -175,7 +175,7 @@ static int tpm2_load_space(struct tpm_chip *chip)
 			return -EFAULT;
 		}
 
-		rc = tpm2_load_context(chip, space->context_buf, &offset,
+		rc = tpm2_load_context(chip, src->context_buf, &offset,
 				       &space->context_tbl[i]);
 		if (rc)
 			return rc;
@@ -187,8 +187,7 @@ static int tpm2_load_space(struct tpm_chip *chip)
 		if (!space->session_tbl[i])
 			continue;
 
-		rc = tpm2_load_context(chip, space->session_buf,
-				       &offset, &handle);
+		rc = tpm2_load_context(chip, src->session_buf, &offset, &handle);
 		if (rc == -ENOENT) {
 			/* load failed, just forget session */
 			space->session_tbl[i] = 0;
@@ -293,12 +292,8 @@ int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
 	       sizeof(space->context_tbl));
 	memcpy(&chip->work_space.session_tbl, &space->session_tbl,
 	       sizeof(space->session_tbl));
-	memcpy(chip->work_space.context_buf, space->context_buf,
-	       space->buf_size);
-	memcpy(chip->work_space.session_buf, space->session_buf,
-	       space->buf_size);
 
-	rc = tpm2_load_space(chip);
+	rc = tpm2_load_space(chip, space);
 	if (rc) {
 		tpm2_flush_space(chip);
 		return rc;
@@ -459,20 +454,21 @@ static int tpm2_map_response_body(struct tpm_chip *chip, u8 *rsp, size_t len)
 	return 0;
 }
 
-static int tpm2_save_space(struct tpm_chip *chip)
+static int tpm2_save_space(struct tpm_chip *chip, struct tpm_space *dst)
 {
 	struct tpm_space *space = &chip->work_space;
-	unsigned int offset;
+	unsigned int context_size = 0;
+	unsigned int session_size = 0;
 	int i;
 	int rc;
 
-	for (i = 0, offset = 0; i < ARRAY_SIZE(space->context_tbl); i++) {
+	for (i = 0; i < ARRAY_SIZE(space->context_tbl); i++) {
 		if (!(space->context_tbl[i] && ~space->context_tbl[i]))
 			continue;
 
 		rc = tpm2_save_context(chip, space->context_tbl[i],
 				       space->context_buf, space->buf_size,
-				       &offset);
+				       &context_size);
 		if (rc == -ENOENT) {
 			space->context_tbl[i] = 0;
 			continue;
@@ -483,13 +479,13 @@ static int tpm2_save_space(struct tpm_chip *chip)
 		space->context_tbl[i] = ~0;
 	}
 
-	for (i = 0, offset = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
+	for (i = 0; i < ARRAY_SIZE(space->session_tbl); i++) {
 		if (!space->session_tbl[i])
 			continue;
 
 		rc = tpm2_save_context(chip, space->session_tbl[i],
 				       space->session_buf, space->buf_size,
-				       &offset);
+				       &session_size);
 		if (rc == -ENOENT) {
 			/* handle error saving session, just forget it */
 			space->session_tbl[i] = 0;
@@ -499,6 +495,11 @@ static int tpm2_save_space(struct tpm_chip *chip)
 		}
 	}
 
+	if (context_size)
+		memcpy(dst->context_buf, space->context_buf, context_size);
+	if (session_size)
+		memcpy(dst->session_buf, space->session_buf, session_size);
+
 	return 0;
 }
 
@@ -523,7 +524,7 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
 		goto out;
 	}
 
-	rc = tpm2_save_space(chip);
+	rc = tpm2_save_space(chip, space);
 	if (rc) {
 		tpm2_flush_space(chip);
 		goto out;
@@ -535,10 +536,6 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
 	       sizeof(space->context_tbl));
 	memcpy(&space->session_tbl, &chip->work_space.session_tbl,
 	       sizeof(space->session_tbl));
-	memcpy(space->context_buf, chip->work_space.context_buf,
-	       space->buf_size);
-	memcpy(space->session_buf, chip->work_space.session_buf,
-	       space->buf_size);
 
 	return 0;
 out:

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
prerequisite-patch-id: 4354c6b29510f62e6801e84e3ef10577276b6404
prerequisite-patch-id: 595b739f86890ea3b038e4775fb0f17c2074340b
prerequisite-patch-id: 10db0758067e414ab8390d88eeef87c34fc736a6
-- 
2.47.3

