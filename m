Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790839;
	b=wrtlmGkFJ6NJGYsaLtnVoYN5jT62ym0TjZzZG3Xo+zgpHy72qyuUQF9M7TfvtdoDzsiR
	 wqa1u4BFGK3K3/24gYQr5g3ktxR9gNPVYWO65y61CBy0poMaBdB1CCMygAjUE14toSJ+u
	 DHBKd0FOz4xfWHcGQ0CS23lVgKtpCW8i8KRlGlshR+NCrTQCEN/HFHrCj44HdFZtGa/ds
	 PW2g5VePcB2AkoJlqbdwX2wWlyTkeYQ/zTilwYUGtxAIegko2qFOhGI/JXhSmTdueruUc
	 35eeXiJM5MfH7v00VDivKS5BVSSYo9Zu9/MxWFsUXZ2QCko/16HvYMSEvZBcDMp3B7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790839;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1gwyxW6az00RC2g0l/S/Je8yeEZJIt5a0T9r3X/c6Lk=;
	b=maFxaLbiceTL9cAstYLA/2omoTHewBJ6Xz2KopBwmkD77/gs0Y+7lTj3FxiLnI3wXXsf
	 ePk9RahRF+LWrocpHYZ5i0JJYIl8X5jz07ULhR25VDns6avG+QZS1u/VXYpgTjlzNo45j
	 u0wOHZ4svdws0WIMrxahmhLF+jUwoDX0HPIJIM1MeZJJ+tUZNGImDzuTIC0owcPVfF18d
	 PB3O34JfKCTPEi3eQwUunKt2RzJw1s9SIdKWUcbsodgM+vj2cuYXTYqo1KoI6uqI3iiBP
	 wLu9MEyaKpN1LRZAaz7x9divrMCZ6ym6qWV2Ia5P2JME1zKeYDwX90wjybPRPvkmLnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxhVwFA3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 45050606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 18:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxhVwFA3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8B21A1F000DB;
	Sun, 20 Dec 2026 18:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790839;
	bh=1gwyxW6az00RC2g0l/S/Je8yeEZJIt5a0T9r3X/c6Lk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oxhVwFA3DJ1WtM/oWnJtPGLFZyo65Hpo0Oqw1GHaANOsfQ9y2kxGKFxrwHkbYJKik
	 cL8iAO4gnd4TWSsmRbh8IMqkFBpS5g0jKh9OO13DTF5YZfDRkbgjXBO2elDUfXgqti
	 mISU8tfsXVJDLPxSsmH27Lk4Q4hdRII0flk0FO4OBwvtzPbEb16CnQ0QbAAvlR3eKz
	 OBBqIlZ0J8Q4FjTewbTizh0VMwDJTVSkRgGE2utG2itri+SrRxjP+g6L3XZsIAitwa
	 GuNI8Q6Le2WyvgPfBS8uX2IHjCKu/t3jOtjBvHvfTiPulBXRenHJUx6zQShPApfOU6
	 o4QY/Ov5SJ5Sg==
Date: Sun, 20 Dec 2026 20:20:35 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>, Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
Message-ID: <aygcc17Ce1uH4E0d@kernel.org>
References: <20261220174406.2545901-1-jarkko@kernel.org>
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
In-Reply-To: <20261220174406.2545901-1-jarkko@kernel.org>

On Sun, Dec 20, 2026 at 07:43:58PM +0200, Jarkko Sakkinen wrote:
> OVERVIEW
> ========
> 
> I ran into long TPM initialization times a few years ago while working
> on a RISC-V SoC prototyped on an FPGA [1].
> 
> VTPM_PROXY_IOC_NEW_DEV on /dev/vtpmx returns a file descriptor. Userspace
> reads TPM commands from it and writes the responses back to it. For each
> command issued by tpm_chip_register(), the following can happen:
> 
> 1. tpm_try_transmit() finds no response and calls tpm_msleep().
> 2. Userspace writes the response. vtpm_proxy_fops_write() wakes up the
>    waiters on proxy_dev->wq but not the task in tpm_msleep().
> 3. The response sits in proxy_dev->buffer until the next status poll.
> 
> With TPM_CHIP_FLAG_SYNC set, vtpm_proxy_tpm_op_send() waits on
> proxy_dev->wq. A write() on the same file descriptor wakes it up.

Sorry for the noise but it is done now:

	https://sashiko.dev/#/patchset/20261220174406.2545901-1-jarkko%40kernel.org

Br, Jarkko
