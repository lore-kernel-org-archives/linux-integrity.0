Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751462;
	b=emSEvcTYwH/qWSy7JfxpGgyakWcVQc6ShFRkQAxT54g1EaLXBuhGtxsFza+br2pW+5A5
	 0dFvGHFVFhf7czKm3APqcmmzgpuQKGwvBqslWXW1wygiPKpZoVzqqcNGA8gE0f3AkO4en
	 aZrfAMYqE6oAr3W5f94KYkqOQ6aZ4S2V34L5aCqnu7OYSJEsit1SO8TLFrbRVmKUScjKz
	 IT2b30T7kpPZ/whK0ZS+6eMHIwfFBVSdYQ8zlNYDibMHFZmQzEq45ulBBLotBBvIavjlD
	 7akxdOf1/iMgL3DWdMmt68mRx8MScPbL83MI5lUzq7MkaJUgknCtXrG+KUqtHCyfzWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tzJmqkZzhaw/vkTT9OZFqdtufEsoGQ+zGTm7cusZEwo=;
	b=v/g+VBfcbYyMvBEsdrWenhYTXcotioEmo+6hbac/7b7puVcjPOBs8thjkO1CVz4Ds3NP
	 ZUFSSyyX+JQXq0uXieAEhSd4yPEpAA0HWou8tw6NDml0QsKWw7o+HXHk8fu76G6pZDnG+
	 ws7bs/h21tj6la24fNeHHLv9G57uYR2W2Ni7swZ0bHZULl2WXAks+AMaPrafRYraPZm3g
	 Ber/71rOS98w46eo01ghrO75iKyEpOMp4RiBR4uQTGa8JVgy+QFpWKIbZtIBoGyGtbOtn
	 tIKh/hQJIinfHuSgBnAx9ME7ZoZt5lKq9tilU9zdI5M9Xru/tKxhq672smGH3LuyNww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G8W/Y+mN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACCD606A325
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 07:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACCD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8W/Y+mN
Received: by mail-yx2-f6.google.com with SMTP id 00721157ae682-8b8fc002b83so47257b3.1
        for <linux-integrity@vger.kernel.org>; Sat, 19 Dec 2026 23:24:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751461; cv=none;
        d=google.com; s=arc-20260327;
        b=ffH1rxOQzIipvqsAF0G4ZoLYx1ZBn0ntpmB/4qj2SvFbMj/ze6DAyRNI6Y63Jm5EIY
         ULG+ibi4a/Jn4btXWELfbWTk90Mp93of4fsj8XwpteSG+RR+B5RpDeOh+JblNfgKd/g+
         cSDrbo7tVO725re1yhfF8XvlME4HR3PbMBRF4+vuzcKbdDVHdtaLzKp62RzBxqA+0UDb
         IEO7VwvmasDxy4uVEfgnMnhf5Qt23HkpaO5s2FJF2S67lAC0qSPNTR/mCBJmpH6ssmQ2
         JlV6NG9Vjo6iieTzsIkEghCKg4CYviIZpzilUlFNas/FxWNwtJrWEruJ69axA7iscpSe
         1eaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tzJmqkZzhaw/vkTT9OZFqdtufEsoGQ+zGTm7cusZEwo=;
        fh=14d4l3SBJpqL3y22RWmukrLDGubALHzMkubv64Tdgj0=;
        b=tCgsp7x26WMc5yP9SEAL0wkcEstj6lQbkIzl4GTsK/JBPGiAi/Lwr908ikRwpBGUqv
         z+S6mVWLkLsHXfbGUXtraJu5Gc0/jBLb1MyDulPxcYPx2b7BR2nNmGUlSt50IldDIWhf
         WQbUQEIfo1rvWpoQRuHfDolPVggGAI50uSZPgRrb2YAVnxFRGc/HJDnVfm/f2lvcskL/
         oueM1OWyfJZ10Gj6nsmVVlcAx5U4828NmDcM7h1No778GnjHg/YMlmHxD/nA2X/Rwlfe
         4BSYazWkpSTCNREnLx1mMJyoT/8SYyoOrMOgYqq9R0lceC+IlaA2Ae8xEoacZXJTljG9
         LNeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751461; x=1798356261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tzJmqkZzhaw/vkTT9OZFqdtufEsoGQ+zGTm7cusZEwo=;
        b=G8W/Y+mNIEUJiUMIEYHoDyQawaxhE/rpjpHZc9Yqq2NMcHw5+rYWpoCXmL835AleHj
         KDdQ3jv+ChZrQrj6uWvEsuur/uOEyfeagHo5DAgFk16+uZSbddywXK2lj3K+GYfxOKVz
         5REkI3HD8ng+Gqx5+MvQeAC6vsEs8GmaSMhSLODhLSdSqqtnbrocbHT5UfjoeTi2NuFJ
         +nWgoWwVh3fEqMdK88AVmkY5d7b0qWqbyVAqoh3qYLT9IsY8MMHw1ZJFRTFglnremQ0N
         9lXlXOKOMgMYFAO6NIxw4dSLWQnBRETyvLhvg9pYuNRCXQnFtFpKZlo72jYE/Cw2LOmt
         ACbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751461; x=1798356261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tzJmqkZzhaw/vkTT9OZFqdtufEsoGQ+zGTm7cusZEwo=;
        b=JTLLewPOUfoCFzk1Bu0iQryOc5driorDHoQ3v7g8p2r00GTdq+5pal6JXcM6yk0Jx0
         ulWkArUHmDY5I1O0ArcYIark1/luBv68lIPLB6b6hh2y/Br6odW0D553a0YXdaTdHoIV
         wy0vaznAz/+1xIv2jfKU2zWt9v70H2zTRbG8UkcfJoVvqyFMHxl9kShtkxs97ICSqRSr
         UGQ1sBvMe9cyCNBOOpRUrHGN3kRdwm4IGQ+yY/WvPhGF7WaSEwf6b5RuW2jrn3LpBi+D
         PK4WOb75oL14zbKiXYf9hwj7pawYWjP5Nblu/iP3ZZRelJ8KP7fUDZ2MRl0UYazYmE/7
         BHDw==
X-Forwarded-Encrypted: i=1; AL+hErE7aOkR/qdd/wD0npPGfGm8D+AANLliCRha6ez01Njqer/rvGN8dwPlkrcM/AZ8Vb/VY4zjwCp3BvlMVS8xogQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5w4bFvnCySyZKfs9deCijR+ABba3bWJ+eS3dYqpacs3rwy5YA
	+M0Qd+a9snusueMal1d1NAOIYtq0/4zDr/v1ElzHDXvyOVG2dOfDMa/2s59J31AZyBdUdxoO0SN
	5nHfC12/ZPh/xLgDmP3s1DuT+z48QfBU=
X-Gm-Gg: AZFdTZeeU324HwAAsNREejmFCg3AXbQ7Vm0+JjlwMvqwVx8srDfR65qIyFhxNjnRWn6
	rDAA5QWtPE7PmHUtZcq5ySFy+h/4gt5PafirhNkBIZCbg5hXKg9Ot4vXCXjjl56fkOE/d/ngggX
	KYnsuNHRyhK6d5in1xiF2tMrRTr7jfplW2oln5LnVYG0PYIIDPM4X59DaaX10n5iKLaBpDYtUlj
	OTY0nDS1qMOu0iPEVC3OZrJE4pGfDTdsL6YVJCp91UlB+pgtX6RfKh2EilzuKhivICu9LGnRZKE
	Ep4rc5Ti2TNZRgm3rrYv0pInvS+M8t1oK2a1IOW/cEhjjP4bs5oONhTEo9vTjJhtr17VkVH0U12
	dMnGnNKqRDRdfTRE6IbyMtT6jE/0k85EMEBZXVRLlr5++JakL3TFm523UtrU=
X-Received: by 2002:a05:690c:a0c9:b0:8b4:d6ad:55f9 with SMTP id
 00721157ae682-8b8e33cfa79mr10176587b3.16.1797751461021; Sat, 19 Dec 2026
 23:24:21 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044643.3921444-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219044643.3921444-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:24:09 +0800
X-Gm-Features: Aa3M54o0m4AsLU5c1N0lVFU5a7mTvtuJfvoHl1ceBhXdaaW2n-258E4ONTUr-f8
Message-ID: <CAAwbnpf2MxEnPivj1ab+vuuZc+ofuik+cmtqob3dKWn=dCDD_g@mail.gmail.com>
Subject: Re: [PATCH] tpm: flush space only for resource-managed commands
To: peterhuewe@gmx.de, jarkko@kernel.org
Cc: jgg@ziepe.ca, noodles@meta.com, linux-integrity@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:46=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> A failed command sent through /dev/tpm0 has no resource-managed space.
> Flushing the chip work space in that case can invalidate sessions left
> there by a previous /dev/tpmrm0 command.
>
> Only flush the work space for a command that used a resource-managed
> space.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: e3aaebcbb7c6 ("tpm: Clean up TPM space after command failure")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  drivers/char/tpm/tpm-dev-common.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/char/tpm/tpm-dev-common.c b/drivers/char/tpm/tpm-dev=
-common.c
> index ee91f45..5c12a11 100644
> --- a/drivers/char/tpm/tpm-dev-common.c
> +++ b/drivers/char/tpm/tpm-dev-common.c
> @@ -50,7 +50,7 @@ static ssize_t tpm_dev_transmit(struct tpm_chip *chip, =
struct tpm_space *space,
>
>         if (!ret)
>                 ret =3D tpm2_commit_space(chip, space, buf, &len);
> -       else
> +       else if (space)
>                 tpm2_flush_space(chip);
>
>  out_rc:
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
