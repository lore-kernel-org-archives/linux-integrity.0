Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638713;
	b=g2/oBPaVsLsDmSg7otGi05RYpZYnlRYNLGU2qYYuvE2GJEcfkVSNYKQ5ELl9jzM5ZOGu
	 vYSnqP4IMJGxNoAQorJrT/EVAm1Rs3M6WSn1c/eQpa3sm1+8u5zNXbQVPpMdMXaDPavQ2
	 IRhFsFwRYnbOFKsFTgqrJaph0h12+PGXcrxi5yL/MMuk5rXLWGXfbp7onBlmRrT/ajO7V
	 2MT3FsFew96Py+4ww5hpwzB+PDZmrN4HrypdautwR6ooFiYgc5J9qTZrfr53RqrN86aWk
	 IOwoYwcU4oiue5HkcapiHYjS3BUgo1vGE7JXHiCUskuPn4EBNzJwhIKujUfcHJpFYug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638713;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=qLatmJO7dGCU/uyLJTHRwqD6WJT2445C/jP5TDP67TQ=;
	b=xUCIVByuMCUEcQK81g4+HY63lNya63XPrp8rm7X0iYdO/i9RtrZWGpGRAKWlvyQ7Dqis
	 qmLUuA0B80JkRjwdrsoGww/CjB5LRtYZuGcnM7SK8tZawv4yDhwcwhgVrpcLyCcg15MzR
	 chj5VlX8CDo3SFdNd9IWdPihipDVjfSLUkqHLO92xwtaAF1q2egbk9bCh4liWkWEe4Zl0
	 b3/XsS4BgH/G6776J2p1hEatubmj+OCF0xgWRW0QgwWcpZ2tE1d8EP9Uz6KtEBwCNbAJm
	 MVxPCWMY2gouWzU0Oj4drErenhik40nWHPQkQiMIFiY9mYXHqzgkFdqpGdiqLIGuU2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=a8X1UNEa;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E7D606A31F
	for <linux-integrity@vger.kernel.org>; Wed, 30 Dec 2026 13:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=a8X1UNEa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1798638711;
	bh=0//jnzFWs5EbAUP2vS5fbXsRhkGD9cfKimd4VdqYZDc=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=a8X1UNEaFv15+f7aG/FIkcqutk6EHUu+D6fljxAtPlquZT/xqEEKLjDqd+04FwBFb
	 I5X2talH9CFgYSCnHmakEbHqFfDOnwfFuk0NQFijZzgImBWPVJItSgUbYmFdO9Ksbr
	 dXgLNvneQ560pe6KLurwJ19iPIctQd3ZCaptuUj4=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:8521::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id F217C1C0212;
	Wed, 30 Dec 2026 08:51:50 -0500 (EST)
Message-ID: <be7c5162d3dc10ea3d44a4df5bb20f9750adacf8.camel@HansenPartnership.com>
Subject: Re: [PATCH] tpm: Fix use-after-free by delaying character device
 removal
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Nandan Desai <nandan.recruit@gmail.com>
Cc: peterhuewe@gmx.de, jarkko@kernel.org, jgg@ziepe.ca, 
	linux-integrity@vger.kernel.org
Date: Wed, 30 Dec 2026 08:51:50 -0500
In-Reply-To: <CAPWkg35K48ALaPVYPU0Yh4rk9OJgcNUK7pq16u-eUd0xjo6aKw@mail.gmail.com>
References: <20261229044130.2930603-1-nandan.recruit@gmail.com>
	 <4056f31cf52597187ca3ec525b86af1ee97bc9cf.camel@HansenPartnership.com>
	 <CAPWkg35K48ALaPVYPU0Yh4rk9OJgcNUK7pq16u-eUd0xjo6aKw@mail.gmail.com>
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

On Tue, 2026-12-29 at 13:45 -0800, Nandan Desai wrote:
> (Resending the email in plain text; the list rejected the HTML
> version.)
>=20
> Hi James,
>=20
> Thanks for taking a look.
>=20
> > Hey, you omit a critical fact here: the cdev_device_del is only the
> > final put of chip->dev *if* there's been a final put of the pdev
>=20
> You're right that cdev_device_del() need not drop the final reference
> to chip->dev. The observed free does not depend on that final put:
> cdev_device_del() calls device_del(&chip->dev), which calls
> devres_release_all(&chip->dev) regardless of the device reference
> count. The command attribute table is allocated with
> devm_kcalloc(&chip->dev, ...). The KASAN free stack is:
>=20
> =C2=A0=C2=A0 devres_release_all+0x10d/0x190
> =C2=A0=C2=A0 device_del+0x63d/0xe80
> =C2=A0=C2=A0 cdev_device_del+0x1d/0x100
> =C2=A0=C2=A0 tpm_chip_unregister+0xa1/0x290
> =C2=A0=C2=A0 tpm_tis_plat_remove+0x39/0x60
> =C2=A0=C2=A0 platform_remove+0x5c/0x80
> =C2=A0=C2=A0 device_remove+0xc2/0x160
> =C2=A0=C2=A0 device_release_driver_internal+0x333/0x530
>=20
> I can make this distinction clearer in a v2 changelog.
>=20
> > this doesn't fix it because all the driver resources have already
> > gone because the devm removals on the pdev have triggered
>=20
> In the tested platform unbind path, tpm_tis_plat_remove() calls
> tpm_chip_unregister() inside ->remove(). The driver core calls
> device_remove() before device_unbind_cleanup(), which releases the
> pdev devres. Thus the parent resources are still present while
> tpm_chip_unregister() drains admitted operations on ops_sem. With
> the patch, that drain also completes before device_del() frees
> cc_attrs_tbl.

That's not the problem.  The problem is that the pdev devm reservations
are all gone ... as I said above, that's why cdev_device_del causes a
final put, which it shouldn't in device lifetimes.

> > The correct way to fix it would be to make chip->dev take a
> > reference to its parent (the pdev), dump the devm triggered put and
> > do the final put as the last statement in tpm_chip_unregister
>=20
> A parent reference would not change when device_del(&chip->dev)
> releases cc_attrs_tbl. Moving the final chip->dev put into
> tpm_chip_unregister() also needs care: tpm_tis_remove() uses chip
> after tpm_chip_unregister() returns.

devres reservations have nothing to do with visibility, they're
released on final put of the holding device.  So killing the devm put
of chip->dev, and doing a final put at the end of tpm_chip_unregister
fixes the problem you noticed.  Then adding a reference to its parent
pdev (which is released on final put) fixes the pdev devm release
problem.

In device lifetimes, the visibility is removed first (the
cdev_device_delete) before the final put, so the region between is only
existing references.  Moving the cdev_device_del would allow new
references as stuff is being torn down, which is a huge recipe for
races.

Regards,

James
