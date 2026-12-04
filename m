Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413687;
	b=qfNCtYrGH+l5BUwCSpiDKIA6f3JTeiUu2LoNK6wJH4jXWhuC5ahhu8emP5sH2c1GB1rl
	 katKqpZKegF4rriCSac0SvLGxJ4vGW0Umuouo9e7j4JCjPbDWoLF/eMgyWCVWqzCmkzmn
	 tv1L3XlY+fkEFVR/IvbkzoPZguG7kBI+2LidUKxEGIyBftXlWs6s4Dqc4U05FALWTSihz
	 CRQztA34gR6NN5gE5uqqifjqDOfYFa/o67jsNS/fyt7Yaqb7TCBcJPUoYY3Yi8lmUIKz3
	 Z0Asai0kaJ4YDQb6hHiq3z7NUz33Qbfafz2eY2r8362ptM1mFGkKIbDJaYEadJsDy2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=tGrhFecMArjYuOBlWgUl5ja8Klslxk3CVmy1C65KKXU=;
	b=cmBvClbkvpj23qmFdvcQXG0MionuHjXdsY3EED09OprrxLG+YwyVa7Ec9tlJBthHySI6
	 6x3gkIpxqB9iNy4AhpAS2dE+8WfVG7R+6Xe0CMwXzYfPkWhm1tKpnTfMZZ7kMK/3iNsgW
	 sFq6xgpbybjZEW/ig0Zy2Bz5OEYflfkxH5xj/33mrddlH24OgjglRFeubk7FixwYRfTnJ
	 tJnejWatTqst9YU7WRnfLkGaB5NE7hQQcrTE4R7ZZLuAY7Gp7jfXQPc6/iEnwCOsKyjl6
	 ZI8d4khLtk13QvGVfgVWhYa8tWazrX1IIRe+/Frwz8RNaMh0gCjru93ffZ+sQnPIvvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5IGlpoc;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84962606A32D
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 19:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84962606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5IGlpoc
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0481b35c9so10187675ad.0
        for <linux-integrity@vger.kernel.org>; Fri, 04 Dec 2026 11:48:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413686; x=1797018486; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGrhFecMArjYuOBlWgUl5ja8Klslxk3CVmy1C65KKXU=;
        b=q5IGlpoc2xFLE5ZHS85k5rmm6Z2OfWKYt7Jj4NCPAaIs37SOM8Q8KpZdorpnBBWta5
         SKXGasEbnh1NAbrKoSdpCxIjY99QZNzz9K/R95fXG5MmXBu3ZVd/1l74HlbV7mxDfKUT
         2SlJRnjRnCJ4zwV1ZMAz8lBKbP3/qmN6jXKM/lqFMyCKtHXIBBe5okfIFXSCWH3pi79s
         2VFAXGQlhLcEUtTfHmT8pf1kKn/6Wv5mnFw4nGQL8Re+3pszK7muSMpn8HRlOoDBXkqV
         eox0PT+KUtdqonEHFy4EgR1cVLJ+ZV5xqBIc0wdDvld4hGJ1b7BVutjSMmZeAcX20LHb
         RWGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413686; x=1797018486;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tGrhFecMArjYuOBlWgUl5ja8Klslxk3CVmy1C65KKXU=;
        b=PnHEQKLudeVIdQ4tQkoM+MZS/Y0zD7VsCQdyyW+zxsUTpZdENHhYNPSn6pDBUMNw5n
         WrSYTimEZjs6aeHUY+B9vH/CFu8os8d4AceORhPoBjH0h2ax5t6iK2uoRWBrkms9QqdN
         P7G5wOzd4Bb6eUatTYV9YIQwTTcy1LklA+K8FfLvYrkm6dLrN84D/4UUzyh6SQw4ADRQ
         8I33l3LsjmCt/p/YIOpo40h+FN1XBoijCiwyM22srhEj027J2LKJWy207jF/9aWQUbAH
         nGZhn3QSJ68E6vgrXG1JjgUZKRKwuXrvTz7mOCvLiWh0lPaUMS5msquvS8cyGl/qR9DP
         iLdg==
X-Forwarded-Encrypted: i=1; AL+hErF9k0y+ROYX8WYrvclhrS335j2jPlB/oW/1tliwisJaejvQ40nfUr+ZGz3xwHsm+GVj09GbsNhPkBgaPnIMbHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9S6ZMLb3qeH+Rid0+TlXdGoF4ToJaR2gtQIrmWRuieI8TJ0Ob
	wycWarkeOpSVhW4F1Jp7NllrxnpYOWr/Zqadxk2qfkhrAUJDmPMCTom6
X-Gm-Gg: AZFdTZfpG4rOXOv6gLwWfN60y7uARt2SKVW1o6NLPMcHh36fZjfx1ttIH858/o2pMLm
	9mlcugdtN4viI4quJ+jl15mgUN/5qr44ml1eEmSKuzDBbDzJlaAlp1kzfc878toysouEhwT4GFt
	umhhLsaOzj7qdxhQDF/1Q2nb6E4awEaeRKaIGnR/Qj84/nI3k+NQiT3Pc1Z0/qVlHPLumcwYDas
	V2uR0eOnMNHehs+VfAw7H4nCIBoi7c4T3lN4RZ04JxApGzJSwPcE1xG29AmIDwVDMTyiLwn9MeG
	ATYBL/lc/3PGlrp60YuIp3Xkb0uZ5VuH6K3O8fUNZ5TcRwbWRz/TO7+gRfDLxnnpZYlecEPtW5s
	hEWd1O83nh/BwMYPnfAt3YPDmVHnm3Zus7GTq4n6vTmO9kNk8CqXw3/uh6zUqAvLLMfXHWVCzWO
	KcvqpOZXraRT5GAqE5hADeuFPXhFhsZZQlBBIiBrkz1rcnfM3lZ7xsBo9yxgU+COqTs5VtXwl1f
	P6SCS0/NQWwVsk+1xW9A15/Ow/UT2MAYJ3DkW7ZrUpz3zC8tPwbItqH9V/7zdiKuo+etdE4JrQg
	X4R9/Kd62AOSPU1cim2SfUhC97xRTw+7DBt+wYLVvSeu6g3rL4OIM5V/O0d0K9apV0F9eZw8z98
	1bdm7uoSOF/sDKVBhHW7d9SE8OTkxKBoNGU89rFvDW7wlZFaPuSk+YEk=
X-Received: by 2002:a17:902:ce08:b0:2f0:dc93:78a4 with SMTP id d9443c01a7336-2f1ba0fe22emr23607945ad.26.1796413685409;
        Fri, 04 Dec 2026 11:48:05 -0800 (PST)
Received: from localhost ([153.61.198.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e04esm17689685ad.9.2026.12.04.11.48.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:48:04 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 19:48:04 +0000
Message-Id: <DNC7I5Q38GDO.3OL0XC66PVI5U@gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/6] bpf: Use the xattr kfuncs on six more
 inode hooks
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Anton Protopopov" <a.s.protopopov@gmail.com>, "Alexei Starovoitov"
 <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "KP Singh" <kpsingh@kernel.org>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Alexander Viro"
 <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto Sassu"
 <roberto.sassu@huawei.com>, <bpf@vger.kernel.org>,
 <linux-integrity@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
In-Reply-To: <20261204155438.1413411-1-a.s.protopopov@gmail.com>

On Fri Dec 4, 2026 at 3:54 PM UTC, Anton Protopopov wrote:
>  fs/bpf_fs_kfuncs.c                            |  55 ++++++++-

Pls do not respin due to bot findings until you get an ok from Christian.

pw-bot: cr
