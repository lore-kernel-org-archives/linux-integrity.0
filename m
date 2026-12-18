Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589392;
	b=yDIF+ce0nVw3QJtXnrREVA/Cx3UmOAAJ5Cwwinj7l3WNRPZ3jhO6nI+lcPzb7eY07qqN
	 ob+fT23+s1ptn/iJ1bnJ8Z9WM0jZdg/NIh5ADz00TXPXP7U6r/TJRkntvjadYjKwxEfDS
	 J/6t9ql87RVUdbZ1rwXvb82wLU0JbQIaBjsJYIG7/pCvnhz6luNarsXBw0hAy3W22ZYu4
	 cjy1NZCa95VfjaL9xYnubGVB8UpHsZo6EDXisrJ9Ed4EVKmEJV+nVtiWVl2o2kOem6NUf
	 tWGQm0PZOVC248gN0sxBbhdZz7PIv+UCQw2pWruYULGFRdP4K8XFxT5iPp7p4nnYtvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Qodh0wOWisVxnOJAGrHMKvTidxGVZCruEa9I6iB/Jr8=;
	b=B/t26dwc0+K5drf44oX0ZqGvLQEsX0odhNpPLZw1H4kOkTHzXhxbYvZnpn6EDV02+ErV
	 7u3AhIjLWyZR5PojIV1zisjji5ZA/m4KalvFYVGs7vKu5q1EbljTi4mqfNORN1uWd9Xdc
	 rmzi+yWDYFM405bdaBkUMi3qoMrWZFueJXPDsZwWeoWoicObc2UBs1kMll6RhkCVV4lyb
	 rqZT6TLPq7LTrzX/bgRDPToTno89PdeaKyLx0z2HRJ87QpYoM2f2xXIuvmIbhV8BfqMre
	 aDuyJUFJBewSbFt0EdMi1A8mQyWVBLY2Z3UWxLFXoTt2LbwrEicEdH2U6mr/ekXIu/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W55s3zUo;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063E7606A6A7
	for <linux-integrity@vger.kernel.org>; Fri, 18 Dec 2026 10:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 063E7606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W55s3zUo
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so12948555e9.3
        for <linux-integrity@vger.kernel.org>; Fri, 18 Dec 2026 02:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797589390; x=1798194190; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Qodh0wOWisVxnOJAGrHMKvTidxGVZCruEa9I6iB/Jr8=;
        b=W55s3zUoyvqDtV/audPZeo3Qqu9vIOrdflEvx1WpxMgZP3cN3992JGGtkMw1ZcR23S
         nSNFZjU/k6Y0ktGp9u5/VqWgbs+LtbmQf1JOPIOkw44JoVR2AmV8aRHevwR5wKRsXNAK
         i+PqlsMdsA1wlqGG8QrfkrlGa3Lkr7/rCN4ViPs/01iGyLIRAbKvZ20JKqZ21/RzdyeY
         Ffu34A1CxG/AxXBm2Ec3KqVyEMGz0555MsTAkd5sGzEtdhj+dyuUntOWImNsc5CnuPau
         SS/obKkP5/OjJXFrIy6OD3gt6N3TaWZbwaRozeB3hfzdtyYuARjoLoNbfZORg6/Y/EL0
         2zmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589390; x=1798194190;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qodh0wOWisVxnOJAGrHMKvTidxGVZCruEa9I6iB/Jr8=;
        b=jysE1NfYpOAEyZaBN3ZMWrW82rHEk0IkskV1BaDqSLvouCUk2Up0uGKWF1lWAh9W22
         2jVgwtdlLzsJYQ6smjVSsApXUN06tZvPI6U3W00y8orUnUCng59lrh9KhNol5dDLOcva
         /gZhJcMpAfO4WD60PA6DYtfkSDDJeoUmKvl0/adalR8sObb0DrBY+0UTRvzJmOCxHP6f
         7TZiZPPjMqXkpdpj5RjgXSiJ43hVWF3XtsyMaVQqO5muGucdsYl+KtNK/OWDqaC66CVX
         FkP6NYSFz/igfr1jVwh+p0mg9j++XT2u5O5RFowtwuj1JBPAD+HETp2eu7+ji08PilWU
         DI7g==
X-Forwarded-Encrypted: i=1; AL+hErHpD9uLQlRBFDS4+LTGAK1zLO/MtVj6RhwZ1QPbS/EEr1GUe95Uw659Xr6rxUOIvfn3UTT9wE5aaZr+by19muI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1Af2VY7s4S2DW8uEbaZxmmq9gvlHh22h9jDeqF6FjuyZLaWau
	E5lXatu1yj6htKAKSg4m22iSX/z0Zst8HB0auDwmMq26n3nPObaAT9j0abenvw6hAUH1
X-Gm-Gg: AZFdTZcQN2r337uulZKnNLj3IZw8Fu9bDyvyUEMBXAUp64X5mTegphZXclnQOcGzx1f
	4i/eWxj+PYrFF0kEYUVfTHbbd1fRFjrSfp6WBuzuChCX1TibbuOVI4e+cV+Nqx1NwwU+TraX8id
	d6Ubupi/rcZjc0QwuIPwkDQtEVBHr2NzZxBMHOo5rx2wkO/bvYV+g5WdtloHAoaaplxNPz08bju
	vz/dnMMyXsAsX0xkjKOC7Vm1lvUil80GJYzM5++7ZKZfE3+ONEjioNCsXOy0Lch0haniANsdBkc
	w0pkHtdSsAQY7RR1GG0r7NwLG+DBME9gvIYX30rlWwJJJnRuhvZaCNcGgMzBWJzkI4NK4Jmde0I
	4syBzXWtHzbMNaVzqyAHkwvXB/Oz8exr+B++tHvGVKvNabZc9PR9mVR/L/cw8Cg2uh7ExjTR+7O
	Tu1ImY8HySz63/yrfTpzyEAMtnTXse1QTCU1Vh5ZT2VUrIYb2yRVpbcRJY1Lp+N2SQI+w6l9B5K
	F7i2XzPonO32NjSm3gjbzLF/q2IwJTbumtOwTxAeRZlc2u8YgZAB9FnVfR+Qs9XGoI77YlemdgB
	3W0h0YXkUpx+SPgBJV/7cLPFvVBzRTr6hJjjHVprOH3TBzk6gTNLi62KKq+CrboULgckggRI7iZ
	SodlqwqDX/nrpXX0MTuUYpwhLgk3ZYA==
X-Received: by 2002:a05:600c:628c:b0:4bd:9417:6a0 with SMTP id 5b1f17b1804b1-4bd9e0cb19cmr77352695e9.20.1797589390374;
        Fri, 18 Dec 2026 02:23:10 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm278940075e9.11.2026.12.18.02.23.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:23:09 -0800 (PST)
Message-ID: <cbfb4a4d1fc0a243598afb8ee6717265509ed7b5.camel@amutable.com>
Subject: Re: [PATCH] ima: don't print the raw value of a kuid_t
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Mimi Zohar <zohar@linux.ibm.com>, "Serge E. Hallyn" <serge@hallyn.com>
Cc: Josef Bacik <josef@bacik.io>, Roberto Sassu <roberto.sassu@huawei.com>, 
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, Eric Snowberg
 <eric.snowberg@oracle.com>, 	linux-integrity@vger.kernel.org,
 linux-security-module@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 11:23:08 +0100
In-Reply-To: <bee2ef91348bd2a7fa081f969b805ecf19ede760.camel@linux.ibm.com>
References: <20261215-b4-ima-show-ids-v1-1-ab25149a44c5@bacik.io>
		 <85375dc867b33a59cc40e5ea8e6b5fc74cc27b28.camel@linux.ibm.com>
		 <ayMJqQ8tNQvMmQ7x@hallyn.com>
	 <bee2ef91348bd2a7fa081f969b805ecf19ede760.camel@linux.ibm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-16 at 18:56 -0500, Mimi Zohar wrote:
> On Wed, 2026-12-16 at 15:59 -0600, Serge E. Hallyn wrote:
> > On Wed, Dec 16, 2026 at 04:49:49PM -0500, Mimi Zohar wrote:
> > > Hi Josef,
> > >=20
> > > On Wed, 2026-12-16 at 15:18 -0500, Josef Bacik wrote:
> > > > ima_policy_show() prints the raw values of kuid_t and kgid_t,
> > > > which only
> > > > happen to be the ids in the initial user namespace.
> > > >=20
> > > > Use from_kuid() and from_kgid() instead.=C2=A0 No functional change=
.
> > > >=20
> > > > Signed-off-by: Josef Bacik <josef@bacik.io>
> > >=20
> > > The patch looks fine, but what is the motivation for it? Reading
> > > the securityfs
> > > IMA policy file requires CAP_SYS_ADMIN in the initial user
> > > namespace, so the IDs
> > > displayed will be the same as before.
> > >=20
> > > Is there a cover letter, or a link to an LWN article, that
> > > explains the reason
> > > for the change?
> >=20
> > And again, as with
> > 20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io=C2=A0,
> > the from_kuid(&init_user_ns, kuid) is effectively the same as
> > __kuid_val(kuid),
> > just with a bit more work.
>=20
> Josef,
>=20
> As I said above, the patch looks fine. However, I don't understand
> why it's
> needed. Is it preparation for changes to kuid_t/kgid_t?=C2=A0 If so, the
> patch
> description should say so.

Dear friends,

these changes are a preparation for the changes we do on so-called
"isolated user namespaces". Hopefully, a good overview of this is a
talk of St=C3=A9phane Graber and myself at LPC 2024 [1]. Also, there is
an old demo for it [2].

Right now Josef, Christian, myself and a few other folks are trying
to shape it and send for a review early next year ;-)

[1] https://lpc.events/event/18/contributions/1804/
[2] https://github.com/mihalicyn/isolated-userns/tree/main

Kind regards,
Alex

>=20
> Mimi
