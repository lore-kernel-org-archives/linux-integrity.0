Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996078;
	b=b6iV769pp+/VBxSAewKxXC+Mf92xeb3PXZB8OzhVYVt36RTyMz58uXsk7fb3+yLvBG05
	 MyfSSX3/twuPrGCiCQWrAGAhulL40biW525L2OB900GrZ9HU71gFuGxS8qDbQty+fwdGy
	 +j1LvTYpduPUBXBMYC8Ee4P6pJTs/5P1F9aqjCO/NrDbu5oV99QFkZeKdV/8XacM2aGWh
	 Ba+UtlMcp9qvzUOwQEAb6J0RLqlegE/0goBT5rRlwTcPUvLT7x7exbluAbIxuRfI5w70l
	 DU3fAXliwP44MqA6vxI2qHAWKjbwlhVFvg9NeySks7RUCMLEwFucUcSvXAeAkBptnJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996078;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PTeFkRkP6rYT1Sw08xDi+5rKNmQ6YQBq7NwchqP3svE=;
	b=pyFtRcljoMadAvJ62v0X8ukUfmKqTzjMdw8eNVFcahXwGfnAXl36g/DFTERSsNiJzirm
	 nBFpSBzP87WBew9K8XSCEvi5qry90qJxAzTQonZFLeKtLLo8EhLpDOroFP5TjPJZ0l5hP
	 viN7lv1QAvL+w24TPwbSJE0eAfMYSwNqrPYnBwrSp7AvDyGseIwkMAUIKCZEXwDdCQ6NI
	 sUEzCUBd91pEi1+45rBt1tbnVed50Xe8pUhR5tY6v+tQvt2y1NauAtq4K3XeJKYdVRTc6
	 4Fzd4lAx5HP8bRkAs/h2jurK8IFbhniwwu55cxJLYJtlr7ol0oJGH/5zSnGZHQiK5Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UZbYImmk;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7641E606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 03:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7641E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=UZbYImmk
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797996073; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=PTeFkRkP6rYT1Sw08xDi+5rKNmQ6YQBq7NwchqP3svE=;
	b=UZbYImmk8sIaVgMYwM811TU3ZXpS7OS/FCrr3XiO1Wr6pERduphyHe0VA+9BAXcEvpZf88gPY7FKmL0m0IK+ehWfspJkHw80W9h/El+OmeMETWo5NbFqTU2ZfSJrE4jC0pGCq1yG/plBw72rFBUVy5KvW9qHp1Zq7E12JH9MMtA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XICTQJw_1797996071;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XICTQJw_1797996071 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 11:21:13 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: jarkko@kernel.org,
	peterhuewe@gmx.de
Cc: jgg@ziepe.ca,
	sudeep.holla@kernel.org,
	stuart.yoder@arm.com,
	linux-integrity@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH 2/2] tpm: tpm_crb_ffa: Synchronize commands with device removal
Date: Wed, 23 Dec 2026 11:20:57 +0800
Message-ID: <20261223032057.129860-3-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223032057.129860-1-jiangtianfeng@linux.alibaba.com>
References: <20261223032057.129860-1-jiangtianfeng@linux.alibaba.com>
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

The global FF-A instance, shared message buffers, probe and remove
are not protected by one lifetime lock. Remove can free the instance
while a command or busy retry still uses it, and it leaves the device
drvdata pointing at freed memory.

Protect the global instance, message buffers, probe and remove with
one mutex. Pass the local instance through internal helpers so an
in-flight command cannot dereference a freed global object.

Remove now waits for active commands and retries before clearing the
published instance and freeing it; later callers fail cleanly.

Fixes: eb93f0734ef1 ("tpm_crb: ffa_tpm: Implement driver compliant to CRB over FF-A")
Qoder, an AI coding assistant, helped identify the race and adapt
the fix. The unpatched driver was reproduced with a synthetic
direct-message lifecycle test under KASAN.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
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
-- 
2.47.3

