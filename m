Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946855;
	b=z+09WQ13t2I++/XaHkcGseB4ywvnyrMp0/JY4AAdKe096/JXIrChdFbfaxWMCsg6LSDy
	 8fFijisLE4eUS17O7BDv7stOa89HjRgx154ZRCtRDTF4sJbSG4V+2AsZ458BFEG7ip0gA
	 +84mfedYZDVzyD2f/lg26teKzi1Yv2rFX+55fsWJPlaZc5YMAadCYxu9pv1ZwDGiuwJz+
	 CZWWdvqguDzFHvzDN5cpXiBUlWsymCgOi8g+vSzoWQxJ6rfF8i5VRmXl57tsAOnfpf5pZ
	 IZXHlrh5DniLFubrBkc+STm8JgP11NpmemJEznFV9Ugpf7+nTxJ3pLUqB1BpZoNznfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946855;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MZgGRsXmC+eme7m+4LMnVpeY0Tp8fE3V2yNsCIIHy04=;
	b=D3/+yb0OR3YqZowZ49xaWCXgfVUUoRsdb/Ts9klOuSwaZtdyA1ylSQU1EFqulZHUdcc/
	 Cb/j2v6YGEeBjWUkT/sFRVa96cB1NyDbwntva+A6H0KDe03EGhSnS3Xbw/7V3uy8ndQAe
	 oTscG8YA/aQYnCZ4QQtNvkbWlhPeSAhfXBRXkdksMnSAShRRKOmXytY5ib6iDIouhGViD
	 UDIN/UyZKhl83S0I9WJmiBw02W4vllwnc4P7cJRyFHRrDXqU2K+u9+5MF/g/6YtFfX1To
	 luYMLsGd8GQ4nyw5tBwmYZPtpaGyZPfByI1O40grF9h4blwh7Eb2jVqLWycaF8GpHmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+DyO8lL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9AE8B606A334;
	Tue, 22 Dec 2026 13:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+DyO8lL
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B26431F000D9;
	Tue, 22 Dec 2026 13:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946855;
	bh=MZgGRsXmC+eme7m+4LMnVpeY0Tp8fE3V2yNsCIIHy04=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V+DyO8lL6hOMQIN0qciISUGWPZ7T95hgBOyHHrvH+c3avZeE+WF/jv1zJ1OWgcmrG
	 Y0JKtMC6sX0jBcUUd6uvaDxTgqDd0rryyUsBOrFbErYOACFzeZUzqGbofWV0vXVpiA
	 Q0t/kkIOhoE3Q2QoRH7l5gThc0i6sU9Kyp5h9pPHbTz9y6aS5sWTvs4kvbDcK/Uo3L
	 X0bdaCziabauf7Naq+DTdxogvQTOTmvUZn/y3Io0lJ+aE7x/Rh3Jvniq3u6NFLTtai
	 9JDNs6iVi2wgxyP+Q/hc2gkBNC/glTrkjKNQQhbhgwrS1BH7Tuze3Cw86l80WR+yj+
	 CRjEF/Ec7UlJg==
Date: Tue, 22 Dec 2026 15:40:51 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Luyao Bai <bailuyao1997@gmail.com>
Cc: Peter Huewe <peterhuewe@gmx.de>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tpm: tpm_i2c_infineon: Fix locality leak on registration
 failure
Message-ID: <ayp947BTCCqDGtYQ@kernel.org>
References: <20261221235609.1020626-1-bailuyao1997@gmail.com>
 <ayp7748Hub-UlDy6@kernel.org>
 <ayp9gRjZ3pPB14Wq@kernel.org>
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
In-Reply-To: <ayp9gRjZ3pPB14Wq@kernel.org>

On Tue, Dec 22, 2026 at 03:39:18PM +0200, Jarkko Sakkinen wrote:
> On Tue, Dec 22, 2026 at 03:32:34PM +0200, Jarkko Sakkinen wrote:
> > On Mon, Dec 21, 2026 at 11:56:09PM +0000, Luyao Bai wrote:
> > > tpm_tis_i2c_init() claims locality 0 with request_locality() and gives
> > > it up again on the out_release path when a later step fails. The result
> > > of tpm_chip_register() is returned directly, though. If the
> > > registration fails, for example because the TPM does not accept the
> > > first command, the probe fails with locality 0 still active in the TPM.
> > > It stays active until some later probe of the device: the driver has
> > > no relinquish_locality callback that the TPM core could call, and
> > > remove() does not run after a failed probe.
> > > 
> > > Go to out_release when tpm_chip_register() fails.
> > > 
> > > This was found with an experimental script that looks for probe
> > > functions that return the result of their last registration call
> > > directly although an earlier failure path in the same function releases
> > > a resource. We wrote it for a research project that turns review
> > > feedback on earlier kernel patches into search rules. The hit was then
> > > checked by an AI code review agent, and I confirmed it by reading the
> > > code.
> > > 
> > > I have no Infineon I2C TPM. I tested in a QEMU guest on
> > > v7.4-rc7-58-gdb76e4b3b62c with a test module that registers an I2C
> > > adapter without hardware. The device on it answers TPM_ACCESS and
> > > TPM_DID_VID like an SLB 9645 but never reports commandReady in TPM_STS,
> > > so the unmodified driver claims the locality, recognises the chip, and
> > > tpm_chip_register() fails ("A TPM error (-62) occurred attempting to
> > > determine the timeouts"). Without this patch the driver does not write
> > > activeLocality to TPM_ACCESS, and locality 0 is still active after the
> > > failed probe. With this patch it is given up before the probe returns.
> > > Not tested on real hardware.
> > > 
> > > Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
> > > warnings.
> > > 
> > > Fixes: afb5abc262e9 ("tpm: two-phase chip management functions")
> > > Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
> > > ---
> > 
> > I think the change is right but please try to understand it yourself
> > and write a more brief and understandable description.
> 
> I wrote a reproducer means:
> 
> 1. I did not write the code.
> 1. I did not read the code.
> 1. I did not test the code (because LLM wrote the reproducer).
> 
> That makes you an untrusworhy source for patches.
> 
> That is why it is important that you explain how you got it.

Alternative option:

1. I create the same change.
2. Write why it works to commit message.
3. Put reported-by from your.

Either works but I'm fed up dealing with the garbage.

Br, Jarkko
