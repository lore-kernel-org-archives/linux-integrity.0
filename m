Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021095;
	b=4eRMHkKg9SA9SuBTUhRDG4cLFi56NqwBfTaq8Ggyg4+N/lDSlv2fjMaSfnwOYZMrf1ce
	 piEtDgzOjZqlfnZJbxvfGzashANEi8tLCj09qzoiVzb+XC5CONN8qnTiIG0lj8Sj+qH2A
	 IWqN+sOm9eTt47nUg3dByQiwzesw7+KrY04RIG7Itb4BvlNbfypvQwcUK7XC2eN9DNl/X
	 390O1WjmWPNAa4MQqByHliXVKOLCXsLl5LJrK5qLvzWwoGvorBRZRmqOLVEeN/i6v1btk
	 BoOORCJ2GVoy+1fEda21Iw7PZmjkJebLQEfQ6NevM2dA9s9zN8bXJERDcutFQ+0waOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=GTeKghQYcYhITCj+QF5fS/kEl3r39Ox6cRSPyICzOZ8=;
	b=I5zEIxbGT7mPq5wJpBsWnrrju8fEJRxLtLMtzl/iLMryJRxmIbDAPf19JlMcJU9K9jlf
	 nDTOjbRXa/tj0hOmLLWN9UGg21mO0x6/GhP17UYrFqQvu/Xy6jVCuecgN41DPycA6LMuW
	 gEyptfYkJJVLhiWHtuYFAMoHOlI0xef3P/7FZJ2vuBHv2ZL8HMR7sMoZ411ulbT1CZInE
	 ubXMBO8NPhMOcRZFCO87T4E8ohZdglyoajurMdAb9eprqx+pfMoHlYoUjLmNIjELGhlXa
	 X4F/U+99arbvTSVWF7Z3bzgamem8YtzeUJDYHOVLIJmkzvQ75XKgfuPdJTnxr5/lpkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=kClYP18U;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5FE606A687
	for <linux-integrity@vger.kernel.org>; Fri, 11 Dec 2026 20:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E5FE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=kClYP18U
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-949dcf80821so135315185a.0
        for <linux-integrity@vger.kernel.org>; Fri, 11 Dec 2026 12:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797021094; x=1797625894; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GTeKghQYcYhITCj+QF5fS/kEl3r39Ox6cRSPyICzOZ8=;
        b=kClYP18Ug2GY437Aqdior7AhxlWV8qtr22fVGc+3gWBQVjFmKa1aW/O4VZL3w8bMrK
         9J5/pZ6zUzqa8oz6Sdvq1q8H+Wf460uWaMnHt/geD2+uXulnHAA+wTcxjFKJ+xtzAl58
         3Zx+rFofbuizp0wEZahOO0UNpaOxNvVQl1rF5dX5EcSxEyU65L2Se8xU0k84L9ATaD+O
         QEph1YFm6kBYe4xwW1tpOJW1PGOxd+IkHzVlIcmEPqo71WP9jDTELTDBBOAGzSsh2qjf
         0FrWBX5Tzy/U4PSKtuNi0hnPfv+ERx41Mep3Oz5ER7Q7Bx7DhxphaH6R3Dc1xunFu5iS
         LG+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021094; x=1797625894;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GTeKghQYcYhITCj+QF5fS/kEl3r39Ox6cRSPyICzOZ8=;
        b=wMvuHU3TVu9+XF2LAlbhgnkEW4pq6MWLeW/8zRZos/uo8XiYVUrton3rKOeTTUR5F9
         99VV/MUB0LFjCXUTTb5UfyPLDkgiznMSnnZ3Z4Ck4pfXDK50rnHSwSM8OJZKcVwYXzES
         TVVv94zhZxwyj3OKdRFELQSQWBr6yxwKU3CUunOXM0qlamUOV4MmL6uw39shYOAqj3Z2
         Kh13b33XAKTaoQU+3gMI6NPq1igwXOJvZCa8SrNLLg75Z0n5rJwlMZaNf+N2yaIfkD5J
         UDPiV9Ic7MRoj2U5/dt0n+6ZEUE+LdjA7Sr1GaSIS8x2ARIMr9HPFCmhkbSlHra4S6T2
         ix6w==
X-Forwarded-Encrypted: i=1; AL+hErHb6mzfE3/3Lphjxl48phU5j5R9gVq4dxGckGO3EIXFWr3udbL4Ex3pI8xvPk3Y+7AxWg04t9+tdZAlVIUfQGQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8WXAemV3pHkzGIvpHa4TRj9rE9dnRIg61TfOnDPKpEtHxh8BK
	mDRZFL3U5Zhg1BXdfto6EXitQOby9/CoBjL3cqaDpvAiebk3nmyIGmgChlzX6Yf92wk=
X-Gm-Gg: AZFdTZc06rKXFEZmfSzi+tAc3uMvEoD/iy7inf4g5R23SkVB2Eg6VytQDOFXzyhW7mr
	y5CSJkEQPe0uWj0fDIGHRRG4AFeeIrh038/OjNeDL51Cw1xjGHvTLI+Ue5t7jVOAf09lD2EhNhp
	aDtjxK0bmn7RDPwIc43OJcKPZfM8P5epNVoKejzZSfPRSV/TuLWUnU21vzUABt/EYx/KDjfRSWR
	v9/qZyotDsnzr9jbveL2TU+ADFZWQc2KGaKlYF3SwCNgECMomJ8lovgQBYGUA96YcOAgCOfEizI
	KcM/Ci8BjS5GG6XmzSazf4zMV1sS/43o2/QOfAKMcEKmDmGkflXz4YT7+8pH2eOSphnl4v/y8uJ
	8+E8GuNDyZwJegc6ml/ZuBajlo4GiU+ApsoMKi8ocIo3EhGJDB9nl5xcmgzRQW7K2j5y1Ke358n
	zAJYZmHgylpigYYUmmr64p/HDMzsRbV7wCHj864SWGZgkk4InFz5gyNKyOUCjsIUVcGPgpdYcxl
	+A10c9GoeLKfLvdZJJtXvmVkKE4JBVK/XVAXigO3OXBKjPQFhFkSsfv8P8BROmXzgJAQIEbQgox
	xv47tyamg6YjHBnhDI4UFXL4OG1au2hD5LFEEvKM8Z9wtOHNuF3xkWz4hsNG3kcUzudTecZfokv
	hPRqEHT37sKu7JdcV8499Pjy04LTmMiY=
X-Received: by 2002:a05:620a:28d3:b0:946:f22d:1efc with SMTP id af79cd13be357-94ae6e3d083mr615022085a.67.1797021094069;
        Fri, 11 Dec 2026 12:31:34 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm316156085a.24.2026.12.11.12.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:31:33 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7HA-0000000DbOh-1nG0;
	Fri, 11 Dec 2026 16:31:32 -0400
Date: Fri, 11 Dec 2026 16:31:32 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Eric Biggers <ebiggers@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	Danilo Krummrich <dakr@kernel.org>,
	David Howells <dhowells@redhat.com>, Gary Guo <gary@garyguo.net>,
	James Morris <jmorris@namei.org>, Jonathan Corbet <corbet@lwn.net>,
	Miguel Ojeda <ojeda@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
Message-ID: <20261211203132.GK2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
 <20261211192856.GG2497031@ziepe.ca>
 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 02:32:39PM -0500, James Bottomley wrote:
> On Fri, 2026-12-11 at 15:28 -0400, Jason Gunthorpe wrote:
> > On Fri, Dec 11, 2026 at 02:17:37PM -0500, James Bottomley wrote:
> > > On Wed, 2026-12-09 at 10:55 -0500, James Bottomley wrote:
> > > > On Tue, 2026-12-08 at 21:57 -0800, Eric Biggers wrote:
> > > [...]
> > > > > Note also that all the HMAC values are computed over short
> > > > > messages. Re-expressing those as one-shot operations rather
> > > > > than incremental ones would make that a bit easier and slightly
> > > > > more efficient as well.
> > > > 
> > > > So basically allocate a fixed message buffer of max size and copy
> > > > into it before doing a one shot HMAC over it and freeing?  Yes,
> > > > we can do that because our longest HMAC sequence is roughly 4x
> > > > the hash size (so a 256 byte buffer for sha512).
> > > 
> > > There turned out to be no efficiency gain with this, and we compute
> > > hashes over the entire command body anyway, so it's easier to
> > > verify as a drop in replacement if the current form is kept without
> > > allocating and cleaning up a consolidated buffer.  The way it works
> > > is that a new tpm_hash.h is doing the switches and with a constant
> > > hash and code unit proximity, the compiler seems to do a good
> > > optimization job at reducing unnecessary conditional branching. 
> > > This could all be moved into lib, but keeping it in tpm allows us
> > > to use the TPM algorithm number as the switch rather than having to
> > > flip back and forward between crypto and TPM algorithm numbers.
> > 
> > There a couple places coming that need to use the TCG defined hash
> > numbers for hashing, it would be nice if there was some way to not
> > have it tied to tpm2??
> 
> Well the TCG defined hash numbers are the ones the TPM2 uses ... or did
> you just want a more generic function prefix?  I mean it's doable, but
> the algorithms all have a TPM2_ prefix as well ...

I'm less fussed about the name, it would be nice if it wasn't in
tpm.ko..

Jason
