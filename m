Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017340;
	b=xaEULL1PZEFTjfsHedACV6knGWD2ygOrG+pHCJSdQ4QMM76SafgRi9QKv6FGv18hRoJ2
	 c7qnWQYJIxSKrJgKgIxbrKB58rO8MGNLBzZGQcLPcW86i60Ui7VczAfmgSO0NUe+eRITH
	 nca2BS2XJoawdDj9YxnHyF6N+mA0QTxl45GZDxO2taIT/IH22apgXDIPj0nqe8CW/7/5q
	 +ztNKCpcWeQ/2QgBMnUAZoI+1qRxU+Kg/iSA+W2j6f5JBQH89CbVTcxVqYFFRCBa5d9cZ
	 +J/c4tDjg7R/ZXWl6JT49voc2GkbGuy5ar18IBv4uZxqDZKIlfaxaFqFbdIfWTQnCgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
	b=izYzbztc7bYmWfOf5hF0ZrCIBrC3MY9wpuU188uoghzU40H4KMC0QGNgx/Db/RFrjsHQ
	 ouOGUAgNGW1jCnLirZvw031rGYkQfbicMfXgIQe9v2XL0TwkI13LwbclS4AkmjW9XYgp3
	 w/vMu4oO2FEfCUIEUpwyhQCLPCfH7Mf0pe+j3vDicwV7AdWUrU8xxE4wEwd1Ehvt3RT+y
	 UftuSaf8XFjeq081Pmb0qkVeCMODNfHTbZ1rz07uNTkCySM8TsmFFvqLMxpcCCmDmdxXO
	 do03brULDZiimXzq8Q8CdZbkyMx4WcBD5jQhV2C7Afi3opLCmlNcSAtHcmyGWpgH3yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="V/vjHb8M";
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF94C606A336
	for <linux-integrity@vger.kernel.org>; Fri, 11 Dec 2026 19:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF94C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=V/vjHb8M
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9495d543c42so114788085a.3
        for <linux-integrity@vger.kernel.org>; Fri, 11 Dec 2026 11:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797017338; x=1797622138; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
        b=V/vjHb8Mfj8klL5xJ09R8ACbkC2VieqgQWqUMzQuGqyjknJgTnnTyiPjBVm/U7OU90
         GeU7m3VPd7SBUiWVGv5bn5lLXCvJqweHkOVK+hMdfwoV3FiZT3fCzyrXPu6pnByUfbbm
         RdGMv2tD5NElPf5qOycP8FhEAKfGRDC+WOopo62oR65fFOG2hib6BJ6cFILytvrWHJGh
         ZO4ojRb2A18Y2T0yMBBKS4vNezc2Cu0ELoWoNZXWtl3GGFOyVRvMT+DZzsz0szHOSwDX
         VKo48hr0pVd7+Rr8OC1Cwn1boHJmlfoPTP5dn+2rXPq/HOEQgkkSQhng/kTVr/7TH3EV
         omwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017338; x=1797622138;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
        b=lscvpLUFUjmrQ5iJqn0YucsSJGkJvXUBx7G3Pn9IkM6ZtWTYT2XVGFB3TuaLWEXoFT
         L7gW1+1pHiu+ESfb4siNDaRsxmE/dwRyyehrFNBNYw75xh5XdZ3evL14q4sxXdf4h+NL
         Rf0OpNqAq4aphILuAJ/y4gKhQjDizJjrFTOUWavk8snGo0Kv4j7Qg0VMHTypkasOICda
         3zD9JP3iuiz7vzD62XrihAVa/T8oaGcJyeBS/5fiLIDjPDze3hKan8vIc0Hl5h+4Y0OH
         lHUoNr/mk9pYCmk0GdEl5oo/ZrQMeWBpm/Mg3/0uZm3Ojf5ujlDJdllgB8Qla5JZRcU/
         e4sg==
X-Forwarded-Encrypted: i=1; AL+hErEU/g6fh8dUaOq0T7LpywmkhdVh56U4P7HOdUOP/W7hWP7ZabObwXj0yn5n5XWwx5x8wYSFFG+EDqezw6+pXxw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hitzXCo5VoDaibebVXAdOEqDL4Yrl7b6hI2kQhyJE6RYr9g2F
	vjaQ/6KVDXOP/dBLz1+4bl/BiUnsTUHWLhiXT6jrpA890Gma2HEr485zr2a4jgUU1jU=
X-Gm-Gg: AZFdTZfQZEl3qVxcUCsKqOWXVn1vVuorc0uf7ZUAPp7LOuS3x1pnHN/wdmj/3WDkIII
	Rk2PMYT3rMCVKjswMCIzBWQvPMEFLih3yw5r6hMig8O24Z3qHtRxETMvby3RgG8Z9iJ+MAw0J3/
	7XKasg7qU55QjMaTKSrXgWGLVu4QWo7gWjNPfX+tcZwxotszytm2LUQJN/coxKd0nisq0ZBXseV
	avd4qsp7LYLUOlY+PpFpLzPhSGYlwKA4zYB3w52QlpTG4mXBa8G60gEyffUm1ZjHLYDtOdfh84E
	EvvBZEJFlm/5lN3IkzBmPO6IgRgTk3xyypTfRTYbJ5WIXF6+HOQZHvrJS/j1wHgOthfW2Bh0bjI
	8IsTbT++moTWVfM1n6CRDIMZiQX1Jt1sCqOHHuT68ioQf524TkYuUfTI39uQTNX6iiJvVuFq4kv
	WmXHZRtEF4d3d2z+tOAqgd2U9xUqcyfeI9nIq/zgdgpS/YYFnuicw2P7Qsad/lEHPKqLRw0eQib
	5s3i8f/n9RawGZ5Ox+BtqNwTJiAptsKWz+2Px47GV2EFBtn3j9byZaC9SEiHSuhgVOpbu50SwQn
	fIt04pzoQzQVtDgQLj9AKWYcQF1cQAd0auHtsW3fJIDNyAaP2Q20ykM0kIa4lsAF8uuEIHBpjaf
	oHC9/QXm4HwI79laP0UikCT4HL4nksbY=
X-Received: by 2002:a05:620a:462c:b0:949:70ec:7e8e with SMTP id af79cd13be357-94ae6db32camr577894285a.54.1797017338533;
        Fri, 11 Dec 2026 11:28:58 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae48bdafcsm309587885a.0.2026.12.11.11.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:28:57 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc6Ia-0000000DT5S-3kcI;
	Fri, 11 Dec 2026 15:28:56 -0400
Date: Fri, 11 Dec 2026 15:28:56 -0400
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
Message-ID: <20261211192856.GG2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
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
In-Reply-To: <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 02:17:37PM -0500, James Bottomley wrote:
> On Wed, 2026-12-09 at 10:55 -0500, James Bottomley wrote:
> > On Tue, 2026-12-08 at 21:57 -0800, Eric Biggers wrote:
> [...]
> > > Note also that all the HMAC values are computed over short
> > > messages. Re-expressing those as one-shot operations rather than
> > > incremental ones would make that a bit easier and slightly more
> > > efficient as well.
> > 
> > So basically allocate a fixed message buffer of max size and copy
> > into it before doing a one shot HMAC over it and freeing?  Yes, we
> > can do that because our longest HMAC sequence is roughly 4x the hash
> > size (so a 256 byte buffer for sha512).
> 
> There turned out to be no efficiency gain with this, and we compute
> hashes over the entire command body anyway, so it's easier to verify as
> a drop in replacement if the current form is kept without allocating
> and cleaning up a consolidated buffer.  The way it works is that a new
> tpm_hash.h is doing the switches and with a constant hash and code unit
> proximity, the compiler seems to do a good optimization job at reducing
> unnecessary conditional branching.  This could all be moved into lib,
> but keeping it in tpm allows us to use the TPM algorithm number as the
> switch rather than having to flip back and forward between crypto and
> TPM algorithm numbers.

There a couple places coming that need to use the TCG defined hash
numbers for hashing, it would be nice if there was some way to not
have it tied to tpm2??

Jason
