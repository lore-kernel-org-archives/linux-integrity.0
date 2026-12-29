Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555150;
	b=y1i/Z09cLEcwaSv8zBCwlBOm7c4FGqMUkY9flFaA2Jfo/7MGElkm6unuJWiHMM+Bnboh
	 szQqnYjhEXuP6KzjOJAoIvYdwLBsV8yfLZHpsP/wUHg2OLwoGlc1ZF4P8FTY1TpOL3IHc
	 GOl34Gc+ImaHvlW75Qwjgz4t5UxabjKff8iq2fDYjlE97bJoaYrE3jZ+3lKlqX1XpPMIs
	 ozV3wK0vle0ojsN+aHwINsGdm7SaFWKYYNYvgweHBFhhL2gRpiiFndSyznhJitmPxsaRD
	 PLWoLNw3T25SgrulRCzSduWYo4108/vDBilmeMW2NOE1lawtHL1brj9LsE7wcCD0FyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555150;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=alGJ2+V71VPVDLH8r5h/pDvIQDQG8Gpo5UjcnfLnVt4=;
	b=j/Ni/U09ohp33itBQdHZu6fvZgpdC1pGnh8MKPH/Co7XnZxazg8Wx12FdQwADxM+vmuV
	 V3OAFCIUZ6IKoN/vprF8AXJO4EgvafwvUqrbyN38IKvjxrPze420zuge+WMbH+P9XiQK8
	 QTAKf7IgJT6Jz58DdTsYEHEaQ4X52bQIOrtoE+/K/VvKHnrdJ63+5tu/1yCDA9CPK9N6d
	 HwxfrCyIbtFT9kTEsL6nwEGxGXvVcsgkfzlVx3vGPq19uY7CbyTlOnXs70ack/2/BZiQg
	 WWHyNICGHgm3zNph8qdquB9fIsbqnIkGOD8xF3swciWWUKYLP4l1ioaVRf5c2bjelOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=ul4XsgxS;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7D2606A31F
	for <linux-integrity@vger.kernel.org>; Tue, 29 Dec 2026 14:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E7D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=ul4XsgxS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1798555148;
	bh=7yKt2LqTMs87xJ6VbKEzjpNn3by7aGnUH0AJtqo5uPc=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=ul4XsgxSCzeeXEA4umtTcXk53cCUNY8ebU1D+gwkpQzPmtQpNCFgrbgaJIASJIgCt
	 uE3iW+kpffm/5lRPyMNQM5spu5UpKWfW3NUzk4cXSofLm5BhodGQubKsO2qrljIetn
	 HGwAssl5p0SnHaCPu5KhVfiAMUSUlmH+xfO+zfwM=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id E14E11C0076;
	Tue, 29 Dec 2026 09:39:07 -0500 (EST)
Message-ID: <4056f31cf52597187ca3ec525b86af1ee97bc9cf.camel@HansenPartnership.com>
Subject: Re: [PATCH] tpm: Fix use-after-free by delaying character device
 removal
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Nandan Desai <nandan.recruit@gmail.com>, peterhuewe@gmx.de, 
	jarkko@kernel.org
Cc: jgg@ziepe.ca, linux-integrity@vger.kernel.org
Date: Tue, 29 Dec 2026 09:39:07 -0500
In-Reply-To: <20261229044130.2930603-1-nandan.recruit@gmail.com>
References: <20261229044130.2930603-1-nandan.recruit@gmail.com>
Autocrypt: addr=James.Bottomley@HansenPartnership.com;
 keydata=mQENBE58FlABCADPM714lRLxGmba4JFjkocqpj1/6/Cx+IXezcS22azZetzCXDpm2MfNE
 lecY3qkFjfnoffQiw5rrOO0/oRSATOh8+2fmJ6el7naRbDuh+i8lVESfdlkoqX57H5R8h/UTIp6gn
 1mpNlxjQv6QSZbl551zQ1nmkSVRbA5TbEp4br5GZeJ58esmYDCBwxuFTsSsdzbOBNthLcudWpJZHU
 RfMc0ew24By1nldL9F37AktNcCipKpC2U0NtGlJjYPNSVXrCd1izxKmO7te7BLP+7B4DNj1VRnaf8
 X9+VIApCi/l4Kdx+ZR3aLTqSuNsIMmXUJ3T8JRl+ag7kby/KBp+0OpotABEBAAG0N0phbWVzIEJvd
 HRvbWxleSA8SmFtZXMuQm90dG9tbGV5QEhhbnNlblBhcnRuZXJzaGlwLmNvbT6JAVgEEwEIAEICGw
 MGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAhkBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAml2ZBI
 FCS3GUMIACgkQgUrkfCFIVNZKjQf/deRzlXZClKxTC/Ee2yEPqqS7mm/INUA49KdQQ5oIhSxkUBy0
 9J4qjMIo5F8ZFkFTqikBqeL35LKu7O7rn8WETfX8Bxvos3HUsl3jHo34DES4MUFIpoQPgtiLRGwLb
 K0cVCAArR2u2qj4ABmTRrs1I1kvdjEw6gatOuXtEe/j5O2fvfzTq9GBr0Q3n2IAsFXi4hLlx6VPE8
 tyWUZ8BWJKtih3JAeUiXFvASL3McV0rV9RnU0VbjEQEhSE7PMYhWpnDC9AyBb0lXJllQRvC3NSkUB
 8KVQgNNxRPss0WE/nBoZ4dFA42jTyzTz8lNylxZoAWV7WJb3QxVg4oCodRVrxxrQhSmFtZXMgQm90
 dG9tbGV5IDxqZWpiQGtlcm5lbC5vcmc+iQFVBBMBCAA/AhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeA
 QIXgBYhBNVgbnPItGJxvq2a34FK5HwhSFTWBQJgS5mYBQkbNYS9AAoJEIFK5HwhSFTWBpwIAL5Bk3
 5FB34U6iHmDzzgdCbxLTs43T/YQyJpcGIvopBvnI/fDY8oSG6Df64/O6B+1R+A8TDp6ZG5ysUWnCC
 6GuIaEHemBYkitMPglR6+sGCMQY7O0mlsPvdssvKK1KI9Bno4VU6ogaF2qVzefSqg1Djmf/DcsxWP
 rI/jdJ8FB5AYR2rjIdDFc+zRdAJuavo1/anyY2wgpFh/3R8IOYAEfWV9nGgYkf9+tA4EIn1sxE0I3
 L5oW2N3mbyRrkzuBwO8ztMCwqEPk7moWzhokcZqMXiAIahaZdkashJC+s2X2RZSGCy+g+pvY5NN4B
 BVG5XwLgVBqbHMTcxE0fbmPqz+q6O0LEphbWVzIEJvdHRvbWxleSA8amVqYkBoYW5zZW5wYXJ0bmV
 yc2hpcC5jb20+iQFXBBMBCABBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAmODZ5ACGwMFCRs1hL0F
 CwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQgUrkfCFIVNZu0Af/TzvL2/NdgAcw9uN3x60H8
 jc4QUq14VpxcFEFEMpcj1morkX/G93V+56HBBaXZj+yK8PhxIA/SIz+sU7C/0YvKuvzakP8ZX/7WJ
 e32SOUtjfr/VTaqjIBzNj6OxLvZpmNbBw7s6DwhhNpHOWqJ/1ml+PtDRDV71IB58yVqQjp1xlNKVl
 ZppcJ5908EJzsFnRIVjiQiDSKoppqB2BCibBbrWcln7CiWMyOC/cco6SIn6twH+f7+aivJ3xGcOE2
 a9gBKF5rNi9TBoX9oyPmshv/TDmnohsVrH7AYXlGYfZTk15SWEiROh1QX8/uD9wl/gcIv5EDUpT/F
 L2jzOsA5663bw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-28 at 20:41 -0800, Nandan Desai wrote:
> tpm_del_char_device() calls cdev_device_del() before removing the
> chip from the idr and draining operations under ops_sem. device_del()
> then releases devres attached to chip->dev, including the TPM 2.0
> command attribute table allocated by tpm2_get_cc_attrs_tbl() with
> devm_kcalloc().

Hey, you omit a critical fact here: the cdev_device_del is only the
final put of chip->dev *if* there's been a final put of the pdev
(because of the trigger in tpmm_chip_alloc does the put_device matching
the one in device_initialize).

> An operation admitted earlier by tpm_try_get_ops() holds a chip->dev
> reference and ops_sem for reading. Neither prevents devres release.
> If the operation is waiting for tpm_mutex while the chip is unbound,
> it can later read the freed table. An asynchronous /dev/tpmrm0
> command queued behind a long-running /dev/tpm0 command reproduces:

If we actually care about this race (long running commands racing with
tpm driver removal is a bit esoteric) then this doesn't fix it because
all the driver resources have already gone because the devm removals on
the pdev have triggered and we'll likely trip across a use after free
somewhere in the driver regardless of what's going on with the
attribute table.   The correct way to fix it would be to make chip->dev
take a reference to its parent (the pdev), dump the devm triggered put
and do the final put as the last statement in tpm_chip_unregister (or
simply find which driver it is and make it call tpm_chip_unregister
before the final put of the pdev).

Regards,

James
