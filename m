Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796414381;
	b=hXKHBhjNeRWxYttf0A29Li1BYAcnMXhh1WWBVuri0WhLi7h64Gnhl0Cum8I0L0nWMGbB
	 YJHrbvugCtiLdsiftoMjWfkwLWZhunWB3neYMiL/XObvHnxIfwK09rT2wvHea1QOoNpTe
	 17IgLWYU77uoFSNg6w1SHtoD9xXb4yKRaFqNOaPfClZU5eAnqbiPQpVMK+/o1yq1v+g31
	 FG87IKPO4fR1oN3WQiPLqsg9Pr4yQbGDTJwOR/hdnFde5OzyMZKoa1OciBNiY9vmzW/N2
	 PrtbEaG1OtZeDTrDeA0qIIG+zF/Gj0aZCUAgGmFWtX5PveTSr+WrlFvZYO3vsPajLXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
	b=grfy3T+vUFFzUZLH2Bhm990j6Rog9UfCT7QicmZ9nEz9ttMfz38Nypxl/iTrQtU/pog1
	 D2HsBxKKT2+cqIJBW8BZ397baDu8RbUPh9x5FkT9WD7AOU05AKQMZ3L/OQrFVe98FohEf
	 As3JaqFiZDpzLshZroC737vfbDRVN8Vi2yBQgfd0RfUPIhKWfhH9YLixAjQeCBUX/ns+L
	 5/jfO7mVx8+anTZS0Z961YvbZpTZStgTDQrJue1Kty0KAxh2DEfmA0SI8FKHW2GvL9mvt
	 P4PJtDGn1m8bOWa3rkosFmaelfMfwymF5gBRtHtfKjRfMWl9dmrYGfIUcE+t61HVGfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhHacypC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32BC606A692
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 19:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32BC606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhHacypC
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4c2da74c0so7630027b3.1
        for <linux-integrity@vger.kernel.org>; Fri, 04 Dec 2026 11:59:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796414380; cv=none;
        d=google.com; s=arc-20260327;
        b=cKiccFgOR1z78ziRV1uP+P8mYKFLhv7rFP80ksXJHllsG12eOUpgsf3U8LA9WK35SK
         yBV58iyyGM6Hya9THpiSH6tHGsOoMTRlOl/SC64NBf1+/xPcrH9CVA+rUKTQnw8Pm/1V
         WkR42/8kp+oHsgn6qkDnMwG7RN+8ZeoTXOGUDZmXyeCrNsduOrcYnTKk9GulguXg65/Z
         T/mL8Z8aAGhN2O2AgIA8OOqK2Ja1TisPw+1e8DX4YfDIDJag2Xa2YSfbZmufiFGGYzR+
         JkCzMObCG9vLsEDgTURyLCydSt1OkneHOB5/Yta9w4CZAtj2N/wffcEzD5ifRyTMCCJN
         jpcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
        fh=eCbGSttkt3uvAOBa7F4tDMGkpJLyP2Hqv8c1Y89G1cM=;
        b=sQO42VoIJPJIa+mLWb31eFSV2SuRNBet9Bkudr1xghtPLh2sqcdQFnZjjMnPhJLGQg
         xfran3XO/PjKYX1rOKaZ/KrPGw18a2VhNx4y7idfRU7duK+4Q+UGCsvSv6GtMAtJbt/v
         yS/z6GdbKCCMCw3imgdOhLU4y80GL0e7kPdI+G7wBFEUtM30Jzr/IlWfbTuWV3LX0PzI
         UMAz4jCfZ/SzJOD0quv0SsGd1Jy+OB1C7TDkm9hlmfqr5vj2MvYC2cE99ytL3vxJDSyj
         EZVEMWdmOLFrazrknb0HJau6izHg70I6KFm79cGCcGmhZgOsVI+ZUUhNc1YD1Bw5xe49
         H0XQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414380; x=1797019180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
        b=LhHacypCVZPWDPRjWbpMnENGHj/EFkZ15qjmZF+vrc7SbW+l0yHrKLNpAeyNiYTOjs
         u7I1EEh6DX0pp/Ul1Ogbhj9Z+rnYGZ/NdcLrcfJutzYaEYGRQ/aNK3W5R2pbwwXmQoxT
         eGsh8NWek6EQooGLAYu4rJfGd6Fyh56J860FWktfGy+VjEXVY2UC3OoTUAxFgI0cF1DQ
         Kp01dwj2TEvX6vHnS+W5uHQRaXkbQNkPii3vI6dIQrLT8r/KBBC7Dk46ftrwQSbhMxTv
         F0Vbfp9HtG2Ui7hyNPEutDeCCtUmfDdf8RUcFPKoDSZ/VDkVuSxGL3oVoUCyAEQJuMTB
         ps1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414380; x=1797019180;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lgjeiz3vsAQ6s+8Jok5Brqhojqs5Kl415tpsX2aXRYY=;
        b=Vd4KgkkL/Luj2LFXC60XWLJaiwjcnCQQmZsa7oqz1e1Bo7lWFd2huGsA1A2mh8vrtD
         XzoiWHt9N8iOxIgNf+pQHnc9NM7ezSIP0RKpiEUeapbeUc+axENnE46uLmXfCRzBV/ky
         Ld8kxaNXFZ/Cs2DCDYbC07b3ttl2b9hV84YiQnVRzBZkyhH5eDNboElx0G163Gm0G/hq
         bRzkQvTiNzfhXzEzzEhjSz3mmR2AtfRm91GnkdF2PZ/yz1GwKa5g70DITBLH333deOyg
         oWd7sumYw7DtbfL9PfW/yhxEZ4MRavXlbwuceCpwR8g2+4oobl+2RPmlKxKN0WIeeUHT
         EHew==
X-Forwarded-Encrypted: i=1; AL+hErHYv72NGS74oA0Jcz1nbKQWJjsSayRIVf17veA/o7zJvz5rgAB+5YNvW76NP/lpUyXjIvo4MXPSE6ey9coAX4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaeMjnmnvV25FuTYQtu/IVsONa2d/Nk5SlvO28eGR/yPREaECq
	a0Tif5eg/JPIoJXheWJwPzTFXQRgMLFxIjAifCIT4UYcGkAhz6ZpLgJswNsPKaxigjEqz189sux
	Q0nkTGGvuA9VwHp3C+9cozzbwJ43zIaE=
X-Gm-Gg: AZFdTZce3QZHe1RPcEXSWVW82JQVTKyF0c4BIOb6YwSXeNyLbTxad1NrOmoL5wQCHqb
	z0fmyGf2qKHLf6MhotDfENe49dCFKDAICBNS7lzLYCyBocPFVZ3IPaQk2pe34S9qekNzVOm35i+
	smtDcaWgwxaaS9fYYl5sbgaRK3cOG8Ws3VVX0Avx9p9O5a5Q58qMDPM4eM+OKQ+v/Nuo7Orj/m3
	CrIi2ZCpyp7VP2kOGYUF7S7xkp7oS+iVHSwm1OmYxevG9W8ZyZzMeIh9SxXaHQk/Mj+gUZo1as8
	eneKDx1vT49ehW4ENS4StOOTiV3a+70pAc+tGHibOyVWuI0jdjMlRmAQsO28TRgBhYnGTMUzJb4
	15ulHFQXCik4NEEU+Tr8sDDA70q5zfiXth1xd9w==
X-Received: by 2002:a05:690c:60c1:b0:8b4:e2be:7a6c with SMTP id
 00721157ae682-8b660d39e42mr13684887b3.32.1796414379735; Fri, 04 Dec 2026
 11:59:39 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204155438.1413411-1-a.s.protopopov@gmail.com> <DNC7I5Q38GDO.3OL0XC66PVI5U@gmail.com>
In-Reply-To: <DNC7I5Q38GDO.3OL0XC66PVI5U@gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Fri, 4 Dec 2026 20:59:28 +0100
X-Gm-Features: Aa3M54qMXqN5uKKXqAqg0zv7x9U-qB_gOckYrJw2J_BfBdoYIXyvzgBYL-0867M
Message-ID: <CAGn_ityzrRzgYShoaHiUUn_2X3sryVaZ9w8NqukfcWKBD41MfQ@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/6] bpf: Use the xattr kfuncs on six more
 inode hooks
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Mimi Zohar <zohar@linux.ibm.com>, Roberto Sassu <roberto.sassu@huawei.com>, bpf@vger.kernel.org, 
	linux-integrity@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:48=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Fri Dec 4, 2026 at 3:54 PM UTC, Anton Protopopov wrote:
> >  fs/bpf_fs_kfuncs.c                            |  55 ++++++++-
>
> Pls do not respin due to bot findings until you get an ok from Christian.

Ok, got it, thanks.

>
> pw-bot: cr
