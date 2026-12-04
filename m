Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398985;
	b=g0rtGKQ5Z5pIIf7XBLnv+NRwuGPxfCsZqyB1eIoPsMvXT+IGOMf8+ChAbBkIyPZvsHX5
	 6Fn/OB2ezimIwuFYSK617hRuOZfXP2Vngqu3FUbhrMnriqSCIF+wzoa1uYMxBShIJkB6L
	 Nu2xUILeop0XDKWmf/hw7bjRuvA76+eFCbzpR2rtLyf8p0np1iRQWy6G7ZS+PsDMdPEZg
	 C6ILXFP4g++FlyzD+6f3TehyGLkLyi8VqEx1lqDTQPOQhe6FdRnF+pQNVB5dpvLm+6mwJ
	 sqmVH/qT7BtsSECGjt7KctZqcTqf0rfRLVlHSmwW8DID5ZUx0EjAdI7iyxRzc5HXLKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ZCw/LVhdZt4ganSm3xLQUasLPHlqlUubqO6Xj/kjjU=;
	b=DuoZFMXw6tNW46iTE4vO5ms80QmaSJUnShLNCGdQlXhqlAyw/kkcaOY2Fr8Gvb0In9Za
	 s1OEguz7VwdShgK5J880lzwHWednpjIczR79s84MqBlZsLoNqdv6HYP0MzCD2Il5tKXwo
	 6PTVHA2sbhxpdPjqLKbuxUDfYgnzv29ZSQrEUK2nygBpZIOtaWfh+O1gmUsNDpFb24W5P
	 pmvkIHSuGUntC9FSclzVOKnZxkszx9RKezt9MXGq+qTYIjuXg3oRxGQgTI/fGa0HDpo4V
	 y6VQUq9BAqjudRrC8KPFIHUEMnhoQ0uc+twxE8902RwS/bnoCMq8VTb7TpJ115H3+HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5NNeqJJ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E98606A33F
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 15:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E98606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5NNeqJJ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so7787055e9.0
        for <linux-integrity@vger.kernel.org>; Fri, 04 Dec 2026 07:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398984; x=1797003784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ZCw/LVhdZt4ganSm3xLQUasLPHlqlUubqO6Xj/kjjU=;
        b=K5NNeqJJcECozUOrXJT1OAzYI9T266wqFXGsNEI0bH1xij1XD5N5fPMTrw8b7HXe5G
         +9lJH3uahWHRy0WSe7lxzOwODUGnHCkymcLzmhNoW/LnjX5Ty1BZKgDWWTUZeeAWa3hX
         4+IGDh6PAw+xrjTxrds9h/Srx9pTEByuLX+JcqGNB31yCkZKobM4g8iL865w2y9KvpGV
         rDT3DmqP1i+bpmQ3Ep/moMZA0OZZrZ3mkt//VwCLn54mOkC6jI1v8DSKnxAEkbW5NoH9
         DY/QJG7uMZ3yu7G9F4CaCS08foJTmgxnWkhOzoJa0ykpqTZMHYHgFqkGCWr1PQXBQdsn
         6+eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398984; x=1797003784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ZCw/LVhdZt4ganSm3xLQUasLPHlqlUubqO6Xj/kjjU=;
        b=WZ4qlntH2iA8RySxclMdbLPFfQMgbGcgMgFBpWEgh2wCJ9hzGtpvPzBjgk3OamL4ZD
         TD5ErUZB6i7hE8j3/HlV3idKptEySVzYU46zLIy8puC4Wr79+tCPRu4COvN5IiwDvP8A
         lVvQdzS6lZnSqQNsljjXWY/7GrN+xlhuKWYbWxmTyNPOmDC/Qrdgwn/Nag5DfcCcUtjt
         zgCDDmiDRLMk+OdQ6NZM+T2JSHnAJxCCwgpb8SnqGvgwizg1jbo+9VkV6hlBUf8Ks2Eq
         FbdM48ADC5B/o2mimlfTDw8y3X2Qwy9FVeN+8P6eF+f61LPHFsFIsRenF3LmRBvNmP4O
         PKCA==
X-Forwarded-Encrypted: i=1; AL+hErFGq/92DMBBeH89O7Azh7nOUwo91vj2ah+Y3LQmwdn6J7bmJs2BBtigV3DWXjZef1C4U69TXrmEEKQL7sXaRWQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qOByGFZburL57ElcqySv/gGGgnDjHTLZq2dC8y/faY3/+ATCz
	kypBcbo/EfnCh1Bv8QQLfqkd5a9Q/z6MfFF8s+8CeoYf3zC9+vr2EHD3
X-Gm-Gg: AZFdTZdzAq3Gr7axe9BUiR727SZAsR+lHq+VL5UaszeUP7egIdOlynTKGb4pjjSzRJi
	0bW1nYWRxtBOCG1bNw8Y067Yna2xhZRNfbiGvIRxV8QHuXsOHbxfxDIIA/KzUM119SeviAJ5cYz
	+HnD35xAMSKpH9M2UNeBeQv8dDyT0UcaC1hM29sLLJDsrfm0ys33jAbbnZ+CzSGtouTaz1BPI16
	I5ieznHeJUN8wq0xf4WbtTwHvJWpNvIiInPlgQM5pvVytu1kw6bpcNXJ3FtbazaTN/0B4GdsFcB
	OnT0kLU+6jfSdp6T3SpNAo+JGlz4wU2yOOSQnec5KAxFQEJyonFNwm9tg0q0nzfSDwJb3wblqvx
	Uq2PAhqAotDqsb6u7fsGkVC/mnKAWgenoE3VhoRV9f4+/C/QnA+oJ66TOyurvIqTKTyFrYJDtVm
	uejcVBvQHWJ0f8qFDYSjfFDR00C6p4dhvZWi0ytzcdIUguUSkChp2IiIg2hzN3F7H7H71DCysLl
	Lw8mX05K3h4MdK7kC6QsgIn6JefsXFRYYTmbKysFtv7bhgq9w7j8dEDmO/aLs+/3ikRTfpZkNWG
	GSQTDldVCkIFguzaUymQb7zUwyYjNX76bfxn/MLoHdHhw1k=
X-Received: by 2002:a05:600c:34d2:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bbeb6ef054mr49936735e9.4.1796398983474;
        Fri, 04 Dec 2026 07:43:03 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:03 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	bpf@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2 bpf-next 3/6] bpf: Don't allow the IMA hash helpers on hooks with the inode locked
Date: Fri,  4 Dec 2026 15:54:33 +0000
Message-ID: <20261204155438.1413411-4-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
References: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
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

The bpf_ima_inode_hash() and bpf_ima_file_hash() helpers are allowed
on every sleepable LSM hook. Both take iint->mutex in
__ima_inode_hash(). IMA itself takes iint->mutex before the inode
lock: process_measurement() holds it and locks the inode to appraise
the file. IMA also holds it while it sets security.ima in
ima_fix_xattr() and ima_update_xattr().

So a program which calls the helpers on a hook called with the inode
locked can deadlock. On inode_setxattr, inode_removexattr,
inode_setattr, inode_unlink, path_chmod or path_chown it waits for
iint->mutex, while a concurrent open of the file holds it and waits
for the inode lock. On inode_post_setxattr it may wait for
iint->mutex which the task itself holds when IMA sets security.ima.

These hooks are in d_inode_locked_hooks. Don't allow the helpers
there.

Fixes: 27672f0d280a ("bpf: Add a BPF helper for getting the IMA hash of an inode")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 kernel/bpf/bpf_lsm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index 608d188ffe0e..6c79d4786f67 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -207,6 +207,7 @@ BTF_SET_END(bpf_ima_inode_hash_denied_hooks)
 static bool bpf_ima_inode_hash_allowed(const struct bpf_prog *prog)
 {
 	return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id) &&
+	       !bpf_lsm_has_d_inode_locked(prog) &&
 	       !btf_id_set_contains(&bpf_ima_inode_hash_denied_hooks,
 				    prog->aux->attach_btf_id);
 }
-- 
2.43.0

