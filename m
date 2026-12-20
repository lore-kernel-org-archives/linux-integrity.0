Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791493;
	b=QEv1EsgMlOBYGeJzQqy+4weExwByYbXvnaiJnKxE/OwjAJ5B9Gm4FlEsEOLiyUfgCoJN
	 qMTqaAP3wjUexBBo2CrOs1zQR2OtA22l7TwmZQFrQ10KD/GhWbfUo5j3f6id5Fn2SVqNT
	 rRZEszJW2InQcXuO8gdmmuoeAmoUjFhJkeSB7TJOUGKNAB9P5G8hDPYhZi+zGD7gnf6rw
	 8wXOqdh6dK+GLk26BZVriz+aeO6hEzmZ9UVlAeT6ebOvq1pTbZK4BAz+m6uaBmClIeQpq
	 XteVcIyCbGsmr/6bBb7hyGEpLni9VYpEtFnVxw6DxsdtDSj+hv7mMfY+gt6WYoTRetA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791493;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zIt4/ppFpoBCUvmOXGrVqxvpdUpb//oVUjxmQpm+zmw=;
	b=DBDnVJ5yhBtm7kXQB9VHsTbWY1aYYsGQSQA8Bt9J9tIKMkbS402LPHjfATBkpEJz23Ds
	 ipLzMzva3xHFSsvDrG4JU9pYiE9Ev7R6Mjt3Le9hm0AJGyQjlQ6QSuISrJZkAl65XoPlw
	 hBwZwJVi/rfn0zyI/pUUenv5+/yWx+EfH0dWUwNK9DgCaMKsLMiKYZz17zb2QLU+WE8gC
	 S6h1kiVy4ycTv4rP97WNSBjwt5XFcYTEd+m+Z2Tkpjb4GnLqb4Kf4AQyu69TTlw8CZr/E
	 idS7DxcF+P3xX0gSjkvsAsTwLcPj9TOWmKcu0IdMKZlpXqKd2/xZ/UQoFahPDmANdWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghWyuIcs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 33BEF606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 18:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghWyuIcs
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7933C1F000D9;
	Sun, 20 Dec 2026 18:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797791493;
	bh=zIt4/ppFpoBCUvmOXGrVqxvpdUpb//oVUjxmQpm+zmw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ghWyuIcs9lCIVca8S8QDL0RfidQ+XiMckKJsUo8RMtqp+Auv6DRj4p6qHXO2+uSIO
	 9SEgdKYMMxpbNdxR+sN0P0OrYzsX147FAOFRvAXVbeZA50zqb+4xwAOhQd6xypihcb
	 /m0p3Uo8mThv897eFcQiRbjg2rubgd5QI16M/h79k/RjcZ+peOE6QBkTrK3SqG3WIM
	 I0n7PDH2U9UpgZNF79+zXc22gzDR7vDthSO7ZoFHjY8GjbYw7rL2pxpX77XpU43kj9
	 qJ6/d/B5D2fddUsWiOa3qvEd4Lqm8UDVuMOakQa2diRI1aAXB4cxf60FOgSGzyB1U+
	 3fyPEQC7B69Xw==
Date: Sun, 20 Dec 2026 20:31:29 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>, Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>,
	". Stefano Garzarella" <sgarzare@redhat.com>
Subject: Re: [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
Message-ID: <aygfATlo2eAFbbER@kernel.org>
References: <20261220174406.2545901-1-jarkko@kernel.org>
 <aygcc17Ce1uH4E0d@kernel.org>
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aygcc17Ce1uH4E0d@kernel.org>

On Sun, Dec 20, 2026 at 08:20:39PM +0200, Jarkko Sakkinen wrote:
> On Sun, Dec 20, 2026 at 07:43:58PM +0200, Jarkko Sakkinen wrote:
> > OVERVIEW
> > ========
> > 
> > I ran into long TPM initialization times a few years ago while working
> > on a RISC-V SoC prototyped on an FPGA [1].
> > 
> > VTPM_PROXY_IOC_NEW_DEV on /dev/vtpmx returns a file descriptor. Userspace
> > reads TPM commands from it and writes the responses back to it. For each
> > command issued by tpm_chip_register(), the following can happen:
> > 
> > 1. tpm_try_transmit() finds no response and calls tpm_msleep().
> > 2. Userspace writes the response. vtpm_proxy_fops_write() wakes up the
> >    waiters on proxy_dev->wq but not the task in tpm_msleep().
> > 3. The response sits in proxy_dev->buffer until the next status poll.
> > 
> > With TPM_CHIP_FLAG_SYNC set, vtpm_proxy_tpm_op_send() waits on
> > proxy_dev->wq. A write() on the same file descriptor wakes it up.
> 
> Sorry for the noise but it is done now:
> 
> 	https://sashiko.dev/#/patchset/20261220174406.2545901-1-jarkko%40kernel.org

I recalled my issue with tpm_vtpm_proxy when I saw Stefano's patch
(2026-06-20):

	$ git log --oneline -1 04fe47015d7726b42c34615c124697c7a3537bf0
	04fe47015d77 tpm: support devices with synchronous send()

This lowered the barrier enough to finally do something.

Br, Jarkko
