Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796846718;
	b=GUpD0EnJecvdG+cBcDkYI2nVEpKlnE0EuHgEZgbgwEEBV/dYgIndMDo4jwko5aNF+Cmu
	 0ezcZT6OY+Hvdug85LtfD+5uz5eDxmOmQrXPK3+j1riXWJtSJ2b39XxLdljydv26exTzc
	 tBcpRBe/h5iULR9PwbE9yvJzu8n6jbxoHo4mzjCXAFwDwvIrOJ1YymKzbKu6VYVZDutx/
	 E2UWduYLGxKq1MFR+eysgDGMShScXw7pi9rS5gvMF7/esBxelWDxXTfCzNGqyoRgUrJue
	 F9QRE+1dVrQpZ8Q7nYHngtefWj8J4hNAMxXMIUAdJSGBcsNuNmhv0P87MPYj/KJhkKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
	b=rY1QXLwkIQAc6ItvBT9FnIExYBpJXtbnMhTZntsSI5svjNyrTiFOGclDojYQvOmO3bgI
	 0ZB1uh60IdJBs8l08zM7hyemte9Om9/Ei7U+ehXEmm6ihA/P9crN1UoKhuzHnQ0ySYdrh
	 rHQwfHeHWqhHjMaKrf3pFufnK8lsAOCyDytigkhf/iA97Grnt3lEJga3gOAe0t1lbm305
	 2W4iQ3Ofby3Pd7YLORN3rscMYdGmK+qvw3JZxZYj4T7/BAJho8s0ajh21pvYRLz+WWW6Q
	 N/KlLH+FJiWcgpxB1AaMAl/hXCzWsbymzBONs1En1lgzQ6ZxaSW/TB5Blg2dzfDrq3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=TuNi1QoI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D58606A31D
	for <linux-integrity@vger.kernel.org>; Wed,  9 Dec 2026 20:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=TuNi1QoI
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b595601695so12087107b3.3
        for <linux-integrity@vger.kernel.org>; Wed, 09 Dec 2026 12:05:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796846717; cv=none;
        d=google.com; s=arc-20260327;
        b=MzutUO3Yfy1Cl92bepuIcGiBmADTpHvwWiZbdyZ0PG3CZZiI84/wuypNISbkeEyA7y
         UMDMWgiUKTCXf5OJwJTSIU81Xqv1xrVtQA/AWXoBuSf4cV71TaMGu9pNDjgwv3mPgktY
         PO6ofPkVbQZyIZ2p+fZwgdlKemOA0LoqGJpFcIpL/i5s8Zq6lAOukjf274Kiog+wmQ1A
         zLx34S3Sru400HZSXELaswjcSknmxC76ZeVujBJ0oticYtFRqbJfZu5OT5z5OIdJfaQa
         pD7XI/ozsXW2yzfM90p6czuzejqjTHiS00qJaanBY4sEd1oDjo5qrFfQjVmioTOzd5yV
         +Qmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
        fh=kVaQg6dyKPyxw70SBD+Vy/S6yizdMCDUCa3Gn6V6Tpo=;
        b=Vq6s28LJPCsLa2VtclhkBdCgoEQo5hhQTkTOTltNwL5/X1EKwo4qcGilAjbthJjPOz
         7iWdFRbQFGwOaKCqxlKOrV1qyk77qWMjs9wBVlcFVlJfKLchOA0y1MU4lCma5F4ZXrH/
         QeFZDla9Vo+bK9UNqspOjZF1tXTkqf8CEKeJrQ6VHBNyAPMlRJJ/aqlCJv1uU2VFgHvg
         e1NP2XV8X4DRpr7VNIkuGfG4h6lQsphLEqDPKJ9BCkDpPhd1r4ldUrRO0dX9zt5/HRbo
         kETuQTkBakKBjiAmYFn2st0o/F+oNeXK/+WJ089bmA0tCSKqnhWOLzPtqRxVhGsB3vvJ
         CgeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1796846717; x=1797451517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
        b=TuNi1QoIfFr7yoE6YBdHT+Roy5X6P0tyR8WopdA3tdqMdU6feYOylm7zvMKEKevBg0
         G1r+I/yeuT8gQja4qFsPoqjNLMdUyeymBUMucNXKcSCE9SFWoXlP5hD98XFE9uHkbHV5
         e8vTibaPj03vsp4bjDwNaGax2cGtFSfjGuRbWDTPCJ+Hz2Z9o3yeEQTyDE1c5GKHYzzo
         J0BHSwmJym/+Tuv48FzVf4aDTtLoGWRnOiH9RrFeqLOLL/tK7SjmwqW+zzjORHVnigb0
         HapZ108NSgYO3i85i/qV+ievUi1dPvkYgtGXd1ef47HQwO+GSrHPikrqJyM4/QBtRHpG
         G5mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846717; x=1797451517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
        b=jH/Xtff0U1/ASAI95Vm84JXKT7zt49XbM0zl9my/uri8UjJl3Nw8Qem6yGYH+vKjFE
         gI6BcsWp/Y5uKtWxLLIGely+CKCDt/Dw8UTb/Oid1KBfw6IB7CHfWUoDF8WwZLdRZVJL
         htJsa8oILo2RZH+q6KGxx+MZhosplIUUtbVffVPgX+qJbcxUGEWizcry0QbXGwlRgq2J
         SYgVQ/Q3fxVq3u3G8PH3mwF2U9T6QUAvBLdJs96vZzmQvvknTL7prap7DZa2hMXG9EZ0
         e+UEYSSN0XSSYeA75OEEUlh4wQDlAE0L89tzJGYnWqgQ/teSPozbSO4PJFcFnJax9B/R
         cfRg==
X-Forwarded-Encrypted: i=1; AL+hErFacqHWYwprwsHpUkS6sJzoCil8v7nN8k5LqAFrpIYGYsp70qLRs17olvVK+ncCf0qbDAwJkw3uJSsi/niVnNY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+whE6dWg58dKO1WFt+0eP8nERLAcdUnTqp7GTP8l9lrVtz2WLt
	B4fzCBcsTIlQc/00IELJuwi6yqzf/8W2aOwqG/iTf+cnZwMwMNHHC09yYopffMlVg/hIm+LTthW
	1Lt7YNbPMWt/1DaARm4RWbKDZCa8BVGzYyJoBoNWR9SU=
X-Gm-Gg: AZFdTZc5SI9G7tntel+jkI60GCl95YFI5nZFVUiJolcUCGFbSrQZJFqzCDi4Xm2tZF2
	UYDaQrweOGdqn6EIz29nWZmi8aMROiDFsknLCyVCD3IGmK9vARWl6Qfl6fxv3kZA54WKHosdDTw
	VAtmF+A2+221sqKrMa2QScVi3T708W+D7NHDy3Z5jpKT+ISy6lcu5euGVp2Pg/yrPhTISExc8jZ
	NAbdU05wPbFLC7FjdqIcjd1MQ3a9KFNYCY8MB6U41/uiP04fq3lZXCJ30RG0krivmZnJJJ9ZI6Q
	7HIlKogw4ft2gbOsuXx9p3J1IbHn6YIIj/UvjheZ/PyZZ37Iw7gjm8hKRBehqPjmls2QFQS2g16
	RXwdpNsaf/067ub1orovkhLaYZLLEW3Ky0bRUz1c3FmyPy+PcPIGqTYus2Coc/1cfBAKlQX1X4B
	puSXwAKfV/zeitmiGDjZyWNGF4FnfDIWn/PuYO6A==
X-Received: by 2002:a05:690c:288:b0:8b5:5da1:618e with SMTP id
 00721157ae682-8b735a95d41mr14553707b3.30.1796846716752; Wed, 09 Dec 2026
 12:05:16 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 12:05:15 -0800
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261209111108.136545-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com> <20261209111108.136545-1-ampr.mhd@gmail.com>
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 9 Dec 2026 12:05:15 -0800
X-Gm-Features: Aa3M54pa8EvnNUPZa-in3KO1Bhti9Pg7DwHpDIpKpGgIToPZ6mK_T5LCsGUZLzk
Message-ID: <CADaX-_aM_ExC6WH_0qvhet_W0jKn_4zO2mrP=BPOeMCxYB=jXA@mail.gmail.com>
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms
 in pkcs7_get_digest()
To: ampr.mhd@gmail.com
Cc: dhowells@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Muhammad,

Thanks for reproducing it independently. Agreed on attribution: your
v2 found the
digest handling problem, my report covered the stack overflow it causes in
ima_eventdigest_init_common(). Reported-by for both of us on the final
fix is fine
by me, and I'm happy to test whichever version David picks.

Gy=C3=B6rgy
