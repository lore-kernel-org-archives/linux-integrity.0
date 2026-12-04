Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398984;
	b=dUe/sxC5CyprncnZKxz/Exi7XLNvDcPnXzclif/ERPj/d4NLX2ynkFYRBHeokA5GjVG2
	 D7K/TUWhthCCuOjEItjRftpL6x24/SRckmWc/coNFmXkKIoIrlaH1+/r80Zxi6/1+WIUV
	 Rj4pcpgR4P5DfpyZC9zzJJCpV4wYwln5ep64b3HyFvcq8rqHQVRLfhmIk4C6OvyqAjGzg
	 QJK7zMDkrZ7wnLKDDpRLNmXszEx5s5TTANIZmDVClD4GyAV8J/hYMdS+Mjabu53KeLj6F
	 VFeaxXY9C4V5+qrcQx0rb/ZiX+jKYs77tdLm4nYnRJ/cYJSRGVfllSFcsmGCo822n1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jQjtcxkuG9ynMIzikR5hS7WsoX0qsyZd2qLNHtkaFso=;
	b=IsGFlfqyyxHYCJszKbHjOPsP893rMP96ES3KK5dtT0yrozFstBDOMH3PpyYgrbCbMrwJ
	 JGLiI5ebGpW7zsQH43e7+0Ks6ep6oDQlANyNzQfESfo5q7gTcfI03+UtXNB2hHxYtZ8w+
	 uc+kcaWl16q72BGnI4ynWLMgnzXD4IkDr97DL1+gKkrQA9wx6kOA2RYmzGFiGotJrbUEx
	 XvwvbNd1GKBQdp3bKPWRrwYpW0HZKKNFKTrHk/5u0j/3Nkoks6oWvcTJoTvx655Qd+F64
	 p5BszPOCxyCEyOo8pk8OJxtNDJIuiL+RNkWDSqKrddIuGgdB/0aqWtGWnPrVFynPBDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVWWPD+O;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF70A606A690
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 15:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF70A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVWWPD+O
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so7630095e9.0
        for <linux-integrity@vger.kernel.org>; Fri, 04 Dec 2026 07:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398982; x=1797003782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQjtcxkuG9ynMIzikR5hS7WsoX0qsyZd2qLNHtkaFso=;
        b=GVWWPD+OgrIwWgiLVMiQrumiwEDnYCcfa5NCY13tq5HiCIorgwY8dFk1kNxh1oW/Ha
         H10X3MpmGREeLYlFKIIPhOd7GQpFh30R/qiSnk0qB+WvErereTio2YX7We2CPQFu3icD
         G/NFcGq/IC7Xv+MkfFzcBKvC6o2vR7qgQdINhxyMuBYH0KEXr5lA9hmKwE42nBgnmtF2
         0OmEr5E4P7HK+O8G0FEFM84ryJTaFa3Qltmq4vayknRNReMb7R2PseAAu5RXd5nVKhaf
         CV1m8wXInJxbc5VxsQXTj5E4JLLI46SBlVzVA2r8wmeXVxyzLZDynxcBBN9p6ca+XwOD
         RmXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398982; x=1797003782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQjtcxkuG9ynMIzikR5hS7WsoX0qsyZd2qLNHtkaFso=;
        b=Dnc/0Vz9ILm2LWI1OEyApYBDXlxx01S3Ggk/D6LnqTQXQeCszhoKONgKvhOs+4MYlJ
         phZZpUhrscUxi6UNQiN5Bu9ncu5+Hrz+dqWvAvUvLEoNI/uZJE035gl4FVhX3XKYU2IH
         nA9CbmXMqzdE9khsGAkh8yAWLkHmmcrCbqmjIB0/hnqGFvsikwaCkxZI4L13ln/pCMtY
         T62NN+im+6f3/IS7/nYca0XTwssETQQKkOfX8g8QwgeYYyfzNgUrjH3e5T9nz9Fy0eOF
         331PjTKQsXsqvCiY6Lswq8W1lc6z/hq1pufDuBiVrZsQhdIi14Ur2utNlaBFiGg37qtR
         XS1A==
X-Forwarded-Encrypted: i=1; AL+hErHVkV80/IuWqEM4YM3vfL9MSQgH0DI0HFZyH/ha8nZYADcF1Do3+DzaGleofpAgN4ONbW1cKq6hCtjqe/Zokts=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fTC+JdvCFAM3WK4QjRvnASasSMwqNzEkVngl5ZwtTdM5Cg+Lm
	BMbHvcRpw/WLNR1GyxoFgx8f4jciEUbnFIE2D+HNLbYXtti3q2JezEo7
X-Gm-Gg: AZFdTZfrUBF355f7AtDV4z1U3vQ6gWasYvnHYbb55FnHkRTUDHTXrW9NwXm2vJATd7e
	g6imts0VCF/Ciu+Ptiz4aXNBMk4Y9AiGl750dWOvqXny2UM6eBZWxt//2W9EDHM7JofU8CctAKW
	OBU9LzXmgoGfGPqj4y9uNNRIZcgOo8uEXGkC9FYrt0xEQImRe1FkJcI2WsT6/Diy5wa1yI4dDBe
	kMkp2ufVxxY12bU3uWpCrQIPtieT+VMImz+DI4Aq1FyEsk1cebpuvPc7PmFtFqdqC3YWVzuViXD
	oyOy4kVQLPJnt98jjf2Ayrs9V7c/Bbosg2V0qYPNRP5qVHZHQDfa6s3KOqVl6XX+9GIyJmLfRAl
	KPph/dyrB92cFmQNBJ333xfl8BMGCGWTTa6nmhNateh0XCgcKSjiu/XlnSvpJmWnOQ+S23qvvmE
	dIQx2UzYflAw42npyfAWRTtbhozPUcz6qla+97FTaJXr8FapNd846K07ewAW2QJ9590imQfrqBD
	MV1Ms4P4OaWX2fWRvSh3q0dQz6Hswg9L1swfTAyZD8iGSF51c4ielMwi4dvLBcmNHSB6AK8w6F4
	qRUVztZ/IHOrW/gp+XbfPIFBB381NVejP24udb0GlLcs0TSximdyfKAWD6FtxjYF4aML
X-Received: by 2002:a05:600c:e54a:10b0:4bb:7757:fe58 with SMTP id 5b1f17b1804b1-4bbeb8d4973mr31288105e9.19.1796398982113;
        Fri, 04 Dec 2026 07:43:02 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:01 -0800 (PST)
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
Subject: [PATCH v2 bpf-next 2/6] bpf: Don't allow the IMA helpers on inode_getxattr and inode_getattr
Date: Fri,  4 Dec 2026 15:54:32 +0000
Message-ID: <20261204155438.1413411-3-a.s.protopopov@gmail.com>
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

The bpf_ima_inode_hash() and bpf_ima_file_hash() helpers take
iint->mutex in __ima_inode_hash(). IMA takes iint->mutex before the
inode lock in process_measurement(). So a program which calls them
with the inode locked can deadlock against a concurrent open of the
file.

The inode_getxattr and inode_getattr hooks are sometimes called with
the inode locked. EVM reads xattrs with vfs_getxattr() to update
security.evm from the post setxattr, removexattr and setattr hooks,
which run with the inode locked. And nfsd_setattr() locks the inode
before fh_fill_pre_attrs() calls vfs_getattr(). IMA also verifies
security.evm with iint->mutex held and EVM reads the xattrs with
vfs_getxattr(). So a program on inode_getxattr can wait for the mutex
which its own task holds.

The hooks can't go to d_inode_locked_hooks as most callers don't hold
the lock. Don't allow the helpers on them.

Fixes: 423f16108c9d ("bpf: Augment the set of sleepable LSM hooks")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 kernel/bpf/bpf_lsm.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index 1e2acb7581e7..608d188ffe0e 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -198,9 +198,17 @@ BPF_CALL_3(bpf_ima_inode_hash, struct inode *, inode, void *, dst, u32, size)
 	return ima_inode_hash(inode, dst, size);
 }
 
+/* Hooks which may be called with the inode locked or with iint->mutex held */
+BTF_SET_START(bpf_ima_inode_hash_denied_hooks)
+BTF_ID(func, bpf_lsm_inode_getattr)
+BTF_ID(func, bpf_lsm_inode_getxattr)
+BTF_SET_END(bpf_ima_inode_hash_denied_hooks)
+
 static bool bpf_ima_inode_hash_allowed(const struct bpf_prog *prog)
 {
-	return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id);
+	return bpf_lsm_is_sleepable_hook(prog->aux->attach_btf_id) &&
+	       !btf_id_set_contains(&bpf_ima_inode_hash_denied_hooks,
+				    prog->aux->attach_btf_id);
 }
 
 BTF_ID_LIST_SINGLE(bpf_ima_inode_hash_btf_ids, struct, inode)
-- 
2.43.0

