Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305763;
	b=AnAORu1Odk9TULi7dyyQp0R/73nrW/2s4HBrZSGBUSh9f0qPSO/L8QiEWiXY5nAbaXNe
	 LckuuP4HD/t95Wdlmb1Xn0SAa6p6B3aQ59ymzogMcZkITgIcxBfIL6noa+dHBC81BZOe6
	 K5hWXa0SvXPZxcoNDSuUPiGCQrA9LpxV7NsrMqthH8Ptdzat2Qprgfww8jcXMsmQ+GK0+
	 z5Wg5nZIT07TmG22gLiA07cwxnRmDg7ubBGX4+yiBOjPyO4uIcELnAw0cEqShUKXVYZmi
	 iM3XEPX3h3KSRURWLlO+JrhpaP+210xVAk+8I/oCTRPyJEoUkxErxJvIZzv67tSvtHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
	b=hwCCg/joRP4z34argNtpNmjB5WUrXzX9zeyqu3a60vuYhHuKZoRLPYsyN5RZa071SyoQ
	 bWfDV6FAZ6KTIWMGDi+vqlXlNJjSB3rPAuI0VmIs8hw4/To6QzAFR3l75auE0N/17BrYX
	 ad8bOGgHeHdu4XHJI+9Dt2BMIzj4kSf5WVpIdnLZY6YczLsK9Y+pMyT27RDvyixuSmuwI
	 3GvpgUTEEMhYVzemTeoAYEATQ3byWrcU9fU9PIMo6VyS2xjUbAaAdYLUwQ883TLHDXslA
	 rHGy4QDk7x8KuvquqcLhQm36TzSm7DztS4/W0uCCcwoOnfFcpnGyzG3BCYEeMd86JiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXTUboom;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF212606A32D
	for <linux-integrity@vger.kernel.org>; Thu,  3 Dec 2026 13:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF212606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXTUboom
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386c71feeeaso12504753eec.0
        for <linux-integrity@vger.kernel.org>; Thu, 03 Dec 2026 05:49:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796305762; cv=none;
        d=google.com; s=arc-20260327;
        b=CHUGiNXbDzPby1cBs1BEuAwKYeeCxpM6glKAi59aW9g5ML4FZ1CmzhvlS+he39K7jA
         1Z7H095TH4dfSt6Sn4R3nXDjdq9O8dm6KpRnqheAYFKix6cSJ0XyeaZX+oQvXoruGBSX
         OLUmnaI322iVfAHkQDw8ANT6R9IJT0Tu645ToT+C+VZjpgfVp60ywCd61Vzg//p5XPkE
         5P0G9116LYyjByvz9oT81ucJus290ctHFuxtqAicBdola1OK53mCHt+uGUrGsLiXU5YA
         lO2m+cL5knznamP5WYM9SipC2S1rAYmnc3P1um+VdJo0k9hDr1XBqeySA/pHB7xsQByP
         NwMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
        fh=tnIh6eWKTSyNmRDSJxItSmNdlpJ3neUBuDRdkNHtJ/Y=;
        b=Oa4mCz1MsDYQd/pkeezWtIkMaXo+60uZY4VCfz7DNjLkdxOFUmsXuJLbGhHdzFJRPr
         MbHQgHgVBoCg/6Kx8tJ6uRDO9e7a3tYTwR96XiQgcesMaoBFWpdRrp86HySL9kuC/esY
         BSpmA/LOwlxraZTqwH3lKOhKT+OCTRa7QEFu1opayGHkQjYUFyghLbFfQrrPq+vpm7EO
         865QVUBOk7QuZTWDhUFBTYxNRqs/Ujjh7dDJuL+/JchB9ZaXsZ0Izm6EVdhK4246km0f
         j0sRXRTMnMPG1986VYk89310btGsNewvuDlhGL1w/9jNf89P7tKuOs8PL6hmgQ0YxTx5
         7R5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305762; x=1796910562; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
        b=EXTUboomZktu1wLefQH3ppFkQl3ePAfIPg6V4kvngqb5QMJc/KWU8vhQ2u8Cnavcaa
         OTE5ppP39sShe80GgG9BZFg4ziidLreSQuwiEliZGhY5S9wz8XIcKR/ARWN1JYvyfKNG
         1gxt627WK5pj9tK1aHCjMdzgUX8Exr5NDO1Wx1dpmDh9MxGlRZN4EUDoB001GdeQnZMY
         EVzYwUB1RTJi6pkTDdyffqG9QHFIZiqLehj3nNv3IHpiiDCJ9noZer3bDYoeQtVPwvOb
         HxbBvHqtwVraYxwMihJZiGyT7YB5nk0CU0T2uJ1We2AeGBDQqg/drGb6wXXWcRD3e1+f
         lA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305762; x=1796910562;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
        b=BSaoTntvX+rJfp4IynOMWLjeGP0Jx32Yc9a7zJNAqPmcp7C/n9LgAIqxOGEoU9JP9/
         /f6al9MFtOsWjK6w7SKxOzpTfI9w0rpMfZpdpVoF2yL/497MabfinP6NjonODWkwD1UO
         rrp8AAjlGE9f0Ftw5nFaabVl1DRSMKoEgFY7TxiIDIxQp+V4F4UPzVYSWjYJtDB/Qzu0
         hCSiudzZ3wsIbE1vrkT2z9pk7bwajZxWY15ysqndRw3ZWly1OFxiC3z7lm7MrsWuE0IC
         wvT0wk5+yQF+o2ehTTFi2ZDwed1VUkajs3Rx8cjnxIECB2KtTY+DPcqCMdeuIsobOpuH
         iyaQ==
X-Forwarded-Encrypted: i=1; AL+hErHPZzVEtGCN6HfdXPINxV0FXioWxMHJz1nEfNOH9LQQo1WWiURYkQIKfxNUzINnHnMnJu69eBbiNnigX1/BvCM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xqavrJRlmjcEM1SKroeoT11He0Wk3ptDrZprjwLNXw2nPFuRn
	XXrJ1e6pDb5zIlrvwJ9I/b0CotadOkFskCgNh3m/dl12IIiMJPcVWegTPZWwYQa202zYbJW8Z3M
	9UUQaasdVOwTZsjHL6nG47EcUDKAdxu4=
X-Gm-Gg: AZFdTZcg8Of8a3Qyr2AfsvmoQAsB/QG50b73ADPHgNifkcG4geQR2QIoZUmZunn9sSO
	NE9h8yUc4H07lkUo5xr57bUwUOs2qt2+Io18KnsRRE3zHjZnGCPgRgOqygDbyc3OWuMypcCaXyl
	EJligYP6zcDOyZ18U5Tnxl2cT8btRuEZHUl/ksywaVAY9ykwd/imU7uR3RPqg6ighr5/Rk0JsBl
	tyJtbQUXzIcaW4Glm3Zj5g8/7lH7aP80lvt2Y1DhEX1JtYruABC07XJhwG6VwKhP1qP25tFyLEG
	l5mQjAfYCNepPLStAikEbFDzVzJBrQbLj3JmWssuK2SGSb1OCdv4PQsWWEzVeV1/4ACw8+LWk1h
	bI5B5cDP1Sre64mcdtphj0Ph0Gq7gNWAa/VAHyY/RsRD2XzL7cNEU9Jr9HtCpnKRUdSfNB9VJSJ
	Eze1uzg/Ceg7RLPw==
X-Received: by 2002:a05:7301:240a:b0:386:de41:be4e with SMTP id
 5a478bee46e88-386de41bf8fmr23639305eec.27.1796305761941; Thu, 03 Dec 2026
 05:49:21 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
 <20261202125716.6d3b02ad55f627a480550617@linux-foundation.org>
 <axEJzXaPNmEYtgSG@stanley.mountain> <20261203064437.GA69004@sol> <dc14dcfbd1a0ff17aabc36593276341fe78e3cf4.camel@us.ibm.com>
In-Reply-To: <dc14dcfbd1a0ff17aabc36593276341fe78e3cf4.camel@us.ibm.com>
From: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Date: Thu, 3 Dec 2026 15:49:09 +0200
X-Gm-Features: Aa3M54o4OqgOgeukuVjKz1uw-JVxbKlloQTi1JEQdP-dxa8Ms8tAyI2i2LvbP6Y
Message-ID: <CACE9dm8jofM_ciQF7hyjkEBh_JECQCGVWMiNhWKGsUphsM73_Q@mail.gmail.com>
Subject: Re: [PATCH 0/3] lib/digsig: fix some bugs in digsig
To: Mimi Zohar <zohar@us.ibm.com>
Cc: Eric Biggers <ebiggers@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Andrew Morton <akpm@linux-foundation.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Nicolai Stange <nicstange@gmail.com>, Karthik Bhargavan <karthik@pereq.eu>, 
	=?UTF-8?Q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, 
	"linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>, 
	"linux-integrity@vger.kernel.org" <linux-integrity@vger.kernel.org>, Roberto Sassu <roberto.sassu@huawei.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 14:09, Mimi Zohar <zohar@us.ibm.com> wrote:
>
> On Wed, 2026-12-02 at 22:44 -0800, Eric Biggers wrote:
> > [ +Cc linux-crypto@vger.kernel.org and linux-integrity@vger.kernel.org ]
> >
> > On Thu, Dec 03, 2026 at 09:18:53AM +0300, Dan Carpenter wrote:
> > > On Wed, Dec 02, 2026 at 12:57:16PM -0800, Andrew Morton wrote:
> > > > On Wed, 02 Dec 2026 15:20:27 +0300 Dan Carpenter <dan@pereq.eu> wrote:
> > > >
> > > > > Pereq is doing formal verification work.  These are some bugs we found.
> > > > >
> > > > > * Dereferencing an error pointer on the error path
> > > > > * Not implementing the RFC correctly
> > > > > * Allowing garbage bytes after a signature
> > > > >
> > > > > Fixing the last two bugs is just about correctness and they don't
> > > > > actually affect real life.
> > > > >
> > > > >  lib/digsig.c | 11 +++++++++++
> > > >
> > > > Thanks.
> > > >
> > > > hp2:/usr/src/mm> scripts/get_maintainer.pl -f lib/digsig.c
> > > > Andrew Morton <akpm@linux-foundation.org> (maintainer:LIBRARY CODE)
> > > > linux-kernel@vger.kernel.org (open list:LIBRARY CODE)
> > > > LIBRARY CODE status: Supported
> > > > hp2:/usr/src/mm>
> > > >
> > > > Someone please change this!!
> > >
> > > Someone needs to summon Greg.  Say his name three times.  :P
> > >
> > > Realistically, it's probably going to fall to Mimi or maybe we could put
> > > it under crypto?
> > >
> > > regards,
> > > dan carpenter
> >
> > lib/crypto/ is for standalone cryptographic algorithm implementations.
> >
> > lib/digsig.c is a high-level keyring consumer (using the keyrings
> > subsystem, which lib/crypto/ has no dependency on) that implements
> > support for the IMA/EVM-specific obsolete v1 IMA/EVM signature format,
> > hardcodes SHA-1 hashing, and uses a bespoke implementation of RSA PKCS#1
> > v1.5 on top of the MPI library.  Only that last part is a cryptographic
> > algorithm implementation (of an obsolete algorithm, of course).
> >
> > I think it should be moved to be alongside its only caller in
> > security/integrity/ and renamed to digsig_v1.c.  That would make it be
> > owned by "INTEGRITY MEASUREMENT ARCHITECTURE" in MAINTAINERS.  Likewise,
> > include/linux/digsig.h should be a local header in security/integrity/.
> > Documentation/security/digsig.rst should just be deleted, I think.
> >
> > Mimi, Roberto, Dmitry: does that sound good to you?
> >

Hi,

Sounds like a good plan to remove it...

- Dmitry

> > Note: at some point I'd like to fix the kernel's RSA code, in which case
> > digsig_v1.c would have something better to call than the MPI library.
> > But security/integrity/ is still the right place for this file.
> >
>
> Thanks, Dan, Eric.
>
> Eric, that sounds fine. At some point, the original IMA v1 signature format
> should be deprecated and removed. It played an important role at the time, but
> was replaced relatively quickly with sigv2 to support other hash algorithms.
>
> Would you be willing to review Dan's fixes?
>
> Mimi
