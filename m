Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797071051;
	b=ID8lCD+vlyD9qoTypNAAFeeQcRlzzHMIJrwrsLj40vcNSufWAqgZCOibZJVCrCOR2yzb
	 L94ZpuDxTgicF6il42odbsd2BAP3yIODiqDe4m4dx5trcqRLLDtpabNXsjm4N/EM49Ei8
	 LP1FR7UgQk7iZYbyxirT5jxTi2W1EGHp+dzQa6jMkN1c5Du9rRZdtmpw2Yi/LiM1488/w
	 jaUjtV8eqT3ek7cYCfQfztMLqGxftV8yO7mA5XyEJ5Cu61735i1cLRrnpwBiM33wE92yK
	 c246O4Qi9MtAy9raeETsNJH0OPI5gIpGuoWwg5sclmJNKFqkdLBpnR8tQWCHZnmcXEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
	b=27vt7jt1z6FFkGvZPNbXLuEuNi3xY94IYX//Fr2+nrOEXb53RKwbbU9LY8CBcTkJ94Ni
	 k2bShJNFTIX8pWJdZMsalu6Qv+04KMzWH4x1d7bOeeAcukbIdqOKnFHFlUg6udT/ueWyz
	 3LO+sTQeVENyAGpfudqBu2kC5XDcBhaUw+48usDl3rDWeK4YDxaxYHd6UzizrNNofYJsD
	 HhaKxSv9cNTCCkYCbehdRRj0ZQ2IXkvDLw1Jv6S60jUCH9K97vYTubOxMaBBEEbrqZGtP
	 NEhuExil/sfzgLpNSVckGSGhAKQ9y4A5pMs/aWhBve7SrzvMrIrOVBIv5+7Bd4l84vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=w4M574lo;
	arc=fail smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50083606A680
	for <linux-integrity@vger.kernel.org>; Sat, 12 Dec 2026 10:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50083606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=w4M574lo
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67db1f6f50eso1678952d50.0
        for <linux-integrity@vger.kernel.org>; Sat, 12 Dec 2026 02:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797071050; cv=none;
        d=google.com; s=arc-20260327;
        b=ZbYE0w3AdISUeRJQ5lVmK0TF4Lm6x/j/yuKJBdhV3TryHjg6pCIbJEPBUboNe4IbkF
         j/hREFtJH6ci25kolSQFGJtp5nANRoWawLbEXf8KdiZYwhTJrV9+Gq31YDdcNdTaHiQF
         htYUF5p/wG3/tH56mRHp1tILcLm5XoBXTC89iqnPSPYu7wK2eE6OvWZVuCpOJnqmg52s
         mfmm3v2YIuQ38O3kOaiv+MUCLMhbSkpjs6dH3QawYynsxrbKph396KyHvJKQ172+SEuE
         E+Z3isax1DT7ym3Xy3x0sE494TvTQ/UYUGVjy9f9S4d+8XC9sgpTAEa7IfOevustm5ul
         LwRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        fh=Adilm/7AftnftrMS5QSSHs92IQdL0AZRWWaYwdlpR94=;
        b=Q7PWuaXXPSulK/SLwms8W4zG/T1UUlVtYkXLWaazGsf2fCQ+HU07i8+A17OZtMdZ9/
         j33dDJ5aw8vsTMOahi9xUHDkOvi7Ch4tewAXgblkgY6NmXObUQuKLeMBOD/KccD7jZwa
         zDnrBSrRHkDim8mCU8fXVypUwIeqbDqYCecG6UaaYebwwZVkO9BhkAMhbGLhGnC1a2MT
         SE4Hr4lQB9E+Rk8tCEO0YZ/gsZOhdqRF3JQ9hpy17dGITtnoCgKhS2RP5dwrveZEUUyw
         D0URogrxeZ+x588I0oQrZ+CbruWT5F88FqKoCiTlX0aA+fgs6uLp6Uma27SFWYZ9DyXS
         U5wA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1797071050; x=1797675850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        b=w4M574loplsjYI0WlCl2GaxgNjWeA9CS7Wl7GJUz1Mig38ZP0MsdqRLvKXxMfKpgwa
         D5wZcugSgqvLAV0y2MehU+3cGahGGUjvx7/D+hcUJRqZ5sXd0GdXLaCXEs0AN/3STFt3
         kUuxrIQXZcd05Wfuk+puvj7/zQzEMYRROffbaRBalyA3y5t495Tn/WNw08HLk4HvarNn
         Mxc9ozQZZDSi8Se4aWo1qklR39Z+FVD6IZmOv7AmL8HkJoweWtEffrKiMGb6dd0fC3tt
         IWG4F/SUR3OytK2vqMpvBNgcvNdqvxXbNnIpwluMQNgZgt7tvoGKTjNrNxGDaWLOrxyt
         Fahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071050; x=1797675850;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvmYaL/6v6uoIUoFUPgcYuZAV6a/iy2+gdjsbrerPXY=;
        b=CljT9b1+LevJxvBxqcjyuVeRHLkzayLIJGY5CkANQvcYTJxFsX+NOv7xH7bXU6aJmg
         FSx1rflKBKT5PWl9fZiilDdt5yqXgNJkY9hEQSp3Rp2FU3pTT7incQRVUM8xdz2e9MMu
         QIIFy2fG0WXDiyWUx4S80LcZVaK/xkKA5L+oG+s4xBwrQzGu+Xffi6TftGg/g5IP2SaL
         hi+RwIqQqtk4GIbNzqZ3Wn6kvzvzbEcaMRPtyQJ3EzaV/HWiVvcjMjgQokl/nIy2pykg
         Qplb3t+64s9QcO3NQXeD+tze04rObV7rhhmFRWtVN6FckAuGmu9t3xjv59frYtQG4rrc
         651Q==
X-Forwarded-Encrypted: i=1; AL+hErG2gtJSZAr92wkGFgC+/ruFagtwQqDvo8aWyBaiEzYYdjBP4nVL8bBVsx6Wctqr7pP2IcmSTiePVK7A58Kfpn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt3SEIb2r9npv3tVuPhKyZy2MB1fAUs4VCd8IiovpCja1fZWLb
	hiYvW5nBwaEWtreAW5tEx+/zmQ7muRsydzgHtYgpWsGrNZzqVtcEnuWBGIQuy15ryCUCKR1yPXb
	5T4rUd8kv4GDyhhuTTRmd3KqFWd4yBPvnmuSRzgZux7Y=
X-Gm-Gg: AZFdTZdRFO/2BFWLlad8hsJb+4j60QZ762e3Sy0mwrWmevshgh/osAgf5yBpYBX7LLO
	GUL/p4j/GlZ34MxZrp9ZGOXiTKEZts+2hC5Cd3WUAsi+0czbbnUEN6wjm0qMTURueJCQAWppvUF
	PkY8tg3y6fuUt0UTXoN4NzBRq5YoxCU0pRKJJLfWEY7ytu8uWlKE65cKI9uJi9xILUNkI5Uc6x1
	Q0P6GSfF8omoiOE48wcQaBRAcl938jpSD7UPISKJ7Z164j/FzT4tfX+zh1HWy9tFFIszTb9z5aV
	RNL0gzN1JFlKTaa8SLGjr7apMhikVAPpRytwqXdyqCniwUocP4Rd9PctjFpLC4hSPj6pfQfDtDd
	xhys+NrNoA+iL0UBhQO465Z+jb98ues/z7kwsRgXNXC2usJUg9mb6M2x5wAt0ddXtXPt3svWYz7
	OInYCc19sgf0quXost30w4FGCwZNO3piRGHzWCT6F6HiEqPzX9oZq5/o953Xc=
X-Received: by 2002:a05:690e:11cc:b0:679:985a:3fc3 with SMTP id
 956f58d0204a3-68067e6698fmr135378d50.85.1797071050321; Sat, 12 Dec 2026
 02:24:10 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 05:24:08 -0500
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
Date: Sat, 12 Dec 2026 05:24:08 -0500
X-Gm-Features: Aa3M54riBkB-htOYoRMEkKuAPb_5Sb-L60D-GWEDofZkNOcH5vqAoIqQfARPgz0
Message-ID: <CADaX-_ZkQv=dyiaAbGpJa5q_bt1tTRCJNqxqAyHcvPPapEz3fA@mail.gmail.com>
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms
 in pkcs7_get_digest()
To: ampr.mhd@gmail.com
Cc: dhowells@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Muhammad,

(Resending as plain text; my first copy was HTML and the lists dropped it.)

Thanks for reproducing it independently and for the detailed write-up;
your UML numbers match what I saw under KASAN.

On credit: your v2 found the wrong digest handling for data-taking
algorithms, my report covered the stack overflow it causes in
ima_eventdigest_init_common(). Reported-by for both of us on the final
fix is right, as I said on the list. The final call is David's.

Yes please on validation. Once David posts the messageDigest-based fix,
let's both run our reproducers against it and reply on the thread with
the results. If David wants your reproducer, sending it to him
privately makes sense; mine is available the same way.

Gy=C3=B6rgy
