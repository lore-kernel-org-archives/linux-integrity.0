Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495720;
	b=5SRGqoEVnI3nbAzYduczevswlN/zOvVYomgs6yVWSymDPx8aywVpsQTjKsWIuOAaLQ5k
	 cm0zfoT+Z4vzEBmaqPxhcs92yRERRkcPdT5KWJntedUp2o9euytSqx5f5+IFwJmF8DgAG
	 MZu/vbqKBfwnZ8kG/VSRuJxix74aFv4a0y69MV9dMad8KOzVqwchNOOpy6lo5wQIJoUG6
	 9Bb5Y3FsiVTy/jiq0lroJl3l6RSsQbudoFtqbRBWycwZxk1NpnW9nny5SiTLuBa8d0hc5
	 kuelknVWStvraopEnNH7Zec5+vVBi3Ba4/uWzJ68BvyK6OyLpjQmse45Hgv6wxP5/lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495720;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Yb3oaE2FNWk7h0c4ssfzjyVi58wyWy6kLySQjxFwmSE=;
	b=gmZCtGUdLWTg5/58WnqgF0JwgyGUiwdRbBGAezOI1TMfAfJxX2Mm8oNUbgc3Nv6nLC+n
	 /e2dyPT2q5M/2vYp9OIA4JkQ+xwMEnVa3GVruLGAPZbTyJ1a83PndfMFpLPQwOdsMXwfw
	 Eg5KaNsNGkDUFzO0UQI1L5L73U9c9rB+pifjgjjkwnkDkvmYSSrOF6nQRxYG7Wv5KdgFA
	 CpMoklM77jJPXnm7xcozQ1v3zib13PXFRTgwCs/XTd4Jc+m7ZdtqgTZ9sMzvyeqjfBsb5
	 rJ1tB8WcAxksKxJRQJPLK+gNIqR1dpEx0BGrLcJUUANbuQFms0a6fU7NYqTNzzFmScw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIGPeVz5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 6254F606A31F;
	Mon, 28 Dec 2026 22:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIGPeVz5
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6684F1F000DA;
	Mon, 28 Dec 2026 22:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798495720;
	bh=Yb3oaE2FNWk7h0c4ssfzjyVi58wyWy6kLySQjxFwmSE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fIGPeVz5ifcpYSSzQvXS0FYCgjzeAbDsrvZKT6LVOh740SchS5PxEhHmWtLvSNwnx
	 UKjzjH7zkHEKeWC1UexV+nhDh+JbdUEeFECknoh2WY3Twt3qHcA7LoDGgMTHBGI+K0
	 HvMUJpiAc1VMvVwRnI5MIzBOa7WzuD25Bnml1LeGIsITCoQfG7Ugm3TsW/eqqfI0AD
	 tvAm+AZ4nNiinJ98Fse67QFujNZTYfPnffKs1gZUu2MxvUAqKCkr6vi3hVgZK4rXO7
	 W1f8Vm+89aF/2aaQHO3oW+LBze+VFwBRKU1kOB/tH6nEze7pvAIddj3Cww2qOW7ai9
	 gD8G/4t/i8+DA==
Date: Tue, 29 Dec 2026 00:08:36 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Cc: Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	linux-integrity@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org
Subject: Re: [RFC] Pathwork guidelines for linux-integrity
Message-ID: <azLd5NlJptOTpM_W@kernel.org>
References: <aygAotEWWHdMcfcn@kernel.org>
 <ay0_rvZ3hNkL61NU@kernel.org>
 <20261224-festive-chimera-of-peace-ed6fbc@toolbx>
 <ay2hBXHlSQ8Vdfx1@kernel.org>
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
In-Reply-To: <ay2hBXHlSQ8Vdfx1@kernel.org>

On Fri, Dec 25, 2026 at 12:47:44AM +0200, Jarkko Sakkinen wrote:
> On Thu, Dec 24, 2026 at 11:31:15AM -0500, Konstantin Ryabitsev wrote:
> > On Thu, Dec 24, 2026 at 05:52:14PM +0200, Jarkko Sakkinen wrote:
> > > I wrote some tools with a compact Rust-idiom free codebase using libcurl
> > > and libcrypto (no unit tests, no async, or any other crazy stuff):
> > > 
> > > 	https://gitlab.com/jarkkojs/kernel-mcp
> > 
> > Would you be interested in making this work part of the existing
> > maintainer-container project?
> > 
> > https://llore.docs.kernel.org/en/latest/
> 
> For sure. I'll study this properly. Does it have ML?

I'll use these tools for a while, perhaps write my guidelines
to linux-integrity wiki, and also trial myself tpm2cd, which
is TPM2 based Yubikey alternative.

Especially patchwork-mcp needs a bit of "getting the feel"
in order to get the cli ergonomics exactly right :-)

As per tpm2cd, I think I'll write RFC patch for docs, which
I don't expect to be picked up by defacto.

BTW,I just got also early FIDO2 support working in tpm2cd.


Br, Jarkko
