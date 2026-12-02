Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183370;
	b=ZzkUkhwLZGRq6/q0lY7rHV71MOVecjerMx6C8afo/4lU4I2SLS5DxJvUf9e5GAWihsjg
	 D6jy0+rNA9QIIQO1u6u9ZCdZA6WKFqzZ7xEz6i6VY6ZcTKGOkdkBN4JaV3/qGBGMQ26HZ
	 qEijPYzMqaPfIuXcfZh7Cy+hiSgaXmibx6zLSmP9QqG5GebsAERvotH5BKzDoAaYTKajm
	 S5ynn0TEoELA+9Ycyp7i/WhzVp8AOqCowMhv18txrxm+YqX76a8JnIezz36RBi7HrQmwG
	 YZian0p5fBSQcwOUGNoNCcL/i9eL8IgliaERd6Mz7o9tSV1wDy0CHPg5L/mNUTw1BQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
	b=y7eGCekMq/LSCq4D8E52Qc2ZNQbi1LoMSV/asVL/eD9kKFKtymUoDpKJEcgvVM77h0Xk
	 4uQp6ja9Ocg1BnJoT6bxNWlvYrSIvHzx9hdiOCp12YpuCIBSD/9doeSAZzu436ugbP40t
	 tm65ZN+y40cx2fHn/Q7yRgk7hjLobpRCA6+GFpDz+uu5ug412Z2ZwXchnDpRY0u3mlHoV
	 5LiChH4hncZ24qW7pLR6qJdKhLegngrK+mhpQVB7YMtrhOFPdmxBc/yGWZgcaF7ai1u5N
	 U5M0XbkvOmtfOylONTiSew5xawGgkB/HCwAmOvnvt5meKZyqAUuxfsbtxrlzLTNytRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A05606A32D
	for <linux-integrity@vger.kernel.org>; Wed,  2 Dec 2026 03:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A05606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ccca948203aso8669579a12.3
        for <linux-integrity@vger.kernel.org>; Tue, 01 Dec 2026 19:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183370; cv=none;
        d=google.com; s=arc-20260327;
        b=lLABjMKbfe7Ksah3TYkLqCMMq9QV2ujCOdelvfN3DXdSJ+emLxCAw59YyqQ7YhO3ZV
         zSqRxq/f8v+Xqh1cI1TVjJ4xeUonQcPsMQwGJPqFcVgo/+j0KDg5ntuB4HMZ+KIu3l8d
         zGtn7/cyRwVTBd2YNR1DWUJndLljKFV4nRchaSbmT/NktnWwf9yK7FGEE0xvs4FwggHH
         X2iCW/NbiX9CTnw3SgXKUQt+RyzKFASM1ozOAE39ov07ALr6EBqcY3pJdxm1ruSZsjqz
         GVd2Cu2gsdAcSADjeESeGa8NCdat3/8Sgb3/EZzeknuAksorisb2qdgt23nxGGm+Bnvj
         UX6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        fh=cj3YvCT/GrPaok2i7pm8ODl1x8iGkXPRhb+E/vkVwI4=;
        b=r/sEULryhXh9WehqdwhHQbydyiR0PMJ4ocZ1sn09lN7PYEWPuRyLImS57ozSP4LJP2
         03CHmzhDj0cl7aCeFKU2rC5lT+eOizkOQqdbGIW39pZa+acklMkNZoww6YLfEonD3e0R
         +tE2QVSr8A7ZR08Jw3GraU53jClcPtILQx3NsmEf/AhDgzJE/lbOK4QZywW5A3p0cfnK
         o7LBdC5qWsRArbIMEePWyT6I0g5ZJrPiLob3rcKllzrcO/3+2oMnHb3sv13vRCJeRIJP
         UBXIdMUmUaSgjMQcDqUAm7gAsdi1dskW2hY8nN+XWC8XDDGecQTCwGXKLkKmTcCiX/uL
         2Jlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183370; x=1796788170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=Kbti9Ie1utI7+hkLwTmrtVdTNwjYnznrPdTe669C01pYyyvJwoZldN1C+1D+vn4dOo
         5TKl/DEAK7Z9Y8YRG3nDInD7ZJKhZhAaPy/5bN8tCSNW3gAHlL9NLbHfNykY2qbK1yiM
         kuOXo+VE7T3t1o+mkaGY3zyBKefP8/C6IixI8UsrF4UFE1+DOgKLIqGgugRI7RsRflHS
         XCcefFeTop80zuJ7K6nep3r8ek4APAY9QN8A2YUwQno/xWb9ggx6C0M4aXPJc9NLQORs
         PxY1JX24wJwblaGO42nSedFr8pH9ygd0rmvBqat86A0gtW4RLfpzOsyvhM4UaD1q+K6P
         Ob+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183370; x=1796788170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=Jh0vVu3Co+qB/IIvnUZxQ2MF1a9zV/o5dwUPFi7ZTXTiP0W3Jr1+lcjzUbqHjWzWOy
         wv+LHpNviollB3smULkE3+UdQsS9ImR9RT4OryvODBA1AdNFuScdSVYUWogyVSa2/tOj
         pPZSMzMngaZV4Fckh2Ed3xpmKbaGc8ISASdHPpdYi3WTnlGM7IglQfo3Ti4fGwonpE5M
         paEmcZjT3tdzlu/4uvKlDKwIBDWHp+TpTVtyDoicXkQCpM1pcKybSPWhYftfwrrwd/xO
         vYduUdvMzj5zFOh/n0eU7CLVn93JgcLCVDeJzR7J+zSRdwydEUDxPTGsqy2eVwAnZZ+4
         mviA==
X-Forwarded-Encrypted: i=1; AL+hErHIKgZo6itHD1xlu4aZydlHhHVLOccH4TYTBdR0bGuhBi4qCqaSr6DI0xTK7pkF2OHDHNfZBxcQpcarDebmj14=@vger.kernel.org
X-Gm-Message-State: APuU4Z+F6wTdFr46V1ZXOAwYypV93zP5k30zvXnI006goaSnxDsUeWmr
	bbCF5EmlUykMCVkMixsezxDPxq475HMlfgyyuZkyZfIP5MVgmtA36BFIFdfEKnny5Gqb9Y9o9a6
	g8fWzWLGMLs+PokZNltVAJvjGqi6FpRBfoMYs0Cze
X-Gm-Gg: AZFdTZdDNS/egcBpNt6ux7orakHvTzH4mA5sLGh0uN5u327gMSgNIXfGMOPg09XiPNH
	qh1eQFBZCRdOJolsv+yEgz3T22OiHI6HKFZajZIxqVVyFSPmW9Rvia5Bze2VGARYZkeVhzfz6EW
	ZxEH54TfFuWNfWdFLUFpZmriul1wuzDH4qsAWrboDc54n5VUpm/4RRNsxg294Q8kuMAO5a7O+bj
	LMsL1W7Jt+KOENolKMI+wje49Vx4pQpzGOmo8DxNA3smohudEgWVduLlNB1gF4jShwoSHuKCi2V
	6O94M5xXBxnu8885z85//XZEQqd5X8vDBFf1oLTHnRuz1eoAPNQf2N+mS3NzuuyYb3Yfmc8oMBx
	LrwIab0XvlKDD4nU4L3kgoBR/mjG6Z5gIX2MMqtKe8YRWcyoI3Ar9WMT8KOGNsRoC+2ip
X-Received: by 2002:a17:90b:1801:b0:3b0:9984:18c9 with SMTP id
 98e67ed59e1d1-3b41c8e16efmr37426913a91.11.1796183369704; Tue, 01 Dec 2026
 19:49:29 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:49:16 -0500
X-Gm-Features: Aa3M54rT2qnYy7emnbXES_ZTDWJYVOtMkgXZQVmc4-TDaeotIlxuH4o_hlxcR7w
Message-ID: <CAHC9VhRdwy2jBUMhBirO9PocVdD2Xm0d7fwUphxn1be4k5ESkw@mail.gmail.com>
Subject: Re: [PATCH v2 08/11] selinux: convert VMA flag tests to use vma_flags_t
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, 
	SJ Park <sj@kernel.org>, Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, John Johansen <john.johansen@canonical.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, damon@lists.linux.dev, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:11=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
> SELinux mmap backing file and mprotect LSM hooks.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  security/selinux/hooks.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

As it doesn't appear this has been picked up yet (?), I've gone ahead
and merged this patch into selinux/dev.  If you would prefer this to
go up via some other means let me know so I can drop it.

--=20
paul-moore.com
