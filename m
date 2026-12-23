Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042846;
	b=D8JUSZqgaJA1twD0DNYi/+IFu8djo1bzrE/zUD/Rs8gI0acMC4rYFLcvRmTlsB6cFlBU
	 JSwPfA3mlwcQH2c2JaXYwjMAAV9iz+quRj9MLmjlF13HTLNqdIZr/o4F35hWFsoS+UyZL
	 2g+/Hlo0Rz244bw+pfCrHER6ZeCThwGyptHwVB0LryU4+qIUDlGt38R26MdtCJC65RLAg
	 GQVgk2iPMsxswcI24M85pY+31+iCqON3S/+HeAoR4nrKU3hWN7e5AssB1YXUFTAciBFCj
	 5PjeXIXd3xDSwy6f8iqFXVSiK/Kr5tQg2j1+0Gn7evzXDSdZpHn1HBxVldXICUi3e0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042846;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GlQvLQjEeR2Bat6J1cN7FrOR/DAuGX20D+R03wzR++s=;
	b=fttXrpBh7RCDfX2jhgaNccZoSflIEXDpO7xsLYpyY+pWKmD0i+UUWG1y6jBgOItEHhSa
	 kB3qvV/VAlp+9k3SAhZdQ9vcoVwGSeATTBz05XHgorWfyEXR1jWAa4m7svqU68qxhROFd
	 4kU8l7RciVGgAYyZA7ToikbWbRexB/pC/dbhZsbfQ452ysIPgt6/DGpdKefuojTuZ4msn
	 d6F9waLp7RXJftNAIO/enM774xu40KcNNMu2YE8fjE/zhLQYgwO8p/UFbiGRWUgkVDYOa
	 lxlSnfd0qxw0Rs7DU3RhjJDmQoSlfghPtL6Z0TVCmupULnUNyZsGmhMFtyRcXddqKUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=AAZsBmQi;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDD4606A685
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 16:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDD4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=AAZsBmQi
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798042830; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=GlQvLQjEeR2Bat6J1cN7FrOR/DAuGX20D+R03wzR++s=;
	b=AAZsBmQiiBCCDceQp6eBZXXd8Zl4TEcqllglrugC+uVur7pBChb7PFRZ3wyzNG4HjeZpuL14wFmumstthMW9wd+2Iz48bvjDxmiI7JlHOvL/yl7ek3OgBEcjNroipNsDi7tnwiYrU0IFtTSzh2fMFoW4HnIKti9P7Xd1HRrgO6U=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R351e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XIINybF_1798042829;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIINybF_1798042829 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 00:20:29 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: jarkko@kernel.org,
	peterhuewe@gmx.de
Cc: jgg@ziepe.ca,
	sudeep.holla@kernel.org,
	stuart.yoder@arm.com,
	linux-integrity@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v4 2/2] tpm: tpm_crb_ffa: Synchronize commands with device removal
Date: Thu, 24 Dec 2026 00:20:15 +0800
Message-ID: <ade69c1c279bd35da570024549a694b5128d59fb.1798039460.git.jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798039460.git.jiangtianfeng@linux.alibaba.com>
References: <cover.1798039460.git.jiangtianfeng@linux.alibaba.com>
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

tpm_crb_ffa_start() and probe-time interface version queries use the
global instance's FF-A request and response buffers. If
tpm_crb_ffa_remove() frees that instance while a command or busy retry
is active, these paths can access freed memory.

Replace the per-instance msg_data_lock with a global instance mutex and
take it in tpm_crb_ffa_init(), tpm_crb_ffa_start(), tpm_crb_ffa_probe()
and tpm_crb_ffa_remove(). All message helpers are reached under this
lock, so remove waits for active commands and busy retries before
freeing the instance. After waiting, remove clears the global pointer
and FF-A drvdata, then frees the instance so later init/start calls
return -ENOENT.

Fixes: eb93f0734ef1 ("tpm_crb: ffa_tpm: Implement driver compliant to CRB over FF-A")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
Changes since v3:
- Limit patch 2/2 to the command/remove lifetime fix.
- Use one global instance mutex instead of rewriting helpers and probe.
- Remove the redundant per-instance msg_data_lock.
- Reduce the implementation to 14 insertions and 8 deletions.

Validation:
- The original mainline command/remove race produced a direct KASAN
  use-after-free in the production message path.
- The same 268-line direct-production KUnit fixture passes all three
  cases with this version: direct-v1 remove/command, direct-v2 busy
  remove/command, and remove/reprobe (3/3 PASS, 0 FAIL, 0 SKIP).
- The KASAN/lockdep QEMU run completed normally with no kernel
  anomalies. An independent production ARM64 W=1 Image build also passed.
- The fixture uses synthetic FF-A transport timing only. Real TPM/SP
  hardware and physical device removal were not tested.
- A pre-existing probe-failure drvdata cleanup issue is outside this
  minimal fix and is not claimed to be resolved.

Qoder, an AI coding assistant, helped analyze the race and prepare the
smaller implementation and validation.

 drivers/char/tpm/tpm_crb_ffa.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/char/tpm/tpm_crb_ffa.c b/drivers/char/tpm/tpm_crb_ffa.c
index da676da6f3f0..182f62c4a6ba 100644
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
 
@@ -278,8 +279,6 @@ static int tpm_crb_ffa_get_interface_version(u16 *major, u16 *minor)
 	if (!major || !minor)
 		return -EINVAL;
 
-	guard(mutex)(&tpm_crb_ffa->msg_data_lock);
-
 	rc = __tpm_crb_ffa_send_receive(CRB_FFA_GET_INTERFACE_VERSION, 0x00, 0x00, 0x00);
 	if (!rc) {
 		if (ffa_partition_supports_direct_req2_recv(tpm_crb_ffa->ffa_dev)) {
@@ -309,14 +308,14 @@ static int tpm_crb_ffa_get_interface_version(u16 *major, u16 *minor)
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
 	return __tpm_crb_ffa_send_receive(CRB_FFA_START, request_type, locality, 0x00);
 }
 EXPORT_SYMBOL_GPL(tpm_crb_ffa_start);
@@ -329,6 +328,8 @@ static int tpm_crb_ffa_probe(struct ffa_device *ffa_dev)
 	if (tpm2_acpi_start_method != ACPI_TPM2_CRB_WITH_ARM_FFA)
 		return -ENODEV;
 
+	guard(mutex)(&tpm_crb_ffa_lock);
+
 	/* only one instance of a TPM partition is supported */
 	if (tpm_crb_ffa && !IS_ERR_VALUE(tpm_crb_ffa))
 		return -EEXIST;
@@ -346,7 +347,6 @@ static int tpm_crb_ffa_probe(struct ffa_device *ffa_dev)
 		return -ENOMEM;
 	tpm_crb_ffa = p;
 
-	mutex_init(&tpm_crb_ffa->msg_data_lock);
 	tpm_crb_ffa->ffa_dev = ffa_dev;
 	ffa_dev_set_drvdata(ffa_dev, tpm_crb_ffa);
 
@@ -382,8 +382,14 @@ static int tpm_crb_ffa_probe(struct ffa_device *ffa_dev)
 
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

