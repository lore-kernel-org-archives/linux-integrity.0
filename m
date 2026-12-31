Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745594;
	b=Zseb2iKh6J4FD6VflDZ9UwM+J0DqjFSagTMLoU7YXEP5U/CJHyovZrF4SAsP2WxHCJKs
	 562I6PD5vaP0WAL4gRqPckZAbCMTDpLX9XKZztAl3mk9r2HIEK5H8/TI0Gh7LlWlI9eW/
	 oP78G5ppEplnZcjQ3jvvbwQ521guXpGgl4oY5wbgxZhOwSfRZv43ReUqy0s8mp95CTZbI
	 khzFMQmvQGYv3qo1dy/hhsMCIDj9J2MqYCKkUZT0dPY+75cPNmNTG2b4BMQUgHamxGLf5
	 WGW6PwZTJba3BD/IIkdfHkdKMxtTb7KWL78yik3+dhTqUgiB7JUKELVsUMmoI2Xukdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745594;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8mComv1a/7+eIymEYi48rqqYrpdbNhIXBLPyBYsnjTY=;
	b=V3gLeYRzAPUHrdNScstG9JiNIfq5dXX48lx4T6HMmyWrdBbijqVXuM2ZTNdOWz9beGbE
	 PAcJ8D04d7YhjjxtGEl5fUtjyRvHUmlJHrzrGPY9sYflxkhxuy9zaFwSrI1pPeeniVuDj
	 K/feu1xZp6nXHYHR4WuO71or6CYQK+cVD3P02VpX2YioTgtpm5etJ0Vesxhz5kgHR7ZoQ
	 NOuUnzAbX5lACmyRmnbq8eKVWsQ0hINAx50xsPyTawcP5wQrfI+PLeP4FesU24607vwP/
	 zPRlWzQH9k6zOrOU5YOUgnjPv+ewsm6LgRrgiHI453zc6k+t95q3NJ6izzkRAvBqSYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjBS+lci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9CC606A683
	for <linux-integrity@vger.kernel.org>; Thu, 31 Dec 2026 19:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjBS+lci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95671F000D1
	for <linux-integrity@vger.kernel.org>; Thu, 31 Dec 2026 19:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745593;
	bh=8mComv1a/7+eIymEYi48rqqYrpdbNhIXBLPyBYsnjTY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OjBS+lciRtc51XkyE7l3AZh5/katRMrll4aBEWbCaMD9ZWX/a7+MFfKk/jQrUN7pk
	 xiK1vnDkv3kgGEgOM61ZA9KfKpCt/4oi3TvyuH1+Y9gbcnEgawTkYbscsQ9IcbjclS
	 NriiEhNHEP0U/SnA6P17gw6j++3lC18zITkrW2a77Qjk5aqiH+xY9NetzKSOWiJoes
	 rAWF8OfLy9UVeuunZdtZ/GxVTeuXZoztWEfmEJLKx9vkPSTIfMGLj2U+eJF+puekBV
	 +1ZvIJ6y3FKaEfQGC/OrVwLnt5u4+K7hsbPadRIof0nT1oNwXrpsVjAJNNk9nYipGT
	 0haB5kMcqo7aw==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c56afafd76so7253611e87.0
        for <linux-integrity@vger.kernel.org>; Thu, 31 Dec 2026 11:33:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH1h2RkK82+WHXi40XZxu6XOLh/2Yqp9p8JGDVqMYEbzIoj6hyoybNwLhdesibxrNCzHRR0EhedwN+7t1s8MlM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzdlqJKlK/y75k65qoS8eM3lDIIJ7xg5imCFlCMVBeh0GAE/tm
	uwR7kyPI34G2HYaWwyZky6B9gvhPtrLgG2Y00pJ+VCecsU5jvktsHuQiGO7sYjsSaqR5M93hb/g
	pVbzNv6fhQHx1vwgUkCDAJb5FIN4/woI=
X-Received: by 2002:a05:6512:b07:b0:5c7:53f2:4985 with SMTP id
 2adb3069b0e04-5c753f24aebmr1763505e87.7.1798745592255; Thu, 31 Dec 2026
 11:33:12 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>
 <ayr0ZezQFInyqjLb@kernel.org> <CA+WDs22wgKgT3D2XN6JF54RY43R_qKh0WAQThGrddjAA-LPDgQ@mail.gmail.com>
 <aysuYwNC4RNZ8VVR@kernel.org> <CAJZ5v0ipvau+qJ-ievph_+rGDstAn5X_tbcwqU0tebFWh9L1Xw@mail.gmail.com>
 <azRe543QHs_DKaTv@kernel.org>
In-Reply-To: <azRe543QHs_DKaTv@kernel.org>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 31 Dec 2026 20:32:59 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hSegFvrhgruX_o1iXAg5=uFc=v+0WYXi-V1YcspU85Dg@mail.gmail.com>
X-Gm-Features: Aa3M54qu4ywLOMt9xam7ng4yWopcJO0ZTFo6LwWk-ai-A72nWvdTTVizgPXacP8
Message-ID: <CAJZ5v0hSegFvrhgruX_o1iXAg5=uFc=v+0WYXi-V1YcspU85Dg@mail.gmail.com>
Subject: Re: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID
 PNP0C31 after platform_driver conversion
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, Brian Cardozo Unrein <cardozounreinbrian@gmail.com>, 
	Peter Huewe <peterhuewe@gmx.de>, linux-acpi@vger.kernel.org, 
	linux-integrity@vger.kernel.org, regressions@lists.linux.dev, 
	Thorsten Leemhuis <linux@leemhuis.info>, Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 2:31=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.org>=
 wrote:
>
> On Wed, Dec 23, 2026 at 08:06:07PM +0100, Rafael J. Wysocki (Intel) wrote=
:
> > On Wed, Dec 23, 2026 at 3:13=E2=80=AFAM Jarkko Sakkinen <jarkko@kernel.=
org> wrote:
> > >
> > > On Tue, Dec 22, 2026 at 09:49:36PM -0300, Brian Cardozo Unrein wrote:
> > > > Sorry about the previous email, English is not my first language so=
 I
> > > > used an LLM to write it. Here is a short summary translated from
> > > > Spanish:
> > > >
> > > > On 6.18.66-2-cachyos-lts my TPM 2.0 (Intel PTT) works and creates
> > > > /dev/tpm0. On 7.3.x (and Arch 7.3.6-arch1-2) /dev/tpm0 is missing a=
nd
> > > > there is nothing from tpm_crb in dmesg, so I can't use the
> > > > linux-cachyos-eac kernel (eac-setup fails with no TPM 2.0 found).
> > > >
> > > > My hardware is a Gigabyte H110M-H (BIOS F28a, i5-7600) with Intel P=
TT
> > > > enabled. In sysfs, MSFT0101:00 has hid MSFT0101 and cid PNP0C31, an=
d
> >
> > If PNP0C31 is listed by _CID, acpi_pnp_handler will prevent a platform
> > device from being created for the device object in question.
> >
> > There are a few different things that can be done to work around this
> > issue, but I'd prefer to start with adding a list of device IDs for
> > which there is a known platform driver in the tree, including MSFT0101
> > for starters, to acpi_pnp.c and making acpi_pnp_attach() return false
> > if the given device matches that list.
> >
> > I rather won't be able to get to that before Jan 10 though.
> >
> > > > points to pnp0/00:00 with no driver. Booting with pnpacpi=3Doff sti=
ll
> > > > doesn't create /dev/tpm0.
> >
> > Definitely a mistake.  The attached (untested) patch should at least
> > make this work.
> >
> > > > Other users on Intel 100-series boards (H110/Z170) reported the sam=
e
> > > > thing in my CachyOS issue:
> > > > https://github.com/CachyOS/linux-cachyos/issues/1200
>
> > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> > Subject: [PATCH] ACPI: PNP: Do not use acpi_pnp_handler unnecessarily
> >
> > Do not build acpi_pnp.c if CONFIG_PNP is unset and do not add
> > acpi_pnp_handler in acpi_pnp_init() if pnpacpi_disabled is set.
> >
> > Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> > ---
> >  drivers/acpi/Makefile   |    2 +-
> >  drivers/acpi/acpi_pnp.c |    3 +++
> >  2 files changed, 4 insertions(+), 1 deletion(-)
> >
> > --- a/drivers/acpi/Makefile
> > +++ b/drivers/acpi/Makefile
> > @@ -51,7 +51,7 @@ acpi-$(CONFIG_PCI)          +=3D pci_root.o pci_li
> >  obj-$(CONFIG_ACPI_MCFG)              +=3D pci_mcfg.o
> >  acpi-y                               +=3D acpi_apd.o
> >  acpi-y                               +=3D acpi_platform.o
> > -acpi-y                               +=3D acpi_pnp.o
> > +acpi-$(CONFIG_PNP)           +=3D acpi_pnp.o
> >  acpi-y                               +=3D power.o
> >  acpi-y                               +=3D event.o
> >  acpi-y                               +=3D evged.o
> > --- a/drivers/acpi/acpi_pnp.c
> > +++ b/drivers/acpi/acpi_pnp.c
> > @@ -359,5 +359,8 @@ EXPORT_SYMBOL_GPL(acpi_is_pnp_device);
> >
> >  void __init acpi_pnp_init(void)
> >  {
> > +     if (pnpacpi_disabled)
> > +             return;
> > +
> >       acpi_scan_add_handler(&acpi_pnp_handler);
> >  }
>
> LGTM, are you planning to send this to LKML, or?

Posted:

https://lore.kernel.org/linux-acpi/13049360.O9o76ZdvQC@rafael.j.wysocki/T/#=
u
