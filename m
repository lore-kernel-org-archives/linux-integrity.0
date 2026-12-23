Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012932;
	b=Joj2ZgZTQQQlXJioCwwNZ6/Fg27lZR4nfIfRAFdbxmYfv0F7gXVCr4/GtetyhJOKM7fo
	 2hjUEu1Mbu09i8XrTLIw4vNJxMMeX8tYrg+xkDmit1t5zomRQQBbgmizcSSE2pajlulsO
	 wtiR7L31PWSdeQoIO4Jgr0zaKCXLRLop1Xt8u7t7qqY+hXlkFRlQ9oL9/CAxL2bW+jZwD
	 6yWgaMxt+fNz+9O3qWKNvf2HRZ6DzS45wp/fkMw7y8XnfqAKUDMx4+Sr2dA9mwh84oq/a
	 t6TZDH9x42zOW/uDRrHuq9v8vIL1QWHsfNaAmlV3gSThZCcZoIGkxOtLuq4qE0ZkW0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012932;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UBcthKuxxt8y017GY51RMybh2sn036CBBz92b/96V74=;
	b=TbbGSTQX3ljHd1m5tbtUp04WbtbonLezJrWw4fQzcq3qQt3oAcwCmKnoSpsSfP85jBaJ
	 meHW+mgWUabJ22udXSEy/flrXu+SjCJnbfqilH1jbRMa+/tZYCFqM1YtZx/MqHuz8mqyT
	 1nfJktOzoimSbmWt1vm5LzYIRNSXrBkEEYoEy43FRugTgqwN+s9VldF+DAgj3SCMB/94G
	 PNrgDsWeUyfYr2QN3+uanRYMF/WktBAS9ppT6zj/DeAL4tf5uLBz5M4wzksRFnxBCm4gF
	 qbcNxO3Y2yavOWBFitFShR8W+eWi7VtUKAjuq6/cif3HP6PeKcNXmyxLhWFWaT8kNig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IZHvauh3;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF3E606A334
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 08:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF3E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=IZHvauh3
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798012926; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=UBcthKuxxt8y017GY51RMybh2sn036CBBz92b/96V74=;
	b=IZHvauh3BvVKnwBdBPldRjwOsBQZuPkm+TkZA/n3D5hNCcIPwsHworVvYa306hROJJ20QCcM2mjljshrY9FaKI6JIEczUp7lQhJn97/JSGyN55oqdrR9fy7JaVmJ/zlA6YrNE0BEaPF8nh+MbpyGtdFfJ/AEvNu1BeftiC9MVyQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R501e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XIEc771_1798012924;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc771_1798012924 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 16:02:05 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: jarkko@kernel.org,
	peterhuewe@gmx.de
Cc: jgg@ziepe.ca,
	sudeep.holla@kernel.org,
	stuart.yoder@arm.com,
	linux-integrity@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v3 2/2] tpm: tpm_crb_ffa: Synchronize commands with device removal
Date: Wed, 23 Dec 2026 16:01:48 +0800
Message-ID: <20261223080148.1076766-3-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223080148.1076766-1-jiangtianfeng@linux.alibaba.com>
References: <20261223080148.1076766-1-jiangtianfeng@linux.alibaba.com>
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

The direct_msg_data and direct_msg_data2 fields hold the FF-A direct
request and response registers for each instance. tpm_crb_ffa_start() and
probe-time interface version queries use these buffers while a command is
in flight or being retried. If tpm_crb_ffa_remove() frees that instance,
these paths can access freed memory. Later tpm_crb_ffa_init() and
tpm_crb_ffa_start() callers can also dereference the freed global
tpm_crb_ffa pointer.

Replace the per-instance msg_data_lock with tpm_crb_ffa_lock and take it in
tpm_crb_ffa_init(), tpm_crb_ffa_start(), tpm_crb_ffa_probe() and
tpm_crb_ffa_remove(). Pass the locked instance through the send, receive
and version helpers instead of dereferencing the global pointer there.

Remove now waits for in-flight commands and busy retries before clearing
the global pointer and ffa drvdata and freeing the instance. Later
init/start calls get -ENOENT instead of a stale pointer.

Fixes: eb93f0734ef1 ("tpm_crb: ffa_tpm: Implement driver compliant to CRB over FF-A")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
Changes since v2:
- Rewrite the commit message to describe the actual race and lock ordering.
- No code changes.

Qoder, an AI coding assistant, helped identify the race and adapt
the fix. The unpatched driver was reproduced with a synthetic
direct-message lifecycle test under KASAN.

 drivers/char/tpm/tpm_crb_ffa.c | 115 +++++++++++++++------------------
 1 file changed, 52 insertions(+), 63 deletions(-)

diff --git a/drivers/char/tpm/tpm_crb_ffa.c b/drivers/char/tpm/tpm_crb_ffa.c
index da676da6f3f0..c6f5bb991310 100644
--- a/drivers/char/tpm/tpm_crb_ffa.c
+++ b/drivers/char/tpm/tpm_crb_ffa.c
@@ -116,8 +116,6 @@ struct tpm_crb_ffa {
 	struct ffa_device *ffa_dev;
 	u16 major_version;
 	u16 minor_version;
-	/* lock to protect sending of FF-A messages: */
-	struct mutex msg_data_lock;
 	union {
 		struct ffa_send_direct_data direct_msg_data;
 		struct ffa_send_direct_data2 direct_msg_data2;
@@ -125,6 +123,7 @@ struct tpm_crb_ffa {
 };
 
 static struct tpm_crb_ffa *tpm_crb_ffa;
+static DEFINE_MUTEX(tpm_crb_ffa_lock);
 static struct ffa_driver tpm_crb_ffa_driver;
 
 static int tpm_crb_ffa_to_linux_errno(int errno)
@@ -179,6 +178,8 @@ static int tpm_crb_ffa_to_linux_errno(int errno)
  */
 int tpm_crb_ffa_init(void)
 {
+	guard(mutex)(&tpm_crb_ffa_lock);
+
 	if (!tpm_crb_ffa)
 		return -ENOENT;
 
@@ -189,61 +190,60 @@ int tpm_crb_ffa_init(void)
 }
 EXPORT_SYMBOL_GPL(tpm_crb_ffa_init);
 
-static int __tpm_crb_ffa_try_send_receive(unsigned long func_id,
+static int __tpm_crb_ffa_try_send_receive(struct tpm_crb_ffa *crb,
+					  unsigned long func_id,
 					  unsigned long a0, unsigned long a1,
 					  unsigned long a2)
 {
 	const struct ffa_msg_ops *msg_ops;
 	int ret;
 
-	msg_ops = tpm_crb_ffa->ffa_dev->ops->msg_ops;
+	msg_ops = crb->ffa_dev->ops->msg_ops;
 
-	if (ffa_partition_supports_direct_req2_recv(tpm_crb_ffa->ffa_dev)) {
-		tpm_crb_ffa->direct_msg_data2 = (struct ffa_send_direct_data2){
+	if (ffa_partition_supports_direct_req2_recv(crb->ffa_dev)) {
+		crb->direct_msg_data2 = (struct ffa_send_direct_data2){
 			.data = { func_id, a0, a1, a2 },
 		};
 
-		ret = msg_ops->sync_send_receive2(tpm_crb_ffa->ffa_dev,
-				&tpm_crb_ffa->direct_msg_data2);
+		ret = msg_ops->sync_send_receive2(crb->ffa_dev,
+						  &crb->direct_msg_data2);
 		if (!ret)
-			ret = tpm_crb_ffa_to_linux_errno(tpm_crb_ffa->direct_msg_data2.data[0]);
+			ret = tpm_crb_ffa_to_linux_errno(crb->direct_msg_data2.data[0]);
 	} else {
-		tpm_crb_ffa->direct_msg_data = (struct ffa_send_direct_data){
+		crb->direct_msg_data = (struct ffa_send_direct_data){
 			.data1 = func_id,
 			.data2 = a0,
 			.data3 = a1,
 			.data4 = a2,
 		};
 
-		ret = msg_ops->sync_send_receive(tpm_crb_ffa->ffa_dev,
-				&tpm_crb_ffa->direct_msg_data);
+		ret = msg_ops->sync_send_receive(crb->ffa_dev,
+						 &crb->direct_msg_data);
 		if (!ret)
-			ret = tpm_crb_ffa_to_linux_errno(tpm_crb_ffa->direct_msg_data.data1);
+			ret = tpm_crb_ffa_to_linux_errno(crb->direct_msg_data.data1);
 	}
 
 	return ret;
 }
 
-static int __tpm_crb_ffa_send_receive(unsigned long func_id, unsigned long a0,
+static int __tpm_crb_ffa_send_receive(struct tpm_crb_ffa *crb,
+				      unsigned long func_id, unsigned long a0,
 				      unsigned long a1, unsigned long a2)
 {
 	ktime_t start, stop;
 	int ret;
 
-	if (!tpm_crb_ffa)
-		return -ENOENT;
-
 	start = ktime_get();
 	stop = ktime_add(start, ms_to_ktime(busy_timeout_ms));
 
 	for (;;) {
-		ret = __tpm_crb_ffa_try_send_receive(func_id, a0, a1, a2);
+		ret = __tpm_crb_ffa_try_send_receive(crb, func_id, a0, a1, a2);
 		if (ret != -EBUSY)
 			break;
 
 		usleep_range(50, 100);
 		if (ktime_after(ktime_get(), stop)) {
-			dev_warn(&tpm_crb_ffa->ffa_dev->dev,
+			dev_warn(&crb->ffa_dev->dev,
 				 "Busy retry timed out\n");
 			break;
 		}
@@ -252,42 +252,23 @@ static int __tpm_crb_ffa_send_receive(unsigned long func_id, unsigned long a0,
 	return ret;
 }
 
-/**
- * tpm_crb_ffa_get_interface_version() - gets the ABI version of the TPM service
- * @major: Pointer to caller-allocated buffer to hold the major version
- *         number the ABI
- * @minor: Pointer to caller-allocated buffer to hold the minor version
- *         number the ABI
- *
- * Returns the major and minor version of the ABI of the FF-A based TPM.
- * Allows the caller to evaluate its compatibility with the version of
- * the ABI.
- *
- * Return: 0 on success, negative error code on failure.
- */
-static int tpm_crb_ffa_get_interface_version(u16 *major, u16 *minor)
+static int __tpm_crb_ffa_get_interface_version(struct tpm_crb_ffa *crb,
+					       u16 *major, u16 *minor)
 {
 	int rc;
 
-	if (!tpm_crb_ffa)
-		return -ENOENT;
-
-	if (IS_ERR_VALUE(tpm_crb_ffa))
-		return -ENODEV;
-
 	if (!major || !minor)
 		return -EINVAL;
 
-	guard(mutex)(&tpm_crb_ffa->msg_data_lock);
-
-	rc = __tpm_crb_ffa_send_receive(CRB_FFA_GET_INTERFACE_VERSION, 0x00, 0x00, 0x00);
+	rc = __tpm_crb_ffa_send_receive(crb, CRB_FFA_GET_INTERFACE_VERSION,
+					0x00, 0x00, 0x00);
 	if (!rc) {
-		if (ffa_partition_supports_direct_req2_recv(tpm_crb_ffa->ffa_dev)) {
-			*major = CRB_FFA_MAJOR_VERSION(tpm_crb_ffa->direct_msg_data2.data[1]);
-			*minor = CRB_FFA_MINOR_VERSION(tpm_crb_ffa->direct_msg_data2.data[1]);
+		if (ffa_partition_supports_direct_req2_recv(crb->ffa_dev)) {
+			*major = CRB_FFA_MAJOR_VERSION(crb->direct_msg_data2.data[1]);
+			*minor = CRB_FFA_MINOR_VERSION(crb->direct_msg_data2.data[1]);
 		} else {
-			*major = CRB_FFA_MAJOR_VERSION(tpm_crb_ffa->direct_msg_data.data2);
-			*minor = CRB_FFA_MINOR_VERSION(tpm_crb_ffa->direct_msg_data.data2);
+			*major = CRB_FFA_MAJOR_VERSION(crb->direct_msg_data.data2);
+			*minor = CRB_FFA_MINOR_VERSION(crb->direct_msg_data.data2);
 		}
 	}
 
@@ -309,15 +290,16 @@ static int tpm_crb_ffa_get_interface_version(u16 *major, u16 *minor)
  */
 int tpm_crb_ffa_start(int request_type, int locality)
 {
+	guard(mutex)(&tpm_crb_ffa_lock);
+
 	if (!tpm_crb_ffa)
 		return -ENOENT;
 
 	if (IS_ERR_VALUE(tpm_crb_ffa))
 		return -ENODEV;
 
-	guard(mutex)(&tpm_crb_ffa->msg_data_lock);
-
-	return __tpm_crb_ffa_send_receive(CRB_FFA_START, request_type, locality, 0x00);
+	return __tpm_crb_ffa_send_receive(tpm_crb_ffa, CRB_FFA_START,
+					  request_type, locality, 0x00);
 }
 EXPORT_SYMBOL_GPL(tpm_crb_ffa_start);
 
@@ -329,6 +311,8 @@ static int tpm_crb_ffa_probe(struct ffa_device *ffa_dev)
 	if (tpm2_acpi_start_method != ACPI_TPM2_CRB_WITH_ARM_FFA)
 		return -ENODEV;
 
+	guard(mutex)(&tpm_crb_ffa_lock);
+
 	/* only one instance of a TPM partition is supported */
 	if (tpm_crb_ffa && !IS_ERR_VALUE(tpm_crb_ffa))
 		return -EEXIST;
@@ -341,33 +325,32 @@ static int tpm_crb_ffa_probe(struct ffa_device *ffa_dev)
 		return -EINVAL;
 	}
 
-	p = kzalloc_obj(*tpm_crb_ffa);
+	p = kzalloc_obj(*p);
 	if (!p)
 		return -ENOMEM;
 	tpm_crb_ffa = p;
 
-	mutex_init(&tpm_crb_ffa->msg_data_lock);
-	tpm_crb_ffa->ffa_dev = ffa_dev;
-	ffa_dev_set_drvdata(ffa_dev, tpm_crb_ffa);
+	p->ffa_dev = ffa_dev;
+	ffa_dev_set_drvdata(ffa_dev, p);
 
 	/* if TPM is aarch32 use 32-bit SMCs */
 	if (!ffa_partition_check_property(ffa_dev, FFA_PARTITION_AARCH64_EXEC))
 		ffa_dev->ops->msg_ops->mode_32bit_set(ffa_dev);
 
 	/* verify compatibility of TPM service version number */
-	rc = tpm_crb_ffa_get_interface_version(&tpm_crb_ffa->major_version,
-					       &tpm_crb_ffa->minor_version);
+	rc = __tpm_crb_ffa_get_interface_version(p, &p->major_version,
+						 &p->minor_version);
 	if (rc) {
 		dev_err(&ffa_dev->dev, "failed to get crb interface version. rc:%d\n", rc);
 		goto out;
 	}
 
-	dev_info(&ffa_dev->dev, "ABI version %u.%u\n", tpm_crb_ffa->major_version,
-		tpm_crb_ffa->minor_version);
+	dev_info(&ffa_dev->dev, "ABI version %u.%u\n", p->major_version,
+		 p->minor_version);
 
-	if (tpm_crb_ffa->major_version != CRB_FFA_VERSION_MAJOR ||
-	    (tpm_crb_ffa->minor_version > 0 &&
-	    tpm_crb_ffa->minor_version < CRB_FFA_VERSION_MINOR)) {
+	if (p->major_version != CRB_FFA_VERSION_MAJOR ||
+	    (p->minor_version > 0 &&
+	     p->minor_version < CRB_FFA_VERSION_MINOR)) {
 		dev_warn(&ffa_dev->dev, "Incompatible ABI version\n");
 		goto out;
 	}
@@ -375,15 +358,21 @@ static int tpm_crb_ffa_probe(struct ffa_device *ffa_dev)
 	return 0;
 
 out:
-	kfree(tpm_crb_ffa);
+	kfree(p);
 	tpm_crb_ffa = ERR_PTR(-ENODEV);
 	return -EINVAL;
 }
 
 static void tpm_crb_ffa_remove(struct ffa_device *ffa_dev)
 {
-	kfree(tpm_crb_ffa);
+	struct tpm_crb_ffa *p;
+
+	guard(mutex)(&tpm_crb_ffa_lock);
+
+	p = tpm_crb_ffa;
 	tpm_crb_ffa = NULL;
+	ffa_dev_set_drvdata(ffa_dev, NULL);
+	kfree(p);
 }
 
 static const struct ffa_device_id tpm_crb_ffa_device_id[] = {

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
prerequisite-patch-id: d4c7a3d9d5754c557e80669f9b06b19b5d815036
-- 
2.47.3

