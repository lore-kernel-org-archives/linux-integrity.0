Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021588;
	b=gzl31GZOmM1eQ1jfmILfQK1R/G2dbPBsgaYU7oKAc/FZdPWbKY4njHleBVbvtOumn8gB
	 05iLUhsYY2qfZSw9G11Ob8MZW/jB/ovQTPn5E0k3Q0PO5NPNV3y3o89c+kPrnviKGoweM
	 hebTxBYGFzAL98aQWXkqzkCfgS7bcVBE8L010exToBBSyEEVgEvLKbD3luZmddrbBYKdu
	 e+ldmm+u+4wN1sG+GaOEUs63sBucnrv/S7cC58v6AwXOcFUsC5Ku7oIkTtMU2SblJvga2
	 loG5tHptWss2Quyyp/PR/XaAUTj+FIW7aY6btfWI7zylQPA6DT4yZVRnsNpB9xUxUdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
	b=RqmyaV+q3wMzpENac0bJuf3GF8d2csxAOKoNeqDzk/5e8P8+FalANZeykrT1Ic3+1x5B
	 NeCS39zc2x6kxgKPOJCaAO3J++Tg/3zUTV7LKySWMQ8qbN9NCkliFPETVYin/61KPU7JY
	 w3gHmixHmvOF7TSk8uYVYYNFBdhx+vgfldG9otPYu90NjOBLO8T0wdv8nMHnlVzmIG5Sj
	 AzrC3Qf8ovzqn4zmffHVMMUzKId76Aa1SS7Ml3rroiu2HRU3Qj5Df0+SLnmvhaiPwMhbR
	 8fThYVBHe0rAdOItDG4q8JocUp/IsDMC5ncahJOcwNa7nRJ9K8r6nYi55E13/lfcr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=TQT5jxgo;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF257606A32F
	for <linux-integrity@vger.kernel.org>; Fri, 11 Dec 2026 20:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF257606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=TQT5jxgo
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94961bfe1a0so89429785a.3
        for <linux-integrity@vger.kernel.org>; Fri, 11 Dec 2026 12:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797021587; x=1797626387; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
        b=TQT5jxgo1kaXOysGunUT3OWKEZZcaIKmaBjT+Y2y668Fx1sfZwkksR2cfMmx3mOeAc
         DnMFQjg1VueDO5T96fwO05hEXXPwDnHcr54q3Ov6YhMnV4UP9GDo5kmFKqqt0PvLsMgH
         52t1qPIEUKYXCkiyffa6CK6je5JeJ5isGH7tMRj7BZGsgtsxkO45yve8PWG9bQqV4jht
         iOXGQlFbVcZkBY2dWtHxu+TE8X5ouVHPE68KkQXKG8X6R1lPjBdFxryOvZJ0ILmDMkTd
         7KVKhSQ54TNQzSV7IBy6KYCfdAo7gEVkz9UA6MNbYj/E4dSh34IW6UYq2gmPPfTV/Bso
         C7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021587; x=1797626387;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
        b=PRffXjz21T44R4H9Pp6t4hdEECsg1q6FQFeN/azw2rmaZM7GTw0iUz+pXiVGeUYFJq
         Q6+fp2btvOYPgfWVDgiJ6qGGjWbMvPmWM1/OnzkxzXsaSsVlMmcqTANABkwwU8oqdcix
         GWbJpf+KwPM82l0LncuT6aG/SSBY7uxgERmaArr6b9Wtfsqa+XA6fiThuReXoIBD7711
         TFscARxtovpClSDkvIwgqhLZJ2rPHq6eQyh9bsnjJEhklZVrfl1sGS40Y8UNrkIz9C/N
         MQMeQY08VimTHM30M7EnT9liEeiTY3TlCn5RgEkIRe7uk6I2EmIbeyr/8J9cTo9euBZw
         xsRw==
X-Forwarded-Encrypted: i=1; AL+hErGuBXmA1CcIhZbx0gpNnnv+V3kP3tTj7R6OORWQ+PGVUu4/DoqJcwtt8isAOqBHOGoF01XtM8bZfVlKwm5ybFg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8BjkETtoBIbCUBdAqvheyiK2nXeYNqKN5u4+pywA5yORgic3z
	7zWmBhPnaEJyx+fF9tbZDtiParzW1/U7/2YtwzVt7sBUiJ3AsG1kCM6a9KBSulCLbz4=
X-Gm-Gg: AZFdTZcfYHbiCqgLo6q5wC0nGRtrCpwTZUQT9MKQ2KTc1XSYVjSC/2JrycKQFVIwZTX
	2/StSy8oOTpdsUtsvqR8Rgu2fzn60nOImDJFS2KV8Fh6CDfnjLaues/1+OV8XlRWhrPz+AsoKyr
	v9QsxfJcdvsJ0VR1wBNIZUOsVne1y0f0sg+1++ByFpTxTOLzAGupBUO4T2ItC1UtF/Xueph7hos
	4s96d0pMnSkXKbHph/GN7pGRp9wa0Swb4AgmjMdvJYbssrV7jbqEyKxqapzZf2m1yVm+nUVNFkz
	w8fM8l7t9lOqkTdOCNYczlGSXsK3ds8O7E2u1Ep7sL+w9QFEg3a6VBl22D0iYyoTl7JdPzLbgUC
	CSE+RkQ5XrGU/fXQprEEzr1WbC3UuXO+427lRIJ8IocIvAFdVpx1QVYcxV1n2eQrQL2Xry0bujh
	5eRssMkK94F8wUPrJr4ZKfyp4/emi5rTXIEtTNXWt09Y3rwOKSLQTqPSV9sCoqatkZZ4db+b3mU
	TcUPYwpO4ncXBotTltG8Q1K6lRUfeWzxKkgb14yncoytwla3VOeX4g/m/s2F6hegYjvjswbDa5d
	1ljw+4KvBmTrTIfECfbUAyYmjJGBiK+TJmBDzINuYzOLZGfsHHzq6RzDeml0HxrNmLzRpDb5xkx
	yzAj2d9RmRvfJRn8dcFW/64gl0k4l+CY=
X-Received: by 2002:a05:620a:3944:b0:93e:c12c:fbcd with SMTP id af79cd13be357-94ae6f6d55cmr635966685a.73.1797021586749;
        Fri, 11 Dec 2026 12:39:46 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c86sm312307185a.19.2026.12.11.12.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:39:46 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7P7-0000000DcSF-2kdA;
	Fri, 11 Dec 2026 16:39:45 -0400
Date: Fri, 11 Dec 2026 16:39:45 -0400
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
Message-ID: <20261211203945.GL2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
 <20261211192856.GG2497031@ziepe.ca>
 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
 <20261211203132.GK2497031@ziepe.ca>
 <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>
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
In-Reply-To: <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 03:37:25PM -0500, James Bottomley wrote:

> > > > There a couple places coming that need to use the TCG defined
> > > > hash numbers for hashing, it would be nice if there was some way
> > > > to not have it tied to tpm2??
> > > 
> > > Well the TCG defined hash numbers are the ones the TPM2 uses ... or
> > > did you just want a more generic function prefix?  I mean it's
> > > doable, but the algorithms all have a TPM2_ prefix as well ...
> > 
> > I'm less fussed about the name, it would be nice if it wasn't in
> > tpm.ko..
> 
> It's not, if you look.  The actual hashes are entirely static inlines
> in the header file tpm_hash.h because it's used by both the tpm code
> and the trusted keys code.

Oh, okay, that works for me. Maybe call it tcg hashes since they
define the number space this is using and we can just ignore the poor
name of the enum for now?

Jason
