Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992039;
	b=wHsLyQPxwzMug+5RX2XgZzD4SmhIb+OcZv/VqMzXT6e404n7xLsfnrO7sRTKGNQNEryz
	 fXEHkhNteVtkuSC0IXBdKP5WgTAypSazJDhGLTyK8tbq0f6VJmpM8V/C6QRdoErM19iOT
	 B6MDcng0FhQkSB0uywa27wwuTgpl6i8snu5SIUU4fpdm43p/QrUnbii/tcq/a50zSmYBU
	 h5sf1KHIKCbDe1A7oBq6FqBXI0lQdPwQds7Tlacg4ZsZ58dPCrGZXtCkKtGpEGCJsZT99
	 ibQabdm3yZ5PscJSLVv/cGgTjbk9rRNCUc+VzStd/D6FSZwaf4vbg259iNnCM9DHgoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992039;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zUmk3jeIzpu8VpOpK+P2nBFzdo9KjwKE6A2D4ULwf3Y=;
	b=bnDHr2vGbrZ67EwvfLDVTG4oFKwesPDHR9/uscpcT3phRBj6xyJc1yDuiVYvo2X3cvO3
	 2H+X4wHBonYVfL73jUEisSBbRhPfNhbzLOK73JaKUas8XvXbg4ga2COMjwpY9ZfxAJmRA
	 EOCcXIJMrz3cuFYiz1JKUsfk4k9MphYbyNa7N/4Q3BCtZ/ZkP3pm8RHzfaNvWalgGZQMs
	 ThnADEEVyW7sBOaLuHyATiEzX/PKeRgPpm+dMmTnJutZq4sYcJKwa0k0o0G/djAfKVQIp
	 OQ2IjyMFncPplu37ci6ImTCI+o5PleeKNxSVgK4TUAsqs8MG/E1gGaEG4GK7dpVeULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbeAvMKp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3F90E606A336;
	Wed, 23 Dec 2026 02:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbeAvMKp
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 816A61F000D9;
	Wed, 23 Dec 2026 02:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797992039;
	bh=zUmk3jeIzpu8VpOpK+P2nBFzdo9KjwKE6A2D4ULwf3Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dbeAvMKpPCl5BUnTLgjTZmJMUFBmqaFVeS2JK3f3a/+MTXv9I/FtP5ntfHT3ZoVbE
	 /OF/gVIbMlkqi7Z28OD9lFbRSrd+lkj5iN0bfqmqOZfnXVZRuZB8ntXSfHR/WMEp8i
	 ss7nQWv1YIG9y8zksq2inTxw1rU2byavJmZtwZwyMuh7OIxQ3VZP+bR8g7mUvTNOUl
	 Akij0/DL3KyNgVV0ZikAC/fwY9HjZ2zfEpYJjca6pkmZtVnOegURREfTRmUkkBk4o/
	 FVz70W03lSONloFPVZdBYYpKMbH+EjpIkzsOo2SEZ/L/hI4VlVeGt65Q3+tBn6zNkT
	 OpMakzqtbRPyw==
Date: Wed, 23 Dec 2026 04:13:55 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Brian Cardozo Unrein <cardozounreinbrian@gmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Peter Huewe <peterhuewe@gmx.de>, linux-acpi@vger.kernel.org,
	linux-integrity@vger.kernel.org, regressions@lists.linux.dev,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Subject: Re: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID
 PNP0C31 after platform_driver conversion
Message-ID: <aysuYwNC4RNZ8VVR@kernel.org>
References: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>
 <ayr0ZezQFInyqjLb@kernel.org>
 <CA+WDs22wgKgT3D2XN6JF54RY43R_qKh0WAQThGrddjAA-LPDgQ@mail.gmail.com>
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
In-Reply-To: <CA+WDs22wgKgT3D2XN6JF54RY43R_qKh0WAQThGrddjAA-LPDgQ@mail.gmail.com>

On Tue, Dec 22, 2026 at 09:49:36PM -0300, Brian Cardozo Unrein wrote:
> Sorry about the previous email, English is not my first language so I
> used an LLM to write it. Here is a short summary translated from
> Spanish:
> 
> On 6.18.66-2-cachyos-lts my TPM 2.0 (Intel PTT) works and creates
> /dev/tpm0. On 7.3.x (and Arch 7.3.6-arch1-2) /dev/tpm0 is missing and
> there is nothing from tpm_crb in dmesg, so I can't use the
> linux-cachyos-eac kernel (eac-setup fails with no TPM 2.0 found).
> 
> My hardware is a Gigabyte H110M-H (BIOS F28a, i5-7600) with Intel PTT
> enabled. In sysfs, MSFT0101:00 has hid MSFT0101 and cid PNP0C31, and
> points to pnp0/00:00 with no driver. Booting with pnpacpi=off still
> doesn't create /dev/tpm0.
> 
> Other users on Intel 100-series boards (H110/Z170) reported the same
> thing in my CachyOS issue:
> https://github.com/CachyOS/linux-cachyos/issues/1200
> 
> Thanks,
> Brian

Thank you.

This clarifies a lot. I'll look at this after the holidays and put it
to my TODO-folder.

Br, Jarkko
