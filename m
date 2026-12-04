Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398986;
	b=IA0YYUQnGPk9hoB3sDhuwITBp1sRU6d2Yg0GJ9IxkfHOtSd/pFGwmUH+FTOMGGdn/OId
	 lnLPMx0n7lk54rHH8/nlArfhSWiQIzX09JvxveIcK5x5hPDJppxcS0pSFJQ7z4JOWX91n
	 WYhYJd2Ad10/LWstt62sgDSdqUAmYfYdGxSe54xXW24PNO+ubtm2e5gwcqgWHja4qjXiw
	 U4ib6IDBydOzUGAoi0xE/Hb2tNG3Js3jAsdoCZJ8BlhtfzV4ybnGLR5i6fugFbaMdS92h
	 8qBK8tnDieENCgxaD/gLNuXxuTkVFR5VArI64V9mfOf54os9GOwVjMPZXjpq+IGPNWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QeUupYGwBVYxT52t0dwWBaIc+eOo/1B0RZxf8Xu+Bj4=;
	b=ttOP5SbhgSIKfC7xD8M6yKa88dx5y3NK+79iXHasXi+ers/IvSs8WiNXu/JAE307OADy
	 RuRj/23HdgGIrbfsnk9jgb4V0sS03pCivGRSDVKsTjeOQvSMjimR3iLLiepCpAdBlnCFi
	 wppZANNPF1YQWOXDbQkIyv9pCZthRkk+H283uGZkT5gcg9H5O0tkFePk+wsBOV+waGuWl
	 FPGrFs+ERlpyJM5886Qbrafaqf4BShUqNKHhLx4k0wWE76o18KHil0DkoRw0306Y3NIsy
	 NhDXzPeIjjjpnqmmlK/sIRDOqyXuimCwZxGvK7IuxjjdVE9wnVQj5q2i78RHkEm7jLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbO0+nam;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CE0606A6B9
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 15:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CE0606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbO0+nam
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso18970835e9.0
        for <linux-integrity@vger.kernel.org>; Fri, 04 Dec 2026 07:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398985; x=1797003785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeUupYGwBVYxT52t0dwWBaIc+eOo/1B0RZxf8Xu+Bj4=;
        b=YbO0+namKT8t/iYXvbSy5ynTgnvPEnDx5K2WKG83/+75U+e9BfTSevY/n2YCi5iHhJ
         aoqCF2ApXLa3uZpDFzL553MbJ5XRUb0KoLHZNYWRrATF5twA6E8PHSDBupRzHQwZmpkd
         NDc4LcxlPG7onI99eZqO1XK5HWDzbNdrwxqPJdR+aplUbZpHAT3GEoWCB8KGzMG5dsx1
         87PjrIc1TG0chjKijnq6Pa+KoxmVK4VOvlIkY4wdzRhuRQzaWAXGiIHMwm/41x8b+/IO
         YuHjgTgBsR5I1kmNQpkiFffT8iu0BTKp/GXVxRuw71Lw817DmdDkMgrAg1hcRv8b9524
         3lzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398985; x=1797003785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeUupYGwBVYxT52t0dwWBaIc+eOo/1B0RZxf8Xu+Bj4=;
        b=FxhI8Elq83gC4rqYWRDKqSrCM6yWOTCal8OsYgYpMyw/QQB0Wz2sMT20ZgoCrdCA6q
         gxfNmPVJO8Tz9dpdPbjaXcXUN/svRfn8pnCViI326s9wXlolsmFshY8D4QoeguMhs5u4
         guRWS0S5UP6+AmYj+UgxwEJY2cWsdAwugqqlKj4UsVeWAieqlW+WNM79aMiTuS8yh1V8
         v+YTqnkKIn+ZVcHX0OdFyWJjfx+ikctQq7hAZYuF82D1yptvG1/uwVNl1UveU/4vXX7l
         r5zQN/cvFXfKe9dsvbrpLVmCjxKmm86OgzZQGFbWM6eHhDycMzT3VmPN9sOJr4oh1wBb
         wgUA==
X-Forwarded-Encrypted: i=1; AL+hErHfgoIT62Oub5nbm37OPeAe5dG1RqjWMzTuB3Q8ObO+ySvjsstkk2cNfjYxh0Y2o1mS3RDCyFwzFm0q0NPgfJM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/R2nsyrnCTtWIAcv+7Zm6lC0dMBsnNE94ghMvN4Fd3LKiR7LQ+
	zITEKaRyqfJkx26oKVn7ok186x4Qwvj+7WZozfP8FvffjNim/0ugR0Vh
X-Gm-Gg: AZFdTZf1M89V0XMzYxS7IVA4vbhhuu3/XI73rqv+aVcw205a7FOHsdk1zmxe1abH+mq
	++pFt1IZgyHc/7C9Qu26HarNZk/bW1dYrfZDZxSc6X3TEPB1SwcXcaORKZa6U4Wxhrq5IeuHM+l
	kq5oI61XIPSoMmvtIsMqsqx4NMIhDyr5YaEKxLm99fYRN6CEFkgv4w2ZCMd1g851RfMkq4y65Nq
	hLLLnw3CfQV/D6cAzcilPNu+cewLQUAZpt5sggAIwCqBfKBc4H7BR5V3+NQArYWZ33Lh0by9h7v
	Ie1jxjM8ATVGEVGEWO7I2x/Wf51UWXb3D60vxRK91rMHuPEZV/6j8ONLglwwUgdGZHktL0gzsB1
	K9OTdzNKZgxAF16oiqKLX2oFgHNv4ceqCyQNjTgD0zp+0q4tU67+tNENyppoko9OlvqhZbsse9a
	N8H6vfxI4cLzOYJdUJpZ5DPktzjNFxe6Q4we1NJig2Rk9oZxIhSa9d4s9Cm8xHi/LjsST4FyiYo
	X5j/tBgWhNe+Zcw0hTboCun8vlGYSGDoiCwIb0zq2jI5qRR2GWWLIthXbrnfwx34Uc0poMGjUhh
	/8FlUFuNhGK+EdPfzoUSvCvSD/IuzXug0X5RbaMvxUSoLZG3cSd8xxk0tajeQAsrjM7a
X-Received: by 2002:a05:600c:628f:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbeb88b99dmr50559295e9.8.1796398984747;
        Fri, 04 Dec 2026 07:43:04 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:04 -0800 (PST)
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
Subject: [PATCH v2 bpf-next 4/6] bpf: Let sleepable LSM programs attach to six more inode hooks
Date: Fri,  4 Dec 2026 15:54:34 +0000
Message-ID: <20261204155438.1413411-5-a.s.protopopov@gmail.com>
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

The bpf_get_dentry_xattr() and bpf_get_file_xattr() kfuncs may sleep,
so only sleepable LSM programs can call them. The inode_mkdir,
inode_link, inode_set_acl, inode_remove_acl, inode_file_setattr and
inode_copy_up hooks are not in sleepable_lsm_hooks. So a program on
these hooks can't read an xattr, for example to check a label kept
in a security.bpf. xattr before a mkdir or an ACL change.

All of these hooks are called in process context and may sleep. The
vfs_mkdir() and vfs_link() functions call their hooks with the
parent directory locked. Cachefiles calls inode_mkdir with no lock
held. The vfs_set_acl(), vfs_remove_acl() and vfs_fileattr_set()
functions call their hooks with the target inode locked. Overlayfs
calls inode_copy_up under its own copy-up lock of the inode. Add the
hooks to the set.

The bpf_set_dentry_xattr() and bpf_remove_dentry_xattr() kfuncs lock
the inode themselves, unless the hook is in d_inode_locked_hooks.
For such hooks the verifier replaces them with the _locked variants.
Add the ACL and file_setattr hooks to this list, otherwise a program
which calls the setters there deadlocks. On inode_copy_up the setters
can't be used at all: overlayfs would try to copy the inode up again
and wait on the lock which the caller already holds. Refuse them
there. Reading an xattr on inode_copy_up is fine. On inode_mkdir and
inode_link the dentries passed to the hook are either negative or
not locked, so the plain setters are right.

The bpf_ima_inode_hash() and bpf_ima_file_hash() helpers take
iint->mutex, which IMA holds while it locks the inode or sets
security.ima. The ACL and file_setattr hooks are in
d_inode_locked_hooks, so the helpers are not allowed there. IMA may
copy up an overlay file when it sets security.ima, so don't allow
them on inode_copy_up either.

Co-developed-by: Daniel Borkmann <daniel@iogearbox.net>
Signed-off-by: Daniel Borkmann <daniel@iogearbox.net>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 fs/bpf_fs_kfuncs.c   | 18 +++++++++++++++++-
 kernel/bpf/bpf_lsm.c |  7 +++++++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index a512d449b54d..6021e9f60ad2 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -527,6 +527,15 @@ BTF_SET_START(bpf_inode_init_xattr_hooks)
 BTF_ID(func, bpf_lsm_inode_init_security)
 BTF_SET_END(bpf_inode_init_xattr_hooks)
 
+/*
+ * Hooks that may not set or remove an xattr. A setter on the overlay
+ * dentry of inode_copy_up copies it up again and waits on the copy-up
+ * lock the caller holds.
+ */
+BTF_SET_START(bpf_xattr_read_only_hooks)
+BTF_ID(func, bpf_lsm_inode_copy_up)
+BTF_SET_END(bpf_xattr_read_only_hooks)
+
 static int bpf_fs_kfuncs_filter(const struct bpf_prog *prog, u32 kfunc_id)
 {
 	if (!btf_id_set8_contains(&bpf_fs_kfunc_set_ids, kfunc_id))
@@ -539,8 +548,12 @@ static int bpf_fs_kfuncs_filter(const struct bpf_prog *prog, u32 kfunc_id)
 			return -EACCES;
 		return 0;
 	}
-	if (prog->type == BPF_PROG_TYPE_LSM)
+	if (prog->type == BPF_PROG_TYPE_LSM) {
+		if (btf_id_set_contains(&bpf_fs_kfunc_lsm_only_ids, kfunc_id) &&
+		    btf_id_set_contains(&bpf_xattr_read_only_hooks, prog->aux->attach_btf_id))
+			return -EACCES;
 		return 0;
+	}
 	if (prog->type != BPF_PROG_TYPE_STRUCT_OPS)
 		return -EACCES;
 	/* ->st_ops is unset during the cfg pass; enforced once it is set. */
@@ -563,11 +576,14 @@ static int bpf_fs_kfuncs_filter(const struct bpf_prog *prog, u32 kfunc_id)
  * should call bpf_[set|remove]_dentry_xattr.
  */
 BTF_SET_START(d_inode_locked_hooks)
+BTF_ID(func, bpf_lsm_inode_file_setattr)
 BTF_ID(func, bpf_lsm_inode_post_removexattr)
 BTF_ID(func, bpf_lsm_inode_post_setattr)
 BTF_ID(func, bpf_lsm_inode_post_setxattr)
+BTF_ID(func, bpf_lsm_inode_remove_acl)
 BTF_ID(func, bpf_lsm_inode_removexattr)
 BTF_ID(func, bpf_lsm_inode_rmdir)
+BTF_ID(func, bpf_lsm_inode_set_acl)
 BTF_ID(func, bpf_lsm_inode_setattr)
 BTF_ID(func, bpf_lsm_inode_setxattr)
 BTF_ID(func, bpf_lsm_inode_unlink)
diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index 6c79d4786f67..c4b626b0dbda 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -200,6 +200,7 @@ BPF_CALL_3(bpf_ima_inode_hash, struct inode *, inode, void *, dst, u32, size)
 
 /* Hooks which may be called with the inode locked or with iint->mutex held */
 BTF_SET_START(bpf_ima_inode_hash_denied_hooks)
+BTF_ID(func, bpf_lsm_inode_copy_up)
 BTF_ID(func, bpf_lsm_inode_getattr)
 BTF_ID(func, bpf_lsm_inode_getxattr)
 BTF_SET_END(bpf_ima_inode_hash_denied_hooks)
@@ -349,18 +350,24 @@ BTF_ID(func, bpf_lsm_file_open)
 BTF_ID(func, bpf_lsm_file_post_open)
 BTF_ID(func, bpf_lsm_file_receive)
 
+BTF_ID(func, bpf_lsm_inode_copy_up)
 BTF_ID(func, bpf_lsm_inode_create)
+BTF_ID(func, bpf_lsm_inode_file_setattr)
 BTF_ID(func, bpf_lsm_inode_free_security)
 BTF_ID(func, bpf_lsm_inode_getattr)
 BTF_ID(func, bpf_lsm_inode_getxattr)
+BTF_ID(func, bpf_lsm_inode_link)
+BTF_ID(func, bpf_lsm_inode_mkdir)
 BTF_ID(func, bpf_lsm_inode_mknod)
 BTF_ID(func, bpf_lsm_inode_need_killpriv)
 BTF_ID(func, bpf_lsm_inode_post_setxattr)
 BTF_ID(func, bpf_lsm_inode_post_removexattr)
 BTF_ID(func, bpf_lsm_inode_readlink)
+BTF_ID(func, bpf_lsm_inode_remove_acl)
 BTF_ID(func, bpf_lsm_inode_removexattr)
 BTF_ID(func, bpf_lsm_inode_rename)
 BTF_ID(func, bpf_lsm_inode_rmdir)
+BTF_ID(func, bpf_lsm_inode_set_acl)
 BTF_ID(func, bpf_lsm_inode_setattr)
 BTF_ID(func, bpf_lsm_inode_setxattr)
 BTF_ID(func, bpf_lsm_inode_symlink)
-- 
2.43.0

