Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452362;
	b=EPoeyz4NtKadkAHXkwJclVkfEdS6Bh9mVInynt8Lcvy7J0S3CRi8as1PtBy7WppJVe8F
	 o10aBhUD5yDV7Y2h/z6LfKc3PbxsoqkdNMquT1NT1JROj4EudJ4sD5S9QfatdYiolTuVN
	 hQ5hDgiHE50Z4R5PY9+KTWIk83i4d/hEnH2Ul0NI6M9II3oSDZwR9HLv3Xm74I3kehalB
	 wwhwMHtSJ39p5c1iqOR8yIVmJilZlQ2IJwe80cD6wyd15Q+wElJ/3DXTT0/Mx6cIKcSkM
	 eFePQh4lYa1TjVkzYryGbdJrKTfcGF/QLCqKhN23BgcfI4K8utpru9yzzRnfHolTOlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452362;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=gWtfm3FPvuZGqTFbfQiSKhWKjVXeOsgTYSEcqw5Yw8E=;
	b=PDgngxLCokIAO2Q5S4zNAhTNMK2yhxGguNacvvzJXwOLhwhOoOizfGFk/HBYI1AqbAyj
	 fMZvBmlu94sIwlY/IzVsX2ApAi37KMSUapI3GQRiCTUqUDowAyNQrGKhQ1896GfnUfK33
	 YwB2F4hkzfBM5y6oEE8q1r9DsOGj/Gg1aNKGo4lwndz7wCZlIZVOwY6zMRqRhvql6VC2k
	 c1bXgR+c/GnW5QKES2PUOTDTg2u+AaDacH8mE1hQW+ySG7L7bf540D6V9VJC1r9tn/KNn
	 cEB4whDekW8ImSDeheYcqnbDSg1vJbQt37gy/Xst4IxqL9GsptiEOif5flezsJyf2tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="YeMtd90/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1cPkkVHr;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7EB606A687
	for <linux-integrity@vger.kernel.org>; Wed, 16 Dec 2026 20:19:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7EB606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=YeMtd90/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1cPkkVHr
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id D038C1300660
	for <linux-integrity@vger.kernel.org>; Wed, 16 Dec 2026 15:19:14 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:19:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452353; x=1797455953; bh=gW
	tfm3FPvuZGqTFbfQiSKhWKjVXeOsgTYSEcqw5Yw8E=; b=YeMtd90/vSaDsAS+z+
	SHGJAy2kWQ9SkYly9xqTrUZ49zHk4XjvairofB6CpgQ+SyZERlK4ha4n2x9TSSuD
	l5NEi7sBSUT/Eu/Rr/r8eGwBZeX+CAgq9Lyq6uDkqU5SNdh6fKxzv+LjImu6KqYF
	xcqWu5popHvFTwSTKnU07EqpJ+9mbmGIltEdg9q878Pl+iWgpRk+gyZzv+3SqOUC
	ZmNWGfxzyfBvjBg2jVIRvyaZXHp3Aqb1FOYFsNsC3fi3hJhL1BdRXWzRpi19v2QB
	0YTEdWV2YV5WVXAEJVLBq1ZPulZklCZVCogTSPY+0n2JTUhPHey71y2GjVJM09JI
	ZxGQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452353; x=1797455953; bh=gWtfm3FPvuZGqTFbfQiSKhWKjVXe
	OsgTYSEcqw5Yw8E=; b=1cPkkVHr6reCRaF/hc7rzzm5El1XMquBN/ZD2avFDh8g
	54/GndlIV74JoiQ6uXtKTzIGu7zZ4Uibsi+chAn2dyxywMVcvzuuKFWiJx9EEtNK
	OJ38mGCxoJ1fPkUihzUDZB5ztc/6yeLZjw8+SwU34k5cDhk7EwDSJMP6JM0Do1U+
	sBE+C6LmSM1UbP6V0kSTRC/Zb2Mvj/ZmxN89ioYTpkME/SkmQCpHM8W75QtJHiKx
	F8MW6JzxqCrF4XlbptERAgfRMmFXYh0Vkib2zHTn/yFB8kq9NntxU/ovlw7IrSBY
	WGC0huavDMjvky8KF3VNQNnIOIqPlNtLzGLKE3VVUA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452353; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWludGVncml0eUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:S0pv+6xjxAnSZvTLTcwpG+bbW5ptsc55rXc3jA/TgmryclI
	bxk4t3I9DGceV35YwFEFbSWqYKcDF8iEJjYhaDlZmLV58TUAZtIpUjdlcliVv17X
	TNdAJhZDaCBigXEARK8W8G3y0th+yNz5zLhZIVFidRrUpwd1kpu16FavQ9iZBH4X
	tF83GStu7nXOAnZEHgt904uVbGmuC4dX0PKVJ4IZjY15MCwKj+hcJhp7TVY3TaS0
	X885j5MLhQdyhfTduwzCS1nEZsc7N3dc3a9GdimDHG9y6RnzRZmp7YDrLDZrgwKb
	MpkT5hX7HWq2OUigwCaIeiClvaIZqyBpVbUv3TQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:CbZJTVa3jo4rAYGraddL6kXUzSFMtmLHrtZZFNcKAKU=:BKHHfd/vMI9IJ8Ok4WX3U1s7VGduFV9eWPNWstebJ7w=;
X-ME-Sender: <xms:QfIia0uA0yxkkEtVIoRPkg95AICgi3CWNn4luz2Ff7fHO6IQYnA7Tw>
    <xme:QfIia8TVA0b5UlltAi2PENjzmhXTDwSo7o7D3XeiOM6W-P0HSs95E-A7TphmulbPT
    2LIxn06hQ9ApKmyYw_qmFoVAIij2hO0p1GM2VCp09xs5TmGbjHZF0w>
X-ME-Proxy-Cause: dmFkZTFA0jDOnn1WeQJivc1L+pd+kwzpZL4+N57MWRj0pmG5XtdhU/BuOep6MFHqNNU883
    Iy4FrrYyj/6tOx+9O2ADh/9gjMgmmRjBm6Dkgg+WFvozL89fbcZBIEl9oBLGTu4IQQdHhL
    44cbUW7iZxyliZYMeQipFw3KKSsCp84q2BGdHvI7fglIuZ9Xr9+x1zJCKsdttT8wzdyb3z
    1dozU9ylWcm+OT74cc7qYWfYDCE4cFiGBPx0dY8HCF73l6nXLld//4JXiIJh7MNo98Wl7D
    Y4ZnfKO3ehm4rm10RRQ9+yaNUr3HtMlNvOzXcUFWgFbLWcE0+xqd7mpQ8z1qieMtt0A4Ug
    iBYm+ResUyRxy0K5arLs+Ws/1TLX0loEkb/sGm4xLGpewhkaNlpykOv9ypuI/eDl/J6Hxp
    wbO5feqyX1a7nG2m5Tzx5TZ8Qdtjg01s/sQLUVo4ftelGSyl/iehPWaJtKYYCxA9u+5RrD
    zW0OAUwwXYlDRffroIQACiLOj5SLNKcpMGxB5Yto5+JUs695Sg+oHpjQtdIiCT7HZAEyDz
    KBn7FrPcn+D/GLFWUrC4crw2muvb3g31UuyZBEE0sYL2nY1PkVTojU5Bzp23xfCMfiDUTp
    EHK17/U0vqqjM5Rx8xTIDp57gkFaGACqbI5sFK8W1ThRy2TUn2g/gHlKw1jg
X-ME-Proxy: <xmx:QfIia2IyaBfy3LWH6EpSfWPVeiTMEKRjJoWnfz9B5cdmQFPJ1nl50A>
    <xmx:QfIiazE1hhA7_nRd-VF06Zya5t7Jp-TuM9nRJDp6v_jGAE2zMvxE0A>
    <xmx:QfIia6_bmqW3cKLGW79V6r0lm-LdSX1IjFFd50tJQyfpyWER03jIJA>
    <xmx:QfIia7J5RP2GeBTHsGftklRRVBvIrXYKvh-S4tcSTOnpoOu3VRaK-A>
    <xmx:QfIiay4e7-M4z6ewtJYieVx0qyoZVY6BqiXfjyBeOZ28uhH8Vgofn7h_>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 37CCFB6006E; Wed, 16 Dec 2026 15:19:13 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AhulrwiLHDMc
Date: Wed, 16 Dec 2026 15:18:51 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Mimi Zohar" <zohar@linux.ibm.com>,
 "Roberto Sassu" <roberto.sassu@huawei.com>
Cc: "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>,
 "Eric Snowberg" <eric.snowberg@oracle.com>,
 "Alexander Mikhalitsyn" <alex@amutable.com>, linux-integrity@vger.kernel.org,
 linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-ima-show-ids-v1-1-ab25149a44c5@bacik.io>
Subject: [PATCH] ima: don't print the raw value of a kuid_t
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

ima_policy_show() prints the raw values of kuid_t and kgid_t, which only
happen to be the ids in the initial user namespace.

Use from_kuid() and from_kgid() instead.  No functional change.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 security/integrity/ima/ima_policy.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/security/integrity/ima/ima_policy.c b/security/integrity/ima/ima_policy.c
index 2dc1d93aa768e..46e08a0bca667 100644
--- a/security/integrity/ima/ima_policy.c
+++ b/security/integrity/ima/ima_policy.c
@@ -2221,7 +2221,8 @@ int ima_policy_show(struct seq_file *m, void *v)
 	}
 
 	if (entry->flags & IMA_UID) {
-		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry->uid));
+		snprintf(tbuf, sizeof(tbuf), "%d",
+			 from_kuid(&init_user_ns, entry->uid));
 		if (entry->uid_op == &uid_gt)
 			seq_printf(m, pt(Opt_uid_gt), tbuf);
 		else if (entry->uid_op == &uid_lt)
@@ -2232,7 +2233,8 @@ int ima_policy_show(struct seq_file *m, void *v)
 	}
 
 	if (entry->flags & IMA_EUID) {
-		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry->uid));
+		snprintf(tbuf, sizeof(tbuf), "%d",
+			 from_kuid(&init_user_ns, entry->uid));
 		if (entry->uid_op == &uid_gt)
 			seq_printf(m, pt(Opt_euid_gt), tbuf);
 		else if (entry->uid_op == &uid_lt)
@@ -2243,7 +2245,8 @@ int ima_policy_show(struct seq_file *m, void *v)
 	}
 
 	if (entry->flags & IMA_GID) {
-		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry->gid));
+		snprintf(tbuf, sizeof(tbuf), "%d",
+			 from_kgid(&init_user_ns, entry->gid));
 		if (entry->gid_op == &gid_gt)
 			seq_printf(m, pt(Opt_gid_gt), tbuf);
 		else if (entry->gid_op == &gid_lt)
@@ -2254,7 +2257,8 @@ int ima_policy_show(struct seq_file *m, void *v)
 	}
 
 	if (entry->flags & IMA_EGID) {
-		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry->gid));
+		snprintf(tbuf, sizeof(tbuf), "%d",
+			 from_kgid(&init_user_ns, entry->gid));
 		if (entry->gid_op == &gid_gt)
 			seq_printf(m, pt(Opt_egid_gt), tbuf);
 		else if (entry->gid_op == &gid_lt)
@@ -2265,7 +2269,8 @@ int ima_policy_show(struct seq_file *m, void *v)
 	}
 
 	if (entry->flags & IMA_FOWNER) {
-		snprintf(tbuf, sizeof(tbuf), "%d", __kuid_val(entry->fowner));
+		snprintf(tbuf, sizeof(tbuf), "%d",
+			 from_kuid(&init_user_ns, entry->fowner));
 		if (entry->fowner_op == &vfsuid_gt_kuid)
 			seq_printf(m, pt(Opt_fowner_gt), tbuf);
 		else if (entry->fowner_op == &vfsuid_lt_kuid)
@@ -2276,7 +2281,8 @@ int ima_policy_show(struct seq_file *m, void *v)
 	}
 
 	if (entry->flags & IMA_FGROUP) {
-		snprintf(tbuf, sizeof(tbuf), "%d", __kgid_val(entry->fgroup));
+		snprintf(tbuf, sizeof(tbuf), "%d",
+			 from_kgid(&init_user_ns, entry->fgroup));
 		if (entry->fgroup_op == &vfsgid_gt_kgid)
 			seq_printf(m, pt(Opt_fgroup_gt), tbuf);
 		else if (entry->fgroup_op == &vfsgid_lt_kgid)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-b4-ima-show-ids-75961dd6fcc0
