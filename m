Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398989;
	b=XKtt3CDDxFcMpRCrtJGx/C/C0l8OlT4j7ENxPaVQ+/LXpeum8bxuWMQlw1R41XVVGLJ8
	 EqqmLIICYzmnUku/ReKXd7FDiSSPFhsuEMhvx/ivNNxOXpeY58ceu/Qxa2ck/gOt4a28J
	 kxm7KlrMWODPO64TeA+Mwvpmv3qtfKmI7m45i1t3JC6dmiS7JDn3xKhIs/SdUbv4YFMxM
	 X7pLcmuxpWVMC0f+MVKHx9bXmwDJqcwNDaUSpsxYcEg+hIeqRGiADbLBsgkkN6B9sHJvq
	 H7PGosFyYFkK/sp7Y/LXeZTmi6LzKokRFoiCkmxWa9M5hE0UCgof9YuhNqMwKbMF06w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y0PK4LYRgYdU0iXAdOiB3SlWKlyBdmjxAe4hR9QGyP0=;
	b=1yYOd2FGQRcxLFoJciw3oO7j/9oymBdQym+pk0A0+1lIRPTPaPbqJZwynHguUgrqo14w
	 m1q0px5sASMfLTjb7jQtRPtRXyeNN8NSoa6N8q5T/yk/bwSJMhU4GJLy25UKsG3HVbRXv
	 inz9cf0An/LfCmOJjgmnM1OqMab16W6KRM5je2rU7rV7EX2efIbhl278/7uICwnhKo79v
	 dkUzJnJMvp0DY7d22vu+gbmYTlcVNTwK2Ai3FTyV5lu+dDNM0HOl8tRrQXiTr24aJ+qhf
	 cDGEiwmyopPz50t6kX3iGkH5n/4mft9sQhx76ZyYPr6qjojVJoREWrLO18P6QsNuyew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4M7Cyzg;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A686660A2622
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 15:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A686660A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4M7Cyzg
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so9266375e9.1
        for <linux-integrity@vger.kernel.org>; Fri, 04 Dec 2026 07:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398987; x=1797003787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0PK4LYRgYdU0iXAdOiB3SlWKlyBdmjxAe4hR9QGyP0=;
        b=K4M7CyzgPl+xD/GzsN0wq859qz25RBrenxRWrJ6k11qvbdZkEibvXlEdi7corEM+Ox
         eATixWho0x9LcHKvhwHlgnB45K+0tcl2u3uX3hthQhXQ4GqDQ7NK1sY280EIULRUigwQ
         /I0wiaLEsOlehA1Snq6IX9AU8PnpXlgw7ZMkW3ssdJmB2PU1IPIGn9nGUrHrHsvGB9Z8
         1LM58kehaPbQgvKy0qRHV6K8OWXkjOt9ffD0LSi9e0oHqd1f907b3WkjNmXvDNFB9+hh
         lVhUr4GdBsiNyD/s/EFYuilC1vZCmqbtgv5LWsIAMG+Uo5MVg23oMlDKmv7VglaMNqmy
         JoiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398987; x=1797003787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y0PK4LYRgYdU0iXAdOiB3SlWKlyBdmjxAe4hR9QGyP0=;
        b=Z0cMD3dWcIy6v/8btTBBlujtisirJHrs+pFkdl7/EtXzK3r4sucKhX6nwhOd2rupTg
         LtBzi8vzH+BQC6BvPhiIVx/H2JHYIJYtfHFXr7l4F9mLmSgQKudmXidJHRiX9XkagE75
         Rlt7h4eXB3kbn01ziSKZWr4zAAayXOMuIr4YTV8doVgWHhb4KyZY3CWWkpVQt3OQjUv5
         NtERQrDxnzKOt+uwTfBo61rd5d8pTFnF6OH2z8oeLLpsGaFx2nsgy/F6DT0xrnbWkpJ+
         SjmTwGpGnLxIEkr6JHRiFOHDMEuNmFxB5MR5ig94/fBO3ki1gIpkv6q/oKpBSKg1IM82
         XoGg==
X-Forwarded-Encrypted: i=1; AL+hErGKyFKKx5gxkiQRe+RlBOfutcXId5mb4v0kic/05pz656qE8FyZTcZp6NAdO5Q1sRubMwTL0O/Q64pdYvTVZ4w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pGotZ+gXrbg7stN98ypvazZAZjvUGdEz+EI7wjdbxo8vzSEoW
	GCBxnYz+Hf+2xLHGD3eoTreiGmdmtnpKF61skxmSvA4ra/u9abMf7D+5
X-Gm-Gg: AZFdTZfiA4gBff0XD4G4r8Uhdb5lJjM/FSibe/Pt23jNoHLFJWO7kb4qgMgupF2e39i
	49vroGVEFb12MGFhsS1fUmBxqRKLZ/0Xe1dw22lr7MuXuuLHC4tQra5kiCNknWDcbgrbbMglMIn
	J6g4nWBPzQrjcq0UFqpUQTKIv/FuHdUP4fI90yF4/XTJ1BGWIfqg6Fenq1qjaR5sKQ2pQKtwk+P
	gdv2+rWwilJ716nF5nmwIC8MecgrLg3DsFA/QqRs7L2KKrm6H8rvgwj50cRDf35qwUHC3d9k5Dm
	U+4LNYNs/+hWLQLsvPUg0zOJvSmksEtBJo2CxwwqG1r9KpM9QYki3gZlTF9G46ELSCW0GWXl+tq
	dkwvUhTMn+rel2BYsOlItxo8HGDuN7xAeZKNmIzax0+5KcxEBH4yoahSkrCH7gU1uKQoja27SVB
	OSSRC5hjvP2amnv+JugvhSd4PMYjRcb/SY6BXheR0QKPaJ1W7bzPIwTqlZlTEfvo20CVWI1UXWg
	Bhw6sJShfV1HF6y2Zj4TeB8fEcR8taeQbUS5mgnzqFotu6Rs+R4slvm3GUT1qB9d1dx4oe1rbj+
	d3AWIicqkn6mQsGbjCSFAx575dmZ3jJBazueQvncZnjGET8=
X-Received: by 2002:a05:600c:628b:b0:4bb:e92c:f0ec with SMTP id 5b1f17b1804b1-4bbeb8dc4b0mr45385125e9.19.1796398987129;
        Fri, 04 Dec 2026 07:43:07 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:06 -0800 (PST)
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
Subject: [PATCH v2 bpf-next 6/6] selftests/bpf: Test xattr kfuncs on the new sleepable inode hooks
Date: Fri,  4 Dec 2026 15:54:36 +0000
Message-ID: <20261204155438.1413411-7-a.s.protopopov@gmail.com>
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

Add the inode_xattr subtest to fs_kfuncs. Programs on inode_mkdir and
inode_link read an xattr of the parent directory with the new
bpf_get_inode_xattr(). Programs on inode_set_acl, inode_remove_acl
and inode_file_setattr set and remove an xattr of the file. The
verifier must replace the setters with the _locked variants there,
otherwise these calls deadlock.

Add to verifier_vfs_accept a program on inode_copy_up which reads an
xattr, and to verifier_vfs_reject two programs which try to set and
remove one there.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 tools/testing/selftests/bpf/bpf_kfuncs.h      |  11 ++
 .../selftests/bpf/prog_tests/fs_kfuncs.c      | 107 ++++++++++++++++++
 .../selftests/bpf/progs/test_inode_xattr.c    |  89 +++++++++++++++
 .../selftests/bpf/progs/verifier_vfs_accept.c |  13 +++
 .../selftests/bpf/progs/verifier_vfs_reject.c |  22 ++++
 5 files changed, 242 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/test_inode_xattr.c

diff --git a/tools/testing/selftests/bpf/bpf_kfuncs.h b/tools/testing/selftests/bpf/bpf_kfuncs.h
index 1b408fe9e0fb..71601eafae6f 100644
--- a/tools/testing/selftests/bpf/bpf_kfuncs.h
+++ b/tools/testing/selftests/bpf/bpf_kfuncs.h
@@ -91,6 +91,17 @@ extern int bpf_set_dentry_xattr(struct dentry *dentry, const char *name__str,
 				const struct bpf_dynptr *value_p, int flags) __ksym __weak;
 extern int bpf_remove_dentry_xattr(struct dentry *dentry, const char *name__str) __ksym __weak;
 
+/*
+ * Description
+ *  Returns xattr of an inode, read through a dentry of the inode
+ * Returns
+ *  Length of the xattr value, -ENOENT if the inode has no dentry or
+ *  another negative error code
+ */
+struct inode;
+extern int bpf_get_inode_xattr(struct inode *inode, const char *name__str,
+			       struct bpf_dynptr *value_p) __ksym __weak;
+
 /*
  * Description
  *  Attach a xattr to an inode that is being created, from a program on the
diff --git a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c b/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
index 43a26ec69a8e..ad467c766380 100644
--- a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
+++ b/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
@@ -1,17 +1,25 @@
 // SPDX-License-Identifier: GPL-2.0
 /* Copyright (c) 2023 Meta Platforms, Inc. and affiliates. */
 
+#include <endian.h>
 #include <stdlib.h>
+#include <sys/ioctl.h>
+#include <sys/stat.h>
 #include <sys/types.h>
 #include <sys/xattr.h>
+#include <linux/fs.h>
 #include <linux/fsverity.h>
+#include <linux/posix_acl.h>
+#include <linux/posix_acl_xattr.h>
 #include <unistd.h>
 #include <test_progs.h>
 #include "test_get_xattr.skel.h"
 #include "test_set_remove_xattr.skel.h"
+#include "test_inode_xattr.skel.h"
 #include "test_fsverity.skel.h"
 
 static const char testfile[] = "/tmp/test_progs_fs_kfuncs";
+static const char testdir[] = "/tmp/test_progs_fs_kfuncs_dir";
 
 static void test_get_xattr(const char *name, const char *value, bool allow_access)
 {
@@ -194,6 +202,102 @@ static void test_set_remove_xattr(void)
 	remove(testfile);
 }
 
+static bool has_bar(struct test_inode_xattr *skel, const char *path)
+{
+	char value_out[32];
+
+	return getxattr(path, skel->rodata->xattr_bar, value_out, sizeof(value_out)) ==
+	       sizeof(skel->data->value_bar) &&
+	       !memcmp(value_out, skel->data->value_bar, sizeof(skel->data->value_bar));
+}
+
+static void test_inode_xattr(void)
+{
+	/* An ACL with a named user, so that it is not folded into the mode */
+	const struct {
+		struct posix_acl_xattr_header header;
+		struct posix_acl_xattr_entry entries[5];
+	} acl = {
+		.header = { htole32(POSIX_ACL_XATTR_VERSION) },
+		.entries = {
+			{ htole16(ACL_USER_OBJ), htole16(ACL_READ | ACL_WRITE),
+			  htole32(ACL_UNDEFINED_ID) },
+			{ htole16(ACL_USER), htole16(ACL_READ), htole32(1) },
+			{ htole16(ACL_GROUP_OBJ), htole16(ACL_READ), htole32(ACL_UNDEFINED_ID) },
+			{ htole16(ACL_MASK), htole16(ACL_READ), htole32(ACL_UNDEFINED_ID) },
+			{ htole16(ACL_OTHER), htole16(ACL_READ), htole32(ACL_UNDEFINED_ID) },
+		},
+	};
+	char child[64], file[64], link_path[64];
+	struct test_inode_xattr *skel = NULL;
+	int fd, flags, err;
+
+	snprintf(child, sizeof(child), "%s/child", testdir);
+	snprintf(file, sizeof(file), "%s/file", testdir);
+	snprintf(link_path, sizeof(link_path), "%s/link", testdir);
+
+	if (!ASSERT_OK(mkdir(testdir, 0755), "mkdir testdir"))
+		return;
+	fd = open(file, O_CREAT | O_RDONLY, 0644);
+	if (!ASSERT_GE(fd, 0, "create_file"))
+		goto out;
+
+	skel = test_inode_xattr__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "test_inode_xattr__open_and_load"))
+		goto out;
+
+	err = setxattr(testdir, skel->rodata->xattr_foo, value_foo, sizeof(value_foo), 0);
+	if (err && errno == EOPNOTSUPP) {
+		printf("%s:SKIP:local fs doesn't support xattr (%d)\n"
+		       "To run this test, make sure /tmp filesystem supports xattr.\n",
+		       __func__, errno);
+		test__skip();
+		goto out;
+	}
+	if (!ASSERT_OK(err, "setxattr testdir"))
+		goto out;
+
+	skel->bss->monitored_pid = getpid();
+	if (!ASSERT_OK(test_inode_xattr__attach(skel), "test_inode_xattr__attach"))
+		goto out;
+
+	/* inode_mkdir and inode_link read the label of the directory */
+	ASSERT_OK(mkdir(child, 0755), "mkdir child");
+	ASSERT_EQ(skel->data->mkdir_ret, sizeof(value_foo), "mkdir_ret");
+	ASSERT_STREQ(skel->bss->mkdir_value, value_foo, "mkdir_value");
+
+	ASSERT_OK(link(file, link_path), "link");
+	ASSERT_EQ(skel->data->link_ret, sizeof(value_foo), "link_ret");
+	ASSERT_STREQ(skel->bss->link_value, value_foo, "link_value");
+
+	/* inode_set_acl, inode_remove_acl and inode_file_setattr change xattrs */
+	err = setxattr(file, "system.posix_acl_access", &acl, sizeof(acl), 0);
+	if (ASSERT_OK(err, "set acl")) {
+		ASSERT_EQ(skel->data->set_acl_ret, 0, "set_acl_ret");
+		ASSERT_TRUE(has_bar(skel, file), "bar after set acl");
+
+		ASSERT_OK(removexattr(file, "system.posix_acl_access"), "remove acl");
+		ASSERT_EQ(skel->data->remove_acl_ret, 0, "remove_acl_ret");
+		err = getxattr(file, skel->rodata->xattr_bar, NULL, 0);
+		ASSERT_TRUE(err == -1 && errno == ENODATA, "bar after remove acl");
+	}
+
+	if (ASSERT_OK(ioctl(fd, FS_IOC_GETFLAGS, &flags), "FS_IOC_GETFLAGS") &&
+	    ASSERT_OK(ioctl(fd, FS_IOC_SETFLAGS, &flags), "FS_IOC_SETFLAGS")) {
+		ASSERT_EQ(skel->data->file_setattr_ret, 0, "file_setattr_ret");
+		ASSERT_TRUE(has_bar(skel, file), "bar after file setattr");
+	}
+
+out:
+	if (fd >= 0)
+		close(fd);
+	test_inode_xattr__destroy(skel);
+	remove(link_path);
+	remove(file);
+	rmdir(child);
+	rmdir(testdir);
+}
+
 #ifndef SHA256_DIGEST_SIZE
 #define SHA256_DIGEST_SIZE      32
 #endif
@@ -286,6 +390,9 @@ void test_fs_kfuncs(void)
 	if (test__start_subtest("set_remove_xattr"))
 		test_set_remove_xattr();
 
+	if (test__start_subtest("inode_xattr"))
+		test_inode_xattr();
+
 	if (test__start_subtest("fsverity"))
 		test_fsverity();
 }
diff --git a/tools/testing/selftests/bpf/progs/test_inode_xattr.c b/tools/testing/selftests/bpf/progs/test_inode_xattr.c
new file mode 100644
index 000000000000..f82b9c0ad067
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/test_inode_xattr.c
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "vmlinux.h"
+#include <errno.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_kfuncs.h"
+#include "bpf_misc.h"
+
+char _license[] SEC("license") = "GPL";
+
+__u32 monitored_pid;
+
+const char xattr_foo[] = "security.bpf.foo";
+const char xattr_bar[] = "security.bpf.bar";
+char value_bar[] = "world";
+
+char mkdir_value[32];
+char link_value[32];
+int mkdir_ret = -1;
+int link_ret = -1;
+int set_acl_ret = -1;
+int remove_acl_ret = -1;
+int file_setattr_ret = -1;
+
+static bool monitored(void)
+{
+	return bpf_get_current_pid_tgid() >> 32 == monitored_pid;
+}
+
+static int read_dir_foo(struct inode *dir, char *value, __u32 size)
+{
+	struct bpf_dynptr value_ptr;
+
+	bpf_dynptr_from_mem(value, size, 0, &value_ptr);
+	return bpf_get_inode_xattr(dir, xattr_foo, &value_ptr);
+}
+
+static int set_bar(struct dentry *dentry)
+{
+	struct bpf_dynptr value_ptr;
+
+	bpf_dynptr_from_mem(value_bar, sizeof(value_bar), 0, &value_ptr);
+	return bpf_set_dentry_xattr(dentry, xattr_bar, &value_ptr, 0);
+}
+
+SEC("lsm.s/inode_mkdir")
+int BPF_PROG(test_inode_mkdir, struct mnt_idmap *idmap, struct inode *dir,
+	     struct dentry *dentry, umode_t mode)
+{
+	if (monitored())
+		mkdir_ret = read_dir_foo(dir, mkdir_value, sizeof(mkdir_value));
+	return 0;
+}
+
+SEC("lsm.s/inode_link")
+int BPF_PROG(test_inode_link, struct mnt_idmap *idmap, struct dentry *old_dentry,
+	     struct inode *dir, struct dentry *new_dentry)
+{
+	if (monitored())
+		link_ret = read_dir_foo(dir, link_value, sizeof(link_value));
+	return 0;
+}
+
+/* The verifier calls the _locked setters on these three hooks. */
+SEC("lsm.s/inode_set_acl")
+int BPF_PROG(test_inode_set_acl, struct mnt_idmap *idmap, struct dentry *dentry,
+	     const char *acl_name, struct posix_acl *kacl)
+{
+	if (monitored())
+		set_acl_ret = set_bar(dentry);
+	return 0;
+}
+
+SEC("lsm.s/inode_remove_acl")
+int BPF_PROG(test_inode_remove_acl, struct mnt_idmap *idmap, struct dentry *dentry,
+	     const char *acl_name)
+{
+	if (monitored())
+		remove_acl_ret = bpf_remove_dentry_xattr(dentry, xattr_bar);
+	return 0;
+}
+
+SEC("lsm.s/inode_file_setattr")
+int BPF_PROG(test_inode_file_setattr, struct dentry *dentry, struct file_kattr *fa)
+{
+	if (monitored())
+		file_setattr_ret = set_bar(dentry);
+	return 0;
+}
diff --git a/tools/testing/selftests/bpf/progs/verifier_vfs_accept.c b/tools/testing/selftests/bpf/progs/verifier_vfs_accept.c
index 25f37a3dd7cf..38edcf1b34e8 100644
--- a/tools/testing/selftests/bpf/progs/verifier_vfs_accept.c
+++ b/tools/testing/selftests/bpf/progs/verifier_vfs_accept.c
@@ -8,8 +8,10 @@
 
 #include "bpf_misc.h"
 #include "bpf_experimental.h"
+#include "bpf_kfuncs.h"
 
 static char buf[64];
+static const char xattr_name[] = "security.bpf.foo";
 
 SEC("lsm.s/file_open")
 __success
@@ -117,4 +119,15 @@ int BPF_PROG(inode_rename, struct inode *old_dir, struct dentry *old_dentry,
 	return 0;
 }
 
+SEC("lsm.s/inode_copy_up")
+__success
+int BPF_PROG(inode_copy_up_get_xattr, struct dentry *src, struct cred **new)
+{
+	struct bpf_dynptr value_ptr;
+
+	bpf_dynptr_from_mem(buf, sizeof(buf), 0, &value_ptr);
+	bpf_get_dentry_xattr(src, xattr_name, &value_ptr);
+	return 0;
+}
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/verifier_vfs_reject.c b/tools/testing/selftests/bpf/progs/verifier_vfs_reject.c
index ed2bd2faebf3..96ad9d895af9 100644
--- a/tools/testing/selftests/bpf/progs/verifier_vfs_reject.c
+++ b/tools/testing/selftests/bpf/progs/verifier_vfs_reject.c
@@ -9,8 +9,10 @@
 
 #include "bpf_misc.h"
 #include "bpf_experimental.h"
+#include "bpf_kfuncs.h"
 
 static char buf[PATH_MAX];
+static const char xattr_name[] = "security.bpf.foo";
 
 SEC("lsm.s/file_open")
 __failure __msg("invalid mem access 'scalar'")
@@ -192,4 +194,24 @@ int BPF_PROG(inode_rename, struct inode *old_dir, struct dentry *old_dentry,
 		return -EACCES;
 	return 0;
 }
+
+SEC("lsm.s/inode_copy_up")
+__failure __msg("calling kernel function bpf_set_dentry_xattr is not allowed")
+int BPF_PROG(inode_copy_up_set_xattr, struct dentry *src, struct cred **new)
+{
+	struct bpf_dynptr value_ptr;
+
+	bpf_dynptr_from_mem(buf, 8, 0, &value_ptr);
+	bpf_set_dentry_xattr(src, xattr_name, &value_ptr, 0);
+	return 0;
+}
+
+SEC("lsm.s/inode_copy_up")
+__failure __msg("calling kernel function bpf_remove_dentry_xattr is not allowed")
+int BPF_PROG(inode_copy_up_remove_xattr, struct dentry *src, struct cred **new)
+{
+	bpf_remove_dentry_xattr(src, xattr_name);
+	return 0;
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.43.0

