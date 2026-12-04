Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398988;
	b=hTXXaj+ZSeCrUtu9zZl42Kn0A26rv2kKQME19gn4jnrtQB3upA3k6RymPsLNySO4zVFC
	 oTjcyaZmuKib0xnMOw+fJ3C5jmjQzrDthXdf4R0SleHGb7Hp21S76obHU1rtweOWm5Lv6
	 grxi86RxEtAxea7yHp3T3UYNMpbQkduntwHM4+YK4G4mc4y1oFezojYMqViTXIKvnWYDY
	 5yxPY0SgjucYHZMd8WcGqZvqMF7lXsp1y1G7W0xGB1M+0c8+lDZiPqKMKiTwU98d+d1jH
	 2ZWRzCvVdeiLOpw/7f+uBzxMMp/eA8y9w4D97LuAbW0RLxiIU5JNpQyzodTb7E9R/aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s1kytqHyW3NAtOi+ladnDJ0QouNCWDGMny3X8BxdHEg=;
	b=roZhFKOK1zVSuOC86qc+XtTY7s4E6bRELC1nPfdTY7k6bbr5mpSxbN8uP2rqCjKRh4Ez
	 L9s27GgdEPG5NgDWA1nmi4ejGBhAC2BeVwwiDRe+LlHydj9MaH0P0ZA3u98YrQbLqW1G5
	 QfJdk2B2iRH9YicxM1YP772AAb5sddBU/FkXn4g1AcXyraIEqqWa6XyLkbcRRj3+9397y
	 cJ4+2iy4vZSq1C1IQcT2tZEIWaCP+1amjOjeM+5wqHKag2jGN9WknJv9yhkleNHevxwxz
	 i63jXuYg1kfPvYlF9hcByWOvGzegcVkT9Sxs2R/9CpQQ52No0ayk+XN6FujXPuY/wsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJkshtzA;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86195606A691
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 15:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86195606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yJkshtzA
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso10581055e9.3
        for <linux-integrity@vger.kernel.org>; Fri, 04 Dec 2026 07:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398986; x=1797003786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s1kytqHyW3NAtOi+ladnDJ0QouNCWDGMny3X8BxdHEg=;
        b=yJkshtzA8rVHwlCQquoTw5gE/H5ExTHdgUM6SntCoytvFFgF6Ot8eUHk7jhAPpdrAd
         G0m43GBWSthsS3Ih673pgWq9s61OojHCSy2mJCxb//RAHJ7O/r4JH62HO5/4y8JQWfHy
         CR+MfQuB9bgMbxZJorhJXRdBMI/arUzValruMwDXPzxeLP6uah8cAdxpYKnFP8SrhNV4
         jZ73tZ567C23Y7qfDxqhS5Fe492u4sknLIDWr3uj7T8aHJ8sm11PEH4f4mEtcot9P3Lb
         gjUedG36FVn2GiGN/98vFoHXI47Qwllmcr6VWl9RlTRptKYcGq5Aj4p/dqKu6gAixhte
         HSyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398986; x=1797003786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s1kytqHyW3NAtOi+ladnDJ0QouNCWDGMny3X8BxdHEg=;
        b=gf276NlZcijPJ2C5AUSJnC4SdvVxAkEH6SsA40xderdo+slNEeHtIY43nfyUBPLCT0
         T7Yq7xlTJb9lXPrLZ2QvhyrEhZg9yQPuTwIjeQuahASuACPSipZSkulHjvQzwxgwXIpl
         V6IAAgTItrXru2buuJZqwrKB51VNFfQ3qopoBqrpgqYkgSIfraQbojXBA0BJcCO4IfTX
         8e0uISFGMvOvRCQQwprN5/SwVV6ue89uXkUhciZkxohibHoKKsf2mZ6SI/CujumCeJWe
         C+WjbjknDvw8qVoUH/ePBX35AswBdn1gKs/cykFZfE5vDujMFcCgDUxu1wMecP9+BTez
         Zi+w==
X-Forwarded-Encrypted: i=1; AL+hErFed3xLvxAwbmxUrXqP3OrbqfBqrzBy/rGROLWODQULDpuF77/2KgdEzIg6fQT1DDNheLY0rzTIFHfkJ1G4oF8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OdG7iuukJ14m5DjTPhGb7/HUZEZxXVFOL/ObB3aDg44Hak3xU
	iv1FZMtNI1/nl9CmsCi5nyiVnwP8zYy3k91poOvltsyuY/056ButpYEP
X-Gm-Gg: AZFdTZfnuKaP5D+k+FZPAwCntA+a+iNgEADIonslgFORIWPeuvd9FYsw1LBKLDXvVCZ
	bA+2NzY2dfMVGo3uvpI2WUdi9FnkIpJHqwRXVEuRrZ+QzEOphFKFptiGcWlIOQSxVzxp5eOseoI
	jbNgHut68LY5OrpZEvhPrs6+V+KLNAyXw9c6Rjl22n1rmR1RpI3NjO/Zm4FFBFRDWdUnunzv+ll
	cNdkn3d0PSRwlq4+uM6zOJztuLj6y0xYmjc+aTVdQBQSTEq0ybzv0FtTYw1yamxuoAhwyrFOSEs
	MHL5WRJexyELwZEnPGznHQcz3SyiEJljrqJ/Nk29sHbI07/+6wy4UZFoMaO9If8tyQRELY//vdH
	1Uws2F48Nydejb4QJRk00+Bet5GWeosSn5lc7v0DY5/0XAV18KsF6UIvb2S89ezCM9nDuRdyTYl
	Gy1kMyxWuCcD4+XvTa4fxmTsfPzV8SFaG0HWQ8Em0BCJJBwbjN+/V8FgUyWd7YPQlU+nUjbuiK9
	ztu9UlViTEqWqLY6u1U+L+ZhE9pKacp5F6bR0S2B7NqwSyIgGE5PvRAf/oe4cGNiMM81ufsJi7m
	K/LvVhVV0H9U16hchqREzo6xLj5UAlPnR/Ab/d5aOqXZd6O+m2jsWStEJmUKW7BVJKIF
X-Received: by 2002:a05:600c:1f92:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bbeb850f9cmr48567245e9.10.1796398985966;
        Fri, 04 Dec 2026 07:43:05 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:05 -0800 (PST)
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
Subject: [PATCH v2 bpf-next 5/6] bpf: Add a bpf_get_inode_xattr kfunc
Date: Fri,  4 Dec 2026 15:54:35 +0000
Message-ID: <20261204155438.1413411-6-a.s.protopopov@gmail.com>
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

The inode_create, inode_mkdir, inode_mknod, inode_symlink, inode_link
and inode_rename hooks get the parent directory as an inode and the
new entry as a dentry. To check a label of the directory, a program
needs to read its xattr, but bpf_get_dentry_xattr() takes a dentry.
The only dentry of the directory at hand is dentry->d_parent, and
the verifier doesn't trust it.

Making d_parent trusted would be wrong. It would be trusted on every
hook, and many hooks don't hold the lock of the parent directory. For
example, inode_getxattr and inode_readlink hold no lock at all. A
concurrent rename can then move the dentry to another directory, and
the old parent can be freed while a sleepable program still uses it.

Add the bpf_get_inode_xattr() kfunc which reads an xattr of an inode
through one of its dentries. Xattrs belong to the inode, but some
filesystems like cifs build a path from the dentry. So take a hashed
dentry with d_find_alias() if there is one. An unlinked file which is
still open has none, so take any with d_find_any_alias() then, as
inode_doinit_with_dentry() in SELinux does. The kfunc doesn't change
xattrs, so the setters still get only the dentries passed to the
hook, and d_inode_locked_hooks stays correct for them.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 fs/bpf_fs_kfuncs.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index 6021e9f60ad2..4e2b371fd0b5 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -169,6 +169,38 @@ __bpf_kfunc int bpf_get_file_xattr(struct file *file, const char *name__str,
 	return bpf_get_dentry_xattr(dentry, name__str, value_p);
 }
 
+/**
+ * bpf_get_inode_xattr - get xattr of an inode
+ * @inode: inode to get xattr from
+ * @name__str: name of the xattr
+ * @value_p: output buffer of the xattr value
+ *
+ * Get xattr *name__str* of *inode* and store the output in *value_ptr*.
+ * The xattr is read through a hashed dentry of *inode* if it has one and
+ * through any dentry otherwise.
+ *
+ * For security reasons, only *name__str* with prefixes "user." or
+ * "security.bpf." are allowed.
+ *
+ * Return: length of the xattr value on success, -ENOENT if *inode* has
+ * no dentry, another negative value on error.
+ */
+__bpf_kfunc int bpf_get_inode_xattr(struct inode *inode, const char *name__str,
+				    struct bpf_dynptr *value_p)
+{
+	struct dentry *dentry;
+	int ret;
+
+	dentry = d_find_alias(inode);
+	if (!dentry)
+		dentry = d_find_any_alias(inode);
+	if (!dentry)
+		return -ENOENT;
+	ret = bpf_get_dentry_xattr(dentry, name__str, value_p);
+	dput(dentry);
+	return ret;
+}
+
 __bpf_kfunc_end_defs();
 
 static int bpf_xattr_write_permission(const char *name, struct inode *inode)
@@ -506,6 +538,7 @@ BTF_ID_FLAGS(func, bpf_put_file, KF_RELEASE)
 BTF_ID_FLAGS(func, bpf_path_d_path)
 BTF_ID_FLAGS(func, bpf_get_dentry_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_get_file_xattr, KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_get_inode_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_set_dentry_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_remove_dentry_xattr, KF_SLEEPABLE)
 BTF_ID_FLAGS(func, bpf_real_data_inode, KF_SLEEPABLE | KF_RET_NULL)
-- 
2.43.0

