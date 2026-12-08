Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747242;
	b=ip5IMWW8Zcrs7yRHU3J/XZ3NcEInez9e0XZTL1cp1si4puO5BCZ/fctLpDKi8AGoNfCf
	 KlA8xlEU/ozr7hPcRjsSQ6yLR4OBQeE7sSBnuA9H1VkIvQXxxwNxuh6jYOh7oaBOgziFw
	 gftJ9z5RLxQgraXmrm5Z12p9l+fx5wWYtfjp8hW1/40V04uHYmzbTRqBl3JXBKZmLWueA
	 heTQk2QBJwvLNLQzqrJRIzPLfPSQZ48qZWh3TOwX4rrybOG4MiIiv5emPXVMPy3Z81vph
	 /Z+OH/pzev9dOh6GkAmO3f1Da2NOm2dv3afa6BpC9nJX1MGan+bqNDdnqEUFyRJE7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
	b=q41eyzVD9DHixIpElj7OYVdG98FYZuqfQdPmz0YGiSM+m4xMrkBhxqck4bLjDyOziUOA
	 dqWqX7FhHzcVHZqZZ/5CZf3x81YscFnG0sjjyKWv2unoAZPH9m21/DbrUoHwX2XWj/YbF
	 wRvdDQd1gRM5GcVmUEka0a9zQmVc9uYqTjXQTeJCVRHeJA2bcwYmtHBH2IteppzFQ4bTQ
	 f7cJR1utt2ozgl2u/J24zVZdh1HjHeiouh0eJk3Z7e1nQw3Cm9yos5JvZhhmoCT0TxaDS
	 YbmUxmfFUbC76xrV3R1eBwQ2K+vclvImZ+7bisYTMxRQgiZcQ+m6Ko2VI3lCr086c6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTYyHbpp;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CD9606A336
	for <linux-integrity@vger.kernel.org>; Tue,  8 Dec 2026 16:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CD9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DTYyHbpp
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f0339ec561so10467e0c.3
        for <linux-integrity@vger.kernel.org>; Tue, 08 Dec 2026 08:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747241; x=1797352041; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
        b=DTYyHbppuypozEzpz/JSJ/EtoZJmqSBPTtcIWPlsaAhfN+aL69LvqVt9wCGLTMfIBs
         aLD6UlRhYd5ASLe5VRhqC5Zpv399WCDc+IfsxpKq5RlRGg+voHM4sycCoTjHRlgpYIVU
         wNn60E3Dys1qMRpMDcILNkC0AiXZ1FyPvM/JGZtCmLjFqeIQUoVAWDa++T8iNQdj+tZ9
         J+hBlSIB/UGAsmQ3zY6sBXt1UhYFRbqheRQ9u75qCfrIKkdyXJTfJAPB2WmgYN3JdFUp
         Pm6N0n47UZHDKPOBi5snMRY1W7vh2Q7JLOaCT0XuAvc6uyPr3+hMYlPy3GJ0qO9LudG1
         inMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747241; x=1797352041;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dAK4E2W+nmhFMygf4Wo0l0H7Pcwmhl43e6lT7+HvPJE=;
        b=K7VbKUmtwKipJVJ0tAftjDWfRk20SbYCP3rgwNPVlDNWylBDrzVGvxlPH4H6zXMt/b
         AyPaiCDbMiGYMD456BlL4EN8gZMnffh81xuhwSF2rEjkDxP8WnhQNLSrzpnbFncZMjiv
         dmXiVkeI7ji9S82i71Nrh+CQlcyYZewiBbBXQF6OO32WfX7EWc5AjcdehWjNkVzNDs7i
         itJH+f0CoBzphlKdgKowzHiI9mQuOKLn9wWmW3SHM4B9Cb1kMdK1qZ/arbEGk0z5AJnQ
         7lm1n9b8u/SGx25K22ewx6yIe/LklnQeULYVPq76ZySD0+sfXXRDtOIRI5O9/9REOJMv
         KrnA==
X-Forwarded-Encrypted: i=1; AL+hErEA3iXG8IMJSKQZJ99yIZ4o+DRB6RV0DEbPjWdb9rDA2/0Ogvx/ock9LseCUjebja7qKCf2fZua3251cE/KS+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uH41mQNcKKodQP3mmofmOB2UEcq+zNzyn1A7Ivku70GPnV4/epp
	joFCgpGwuEJE3J8mBt9bGfEXYCrr/zJOcIjGBXKleyLDCj+3mek/uNX3
X-Gm-Gg: AZFdTZc9BEnL8JhteYWF/vDx6NYjCtAzBhMmq+dC24/LIBpwlXyI+QoOCY3C/PxMyWF
	wUISVed0cICO5cUid9j4r1ock+NYQPqDf6Un8VeXcpLXX4CW3CrMPG12Xci6HZOS1sXJ8IvJzp1
	kawYt5ylZDujl4A+UcB9xQPPIlOVwm9IKHjWKj2+gs2r5qzFScaOVNXFITOry4UYWyZLXTaeMbg
	sYC0Z/sBm/XQGtELgdWQbOMqEHkVQVlqRJ1wDuuM4Su9h4jEP7Zm2IDm2nQRpgIT7ZX9oLKleTT
	mR7xBpPTFi7TCR2daPy3mKoFLRiFHZAeiMbZL/6iMOhxjE7x7YlU/O6V3okJS31PAy4208tRRTh
	NitTY1vmdW9f6qOBU783jUVC1+WfQjKuQRzx/xc7aPOgHrTuLIxV1zc3w4XQ1RZwSDE2rFAK2pF
	4yn2bC8pYjyzFI0rpszogLdcbunZ03tFwdsdNcAjm4HFSGWAtRq7DLgHypUu6movwF7C2/R/QCf
	TCqiKACRedsmsQcAkpFH5bKYxIK2CuYOG5JH/6SiAZQ3J4NUh2s/2YaehD5PVcSuU2GyhCpYtM6
	gVJLnbmoRFgkw8RK1C4WmXo14SXYr6wa9MA/XJXXHI47kWy5f3eh0eJwGVXE4odTBUwQWIhgJjn
	rnbzdBHgIdLdlmerrae+qSjmkz4DfT4Drmm3Uco6R3L/HDRS28xPLVqOoYQ==
X-Received: by 2002:a05:6122:6b08:b0:5f0:3994:62e9 with SMTP id 71dfb90a1353d-5f03994665bmr6469933e0c.11.1796747240863;
        Tue, 08 Dec 2026 08:27:20 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dbbf48sm6655979241.8.2026.12.08.08.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:27:20 -0800 (PST)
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
Date: Tue, 08 Dec 2026 08:27:18 -0800
Message-Id: <DNFHQMBR5QZY.SLQ8NNJ50PN5@gmail.com>
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Jarkko Sakkinen"
 <jarkko@kernel.org>, <fsdevel@vger.kernel.org>
Cc: <bpf@vger.kernel.org>, <containers@lists.linux.dev>,
 <linux-api@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-integrity@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-security-module@vger.kernel.org>, "Aleksa Sarai"
 <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov"
 <ast@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Andy Lutomirski" <luto@amacapital.net>,
 "Arnd Bergmann" <arnd@arndb.de>, "Baolin Wang"
 <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>,
 "Christian Brauner" <brauner@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>,
 "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "Georgia Garcia"
 <georgia.garcia@canonical.com>, "Giuseppe Scrivano"
 <giuseppe@scrivano.org>, =?utf-8?q?G=C3=BCnther_Noack?=
 <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James Morris"
 <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe"
 <jgg@nvidia.com>, "Jeff Layton" <jlayton@kernel.org>, "Jiri Olsa"
 <jolsa@kernel.org>, "John Johansen" <john.johansen@canonical.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josef Bacik" <josef@toxicpanda.com>,
 "Juri Lelli" <juri.lelli@redhat.com>, "Kees Cook" <kees@kernel.org>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "KP Singh" <kpsingh@kernel.org>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart Poettering"
 <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Matt Bobrowski" <matt@bobrowski.net>, "Mel Gorman"
 <mgorman@suse.de>, "Michal Hocko" <mhocko@suse.com>,
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, "Mike Rapoport"
 <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov"
 <oleg@redhat.com>, "Paul Moore" <paul@paul-moore.com>, "Pavel Tikhomirov"
 <ptikhomirov@virtuozzo.com>, "Peter Zijlstra" <peterz@infradead.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Serge E. Hallyn"
 <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Valentin Schneider" <vschneid@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Zygmunt Krynicki"
 <zygmunt.krynicki@canonical.com>
X-Mailer: aerc 0.22.0
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>
In-Reply-To: <a64fd9ab-ac89-4f9e-a833-6c43436d7e83@kernel.org>

On Tue Dec 8, 2026 at 6:57 AM PST, David Hildenbrand (Arm) wrote:
> On 12/8/26 15:44, Jarkko Sakkinen wrote:
>> This is an outcome of my own analysis, which I'm quite happy about after
>> all this, as I could understand the role of Cells finaly, and harmonize
>> the architecture accordingly. My personal take is that the sum is better
>> than its parts.
>>=20
>> This is a pretty good ending for this season. I think, despite the mayhe=
m,
>> it was good that I took this to the end up to this point. I would never
>> have been able to understand Cells as well as I do now, and get is
>> value, if I had not gone through the rabbit hole. I'll just leave it
>> there.
>>=20
>> Hope this provides some insight, regardless of standing point on this
>> matter. The definition of Cells can be freely corrected as I just wrote
>> down my informal understanding of it.
>>=20
>> Thank you.
>
> I think you now sent 5 revisions since a human last replied.
>
> Please stop sending new revisions until you received some proper feedback=
 on the
> approach from relevant maintainers.

+1

Jarkko,
pls stop cc-ing me or bpf mailing list for all future reposts.
None of it is relevant to bpf.
