Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945860;
	b=3NJ9amPOvpYTrw3Yl2+dzzA1z+oDI3JnaNvlSsMB4UrCxJd1dLiGsr6M8wZifKwMqnEQ
	 4dCchYJfxEmvK+lFQ7kWQx6QwvSKmFti4rhHY9wXglyuvDR1LmsGhIzf1j1ygVZ8dq28f
	 Sg3+lF6+tWtsWHsp5KYzmfUY0P41OeIRgrwoJUqj4wVwYR+KGyZsztGF329RGtGsPGzpO
	 DQCK9ynnb+o9tNMqLcbnkSIY+yo/k9MY3cnPRLWXnesZ/dC/HdZWhLvHRXXl+jlY5lWQz
	 k1oRb44aTCW7sIW+g+mABBAZ2OPakbJlwhllLHOb+toCTJDH05a3/opRXeQF9GLWxew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945860;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Gxpy8nDkVbEHzCDGJ7M4+abX4aQ2+7ikoZu2nKMGspQ=;
	b=B0BAAOm/7T6J0lwEXMt/nG1IWegbu5Ij05AyYgeri/dTS7fzj+uaTZPLgeaQHsvkUwz2
	 TnVv94hlyRJzSsc5sFVR7Jhqr86MXLUYNe/Lzm9aE5pZiawuXQQ5N7gd7C6X2LfmA3K9z
	 wzqhsJVnBuQLnVbzol15chxEExZwsUQhxnbC8PSKu10leQrEs4yRQ68iKajpvnZD/uiOC
	 XmL8KEtRZMvwmZLfa5HMkxQmDfOh49bGGWiiF46nhg/R71JaMfasRRcSyHdaAOK/DDokW
	 05PpMWwSyKBrigUeb+hGFg2P0NXmBQUzK0vefz+/t5fJXGRhmgJxzzzdgP2yNgHJMWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoVJPlAk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 08C2F606A31A
	for <linux-integrity@vger.kernel.org>; Tue, 22 Dec 2026 13:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoVJPlAk
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1394C1F000D9;
	Tue, 22 Dec 2026 13:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945859;
	bh=Gxpy8nDkVbEHzCDGJ7M4+abX4aQ2+7ikoZu2nKMGspQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CoVJPlAkTP3u4eFzTMfckLTxCBiGm73g0GK+2rGIDNTvZL1x5vTK7250uI2rDc1FG
	 uRrWkcrZrTv5GsCc1UPlNwXOeRkh6MiHGqfi3Uw3fqp5f5WfQ0GtZYWT/yYl4Z+tls
	 HEoKUlhqdRnjU5F3Ax0hmM36ZeKFJ9Zev2xqzu1aT+wNa0BicVLnkZpmM6La9Li3nP
	 TRV49rHSHzUgae1FAOIgzCAka+BFo3Xhs2OwvmSgcQJW/x547dOiXXgeVwgmSn7AbE
	 WDt87rb70mBl8ihsAaiOzNEgP/5T7cxzrbNhlchXSK0fiqpeAwLfyq+AAFoMkB409w
	 aXlJYoJhfsgJg==
Date: Tue, 22 Dec 2026 15:24:15 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: linux-integrity@vger.kernel.org, David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	". Stefano Garzarella" <sgarzare@redhat.com>
Subject: Re: [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
Message-ID: <ayp5_0MheTTii99a@kernel.org>
References: <20261220174406.2545901-1-jarkko@kernel.org>
 <aygcc17Ce1uH4E0d@kernel.org>
 <aygfATlo2eAFbbER@kernel.org>
 <8cfb25ff-f26b-466f-acd7-7088dcf16ecc@linux.ibm.com>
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
In-Reply-To: <8cfb25ff-f26b-466f-acd7-7088dcf16ecc@linux.ibm.com>

On Mon, Dec 21, 2026 at 05:18:52PM -0500, Stefan Berger wrote:
> 
> 
> On 12/20/26 1:31 PM, Jarkko Sakkinen wrote:
> > On Sun, Dec 20, 2026 at 08:20:39PM +0200, Jarkko Sakkinen wrote:
> > > On Sun, Dec 20, 2026 at 07:43:58PM +0200, Jarkko Sakkinen wrote:
> > > > OVERVIEW
> > > > ========
> > > > 
> > > > I ran into long TPM initialization times a few years ago while working
> > > > on a RISC-V SoC prototyped on an FPGA [1].
> > > > 
> > > > VTPM_PROXY_IOC_NEW_DEV on /dev/vtpmx returns a file descriptor. Userspace
> > > > reads TPM commands from it and writes the responses back to it. For each
> > > > command issued by tpm_chip_register(), the following can happen:
> > > > 
> > > > 1. tpm_try_transmit() finds no response and calls tpm_msleep().
> > > > 2. Userspace writes the response. vtpm_proxy_fops_write() wakes up the
> > > >     waiters on proxy_dev->wq but not the task in tpm_msleep().
> > > > 3. The response sits in proxy_dev->buffer until the next status poll.
> > > > 
> > > > With TPM_CHIP_FLAG_SYNC set, vtpm_proxy_tpm_op_send() waits on
> > > > proxy_dev->wq. A write() on the same file descriptor wakes it up.
> > > 
> > > Sorry for the noise but it is done now:
> > > 
> > > 	https://sashiko.dev/#/patchset/20261220174406.2545901-1-jarkko%40kernel.org
> > 
> > I recalled my issue with tpm_vtpm_proxy when I saw Stefano's patch
> > (2026-06-20):
> > 
> > 	$ git log --oneline -1 04fe47015d7726b42c34615c124697c7a3537bf0
> > 	04fe47015d77 tpm: support devices with synchronous send()
> > 
> > This lowered the barrier enough to finally do something.
> 
> Please also apply this patch unless you already did:
> 
> https://lore.kernel.org/linux-integrity/20261113001135.1355215-1-stefanb@linux.ibm.com/
> 
> I will have a look at this series in a few days.

I can do that thanks for the next version :-)

Take your time, and review can happen after holidays too i.e.,
absolutely no rush.

Br, Jarkko
