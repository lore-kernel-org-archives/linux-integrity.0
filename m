Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398983;
	b=z1hFlmKNmQTfsW0YAeAR14CahYZdUO/54fH1BTJjRl9IJByCsXQb7mRWye7xmLFGiTaF
	 +nN9YPzXPmwPzAqGtQGZQzuHtDhfB72KirbEmi/vJvOvRR3AdWPcLLeMRrEH7hOmvceh9
	 cFoepP46AbKffZzMTVJrPdpkto+gZpp+mXauj4iMjV5bj+5kJX5fvY/OWt9+XGyQqZ7yy
	 QCC+eMuWTKddKlv/te2apR1KGy+zJvCh9A6tg/gdK7fEHbr+EIJ8re1JRY6awmhbOc2tW
	 bft8OddUM3c4byMSKWLVz1j4jA+UZacPj+b07GoMmMtzfH3Fs6uofQ4MfumCQUxfGIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=llHefOdRrgP0zFdsTwfodlNOpX6X3ss27BjnepWbxcQ=;
	b=NywnuxCHQF5pgIClv4wE/QpYcK2FPozNa2Y4WGpgnHM1bL52WkyLtcReeQS17HIYfYaP
	 pWhqrqyxm8lRMsNfj2D6RCyIHTKDaGK5dre4ly5/q7LeV6t7qVzRnr/klieP0IXtAHcpI
	 DwIqavOfdmzh/O5aEfsLpkt2Qf1orEb0cci5zh59u7KkXwweVKcM8P/Pmwxz4XWuIGORl
	 60D+bDQh7RDxpnWplg2N6o10h9cBooiRwP12WCYRyg7dKkrQvBw/f4siRYKZIqWusSb/E
	 s7PgMWh6LUOOWUMjSXE5SEKHhgp/s1IOcDPk12fSe2ahh6IZSgaAQNBQ2q3SVGD4FVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jf27eJh4;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AE8606A33C
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 15:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0AE8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jf27eJh4
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so981828f8f.0
        for <linux-integrity@vger.kernel.org>; Fri, 04 Dec 2026 07:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398981; x=1797003781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=llHefOdRrgP0zFdsTwfodlNOpX6X3ss27BjnepWbxcQ=;
        b=jf27eJh411hxuE4kSVL/DuMW4NRjLzwj+24fYyiQZqEWbYyWoENrm62p24seBRZbsS
         ETxz5XupRd9fYRuaAZN8Lh1Hp2iU+JXDH6jS1c6jPpVPS80x2ZEjFINdYgxBMNRSwGNV
         VOeThCxtROQxgx5/sMetjgDGbnHOu4At8WeM/OclyFeqf3jNkkFDR4FaJ81w4Grxs57h
         jOwnOXzdXXd2Yr4Dp/BEa9Y+MqFJjnLOhUd0AFS78X4okSkPIQplzMfJPlfcrTUA73BW
         sVwT2vM9QT5K9VcetUpIZzMxGfHLT4N0c8SthqJ0UW+zNgPjhYjADZ0OYW9MXY/d5pPf
         el5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398981; x=1797003781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=llHefOdRrgP0zFdsTwfodlNOpX6X3ss27BjnepWbxcQ=;
        b=sr/hq6AFr3Na7OJi3oAD493p0xL8X8Vk2ft0/A+1uFtR1JhUR07BuUfu06/yn56q3F
         hhphDMOPgIhtLQ2jTpiE6AgErlJyknLI4ycK4Y+VYhxxTo7VLPdjkZ09FbmCErB1YDax
         5sW8fFE9TArOU4DUYyqu+V3N0+QbTtJeYpc4AuFzglUQyV+4xs+oAXBvYehyefBZIiiz
         8aYJYAAAt+c1KKdKxubqLTr7HXPTTlVmx0Al8EXohADI/hvHD+3zHxnabPjHUN/AWgvH
         P7+/rPkymsoTvi6Z5E42fD/Z4TsFAHowkLDUgEVdzeOwx8DIqLl0EDYG3W17kbUMzlYx
         Aryw==
X-Forwarded-Encrypted: i=1; AL+hErHmEKkXxrN4XG9MDhG68DOTmoJEk/E3N/gdPJyXCXNQCuCKs5bUjMABCzuqYdT+XeOOkCYnjEcLpmCk7uPfgZk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9maQ5cJzXgVhumnZFaIlsELAhVVWBCaN6xWTJ8jEpfRmZWMZjS
	s7LH2ug9kJeuqhv6NPJTvamn0Su42f3X/U8Jo3n6eJLtxwMvho6Ad7BS
X-Gm-Gg: AZFdTZfJF129p7wDC7QON3gdRFxat/J1Mxu0/yyOMCGm2oKSWd3bVx1FtQKzklV+EGT
	ODAeE3b8mSEoCrWPJ4d+QZAMRSWoXeSoWFldLn2GnEmNC8+ypHByRDRIyUu2EsvVNw0BEyLZH7T
	q5jdBk7X3RMGaOVMJA9t6Tp5mDaPSooTrwiJJMBAI9uq9+XQMoQetwuoziqoz7xqsj1xJjfhwOo
	d9Av1c2ZR3S2I3uhSBkbDQfXerH0hf0KMtKbvh9i3IFkdJObRczLd3EoCzqoSKc/TlCYAqWWddI
	hRfUcL1OkgRQHRLOPGKb9q8M5uhgjP7z0dYsm0M+kwGESjVeFxOfJReMNo+6DUm3Of4wBLTXIIN
	t/A9wcsJBS7o9wJH9XumM5LkX3P6WJ8xg9BhdmAL5QzI3bam4nO//ufFLEL+BXxYI3L1CMM6i/3
	JRNrQnDNdiLH+w+SCvcrymn032k7oPn/1B0jSNKT9NFXg2qg7MHAgO+BxB7PaK8j6IXou3GwJth
	Cpkyd0OCSFXGXD08VjLihac077XKpjndIQna+M9s6gMNhzvca4PLPfeehSDpLk/BXlQ3EsehyW5
	MIa6bohAPvSY03KY3vvaHBQHImZp7YPhHKf0/WXneIjT6hY=
X-Received: by 2002:a05:600c:8b10:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bbeb8bf30amr44886045e9.26.1796398981033;
        Fri, 04 Dec 2026 07:43:01 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:43:00 -0800 (PST)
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
Subject: [PATCH v2 bpf-next 1/6] bpf: Add path_chmod and path_chown to d_inode_locked_hooks
Date: Fri,  4 Dec 2026 15:54:31 +0000
Message-ID: <20261204155438.1413411-2-a.s.protopopov@gmail.com>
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

The chmod_common() and chown_common() functions call the path_chmod
and path_chown hooks with the inode locked. Both hooks are sleepable
but not in d_inode_locked_hooks. A program can't call the xattr
setters there now because path->dentry is not a trusted pointer. But
the list names the hooks called with the inode locked, and the
verifier would pick the wrong setters if path->dentry became trusted.
Add the two hooks.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 fs/bpf_fs_kfuncs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index 35ccd98a4de6..a512d449b54d 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -571,6 +571,10 @@ BTF_ID(func, bpf_lsm_inode_rmdir)
 BTF_ID(func, bpf_lsm_inode_setattr)
 BTF_ID(func, bpf_lsm_inode_setxattr)
 BTF_ID(func, bpf_lsm_inode_unlink)
+#ifdef CONFIG_SECURITY_PATH
+BTF_ID(func, bpf_lsm_path_chmod)
+BTF_ID(func, bpf_lsm_path_chown)
+#endif
 BTF_SET_END(d_inode_locked_hooks)
 
 bool bpf_lsm_has_d_inode_locked(const struct bpf_prog *prog)
-- 
2.43.0

