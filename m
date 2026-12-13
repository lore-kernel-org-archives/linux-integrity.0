Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129748;
	b=miM6je69n9ipdd/4SDCY2lmMqim8QO3cjJLHyvEwY8DxgFcdUnvLVirSVQoRb4oHtZwj
	 ntMBBbOXXhpgvLCqMlKOLsXUGGgnDBbpi9yNCtSUQ+h7pDuS5G2hl/rYUoYijqdBbfc3p
	 wFxrYxWVeb9iWEmAwkzTKN38bJrUrJMJlS1CPWlprhy5ZGhYDvJKk7jQ6R4ufQz412inT
	 c16R99VbFz1fm26JOIGpLM1V+S8zJJqyDH9b+aamagmQ5nD+3G8HbXdK5zi29wZ7FEUXw
	 gCG9fMNEe5ua2tA7dV5pnMAHtQHn7lZrmPo7+XuzRlQ5almx8pI8JModn5LdMXg1FCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8y8eI/smlEHRLIBD+O27jtfM7R8pbe+F6cw31Ua95Dw=;
	b=UxW2SJEXod63Nm/kY5qt2NSqhK4QEpYA34rWDhjQ7axXl6Yfp6h+bIcFfSGtk/xYVpZD
	 APht0kXGX1vehTWEP7TRcIipE5Dy6PlNJ7hMJ6iKX3mdApN/GggpcVWhK+R4O+wwE++zv
	 /P5KtRraJqT3knmCQ9KfWrfA/mwVos8647X9YemBxw2GCrjfMkclewYqpL+zHXDd4H7fI
	 FeCTjBuVkGf34hvMJz0LIzSkWFmTElmu1gwe+VZLfP/+lhI5ocDgcrW1q1YUQL/Qw0A7Z
	 TwOLkEwbKMoCDC3HCKVGkCyZZLqV9g43R0O0jzJaKX1WXDZZK2jPlRE1P7/N//Y0r/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyhySKlb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7F34F606A329
	for <linux-integrity@vger.kernel.org>; Sun, 13 Dec 2026 02:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyhySKlb
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id D380C1F01562;
	Sun, 13 Dec 2026 02:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129748;
	bh=8y8eI/smlEHRLIBD+O27jtfM7R8pbe+F6cw31Ua95Dw=;
	h=From:To:Cc:Subject:Date;
	b=eyhySKlbDqIrJ23pIZx5RPtfGN1bRKNOplpd7U+gdZdATiHK4jJ77U/DSniMQoS1l
	 JAk6v7W7MtBYdffqqz9tEvoRmVGK49mywUVLd7QBjw2r/R7aYtjIU+WZpCmuoq0Hr2
	 Bx+2CNBh2iRhwAwv5F9j+zKExzrgPs8VyQM0wTCbo0XGlvQSr1hxavkyLN34E1T89L
	 D16EM3GAE2Ea1V8+5J9nmfkmd2kX/bY1M9lUFbS2Ql1Q9l0If11xfUAL07hR1tEQ/v
	 CbnboQx0TUcwW0q86SB3ab3SJP4vicGRBkMgUbzJbdkpNuN1cPi2IhWON7HcrIZfb6
	 7Vubh0hx8dnAg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>
Subject: [PATCH] tpm: Reduce tpm2_find_cc() calls
Date: Sun, 13 Dec 2026 04:39:28 +0200
Message-ID: <20261213023928.379141-1-jarkko@kernel.org>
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

The same entry gets picked from chip->cc_attrs_tbl at:

1. tpm_find_and_validate_cc()
2. tpm2_map_command()
3. tpm2_map_response_header()

Pick the attributes only at tpm_find_and_validate_cc(), and pass over to
the others. This reduces 2/3 of the tpm2_find_cc() calls.

Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jonathan McDowell <noodles@meta.com>
Cc: linux-integrity@vger.kernel.org
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 drivers/char/tpm/tpm2-space.c | 50 +++++++++++++----------------------
 include/linux/tpm.h           |  2 +-
 2 files changed, 19 insertions(+), 33 deletions(-)

diff --git a/drivers/char/tpm/tpm2-space.c b/drivers/char/tpm/tpm2-space.c
index 5b0f233db898..947731e14386 100644
--- a/drivers/char/tpm/tpm2-space.c
+++ b/drivers/char/tpm/tpm2-space.c
@@ -221,19 +221,13 @@ static bool tpm2_map_to_phandle(struct tpm_space *space, void *handle)
 	return true;
 }
 
-static int tpm2_map_command(struct tpm_chip *chip, u32 cc, u8 *cmd)
+static int tpm2_map_command(struct tpm_chip *chip, u32 attrs, u8 *cmd)
 {
 	struct tpm_space *space = &chip->work_space;
 	unsigned int nr_handles;
-	u32 attrs;
 	__be32 *handle;
 	int i;
 
-	i = tpm2_find_cc(chip, cc);
-	if (i < 0)
-		return -EINVAL;
-
-	attrs = chip->cc_attrs_tbl[i];
 	nr_handles = (attrs >> TPM2_CC_ATTR_CHANDLES) & GENMASK(2, 0);
 
 	handle = (__be32 *)&cmd[TPM_HEADER_SIZE];
@@ -247,9 +241,8 @@ static int tpm2_map_command(struct tpm_chip *chip, u32 cc, u8 *cmd)
 	return 0;
 }
 
-static int tpm_find_and_validate_cc(struct tpm_chip *chip,
-				    struct tpm_space *space,
-				    const void *cmd, size_t len)
+static int tpm_find_and_validate_cc(struct tpm_chip *chip, const void *cmd,
+				    size_t len, u32 *cc_attrs)
 {
 	const struct tpm_header *header = (const void *)cmd;
 	int i;
@@ -275,7 +268,8 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip,
 	if (len < TPM_HEADER_SIZE + 4 * nr_handles)
 		goto err_len;
 
-	return cc;
+	*cc_attrs = attrs;
+	return 0;
 err_len:
 	dev_dbg(&chip->dev, "%s: insufficient command length %zu", __func__,
 		len);
@@ -285,15 +279,15 @@ static int tpm_find_and_validate_cc(struct tpm_chip *chip,
 int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
 		       size_t cmdsiz)
 {
+	u32 attrs;
 	int rc;
-	int cc;
 
 	if (!space)
 		return 0;
 
-	cc = tpm_find_and_validate_cc(chip, space, cmd, cmdsiz);
-	if (cc < 0)
-		return cc;
+	rc = tpm_find_and_validate_cc(chip, cmd, cmdsiz, &attrs);
+	if (rc)
+		return rc;
 
 	memcpy(&chip->work_space.context_tbl, &space->context_tbl,
 	       sizeof(space->context_tbl));
@@ -310,13 +304,13 @@ int tpm2_prepare_space(struct tpm_chip *chip, struct tpm_space *space, u8 *cmd,
 		return rc;
 	}
 
-	rc = tpm2_map_command(chip, cc, cmd);
+	rc = tpm2_map_command(chip, attrs, cmd);
 	if (rc) {
 		tpm2_flush_space(chip);
 		return rc;
 	}
 
-	chip->last_cc = cc;
+	chip->last_cc_attrs = attrs;
 	return 0;
 }
 
@@ -356,27 +350,18 @@ static u32 tpm2_map_to_vhandle(struct tpm_space *space, u32 phandle, bool alloc)
 	return TPM2_HT_TRANSIENT | (0xFFFFFF - i);
 }
 
-static int tpm2_map_response_header(struct tpm_chip *chip, u32 cc, u8 *rsp,
-				    size_t len)
+static int tpm2_map_response_header(struct tpm_chip *chip, u8 *rsp)
 {
 	struct tpm_space *space = &chip->work_space;
 	struct tpm_header *header = (struct tpm_header *)rsp;
 	u32 phandle;
 	u32 phandle_type;
 	u32 vhandle;
-	u32 attrs;
-	int i;
 
 	if (be32_to_cpu(header->return_code) != TPM2_RC_SUCCESS)
 		return 0;
 
-	i = tpm2_find_cc(chip, cc);
-	/* sanity check, should never happen */
-	if (i < 0)
-		return -EFAULT;
-
-	attrs = chip->cc_attrs_tbl[i];
-	if (!((attrs >> TPM2_CC_ATTR_RHANDLE) & 1))
+	if (!(chip->last_cc_attrs & BIT(TPM2_CC_ATTR_RHANDLE)))
 		return 0;
 
 	phandle = be32_to_cpup((__be32 *)&rsp[TPM_HEADER_SIZE]);
@@ -416,18 +401,19 @@ struct tpm2_cap_handles {
 	__be32 handles[];
 } __packed;
 
-static int tpm2_map_response_body(struct tpm_chip *chip, u32 cc, u8 *rsp,
-				  size_t len)
+static int tpm2_map_response_body(struct tpm_chip *chip, u8 *rsp, size_t len)
 {
 	struct tpm_space *space = &chip->work_space;
 	struct tpm_header *header = (struct tpm_header *)rsp;
 	struct tpm2_cap_handles *data;
+	u32 cc;
 	u32 phandle;
 	u32 phandle_type;
 	u32 vhandle;
 	int i;
 	int j;
 
+	cc = chip->last_cc_attrs & (BIT(TPM2_CC_ATTR_VENDOR) | GENMASK(15, 0));
 	if (cc != TPM2_CC_GET_CAPABILITY ||
 	    be32_to_cpu(header->return_code) != TPM2_RC_SUCCESS) {
 		return 0;
@@ -525,13 +511,13 @@ int tpm2_commit_space(struct tpm_chip *chip, struct tpm_space *space,
 	if (!space)
 		return 0;
 
-	rc = tpm2_map_response_header(chip, chip->last_cc, buf, *bufsiz);
+	rc = tpm2_map_response_header(chip, buf);
 	if (rc) {
 		tpm2_flush_space(chip);
 		goto out;
 	}
 
-	rc = tpm2_map_response_body(chip, chip->last_cc, buf, *bufsiz);
+	rc = tpm2_map_response_body(chip, buf, *bufsiz);
 	if (rc) {
 		tpm2_flush_space(chip);
 		goto out;
diff --git a/include/linux/tpm.h b/include/linux/tpm.h
index 0f97abc82846..be042af1135d 100644
--- a/include/linux/tpm.h
+++ b/include/linux/tpm.h
@@ -153,7 +153,7 @@ struct tpm_chip {
 #endif /* CONFIG_ACPI */
 
 	struct tpm_space work_space;
-	u32 last_cc;
+	u32 last_cc_attrs;
 	u32 nr_commands;
 	u32 *cc_attrs_tbl;
 

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
prerequisite-patch-id: 4354c6b29510f62e6801e84e3ef10577276b6404
prerequisite-patch-id: 595b739f86890ea3b038e4775fb0f17c2074340b
-- 
2.47.3

