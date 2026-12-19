Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797717508;
	b=ARFFN9YBL8pgae4CJeO82GXHrDXS/psnPG+CmebJ7rtGVry6Jl4sTJ6ivmfmNgDb+Tfx
	 9X+IzBhHuNZKfMUdnL4zskHHGJipV8CyFGBaeDfAjh3Hc4kZUrylyW5PWcFW4f4blHEsn
	 YYaiS6AzztNj3O0v1k2bmXB8f2QcwPQe8HmG6hzY53n/V1xVdrpMMsKifFTGh/HefJ+ag
	 iXOuZ7QvMrX2PF3f7Vzd7y5wMkO09oR4w+3y5x1JZG/eISkADd8HcSmaIKh+49g0pAKmz
	 GjPVkqHqenPnbxBmS2uoWUGAuZex93EvlcUEpWxgyogn3KUavR/vc0S8SGwnSU3AHmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=97zPxMYsWdffgNLBvg9DdCJS6ue+OzB4Nd4EiQS8dV8=;
	b=UfwAEaUGlG0RLmkUmu0FP1wyPpVswM89na1ksjI8wUrfws2+PUTEWc/u0Du/N6GzbXNs
	 1bXgwiM7KP+QEAlzITvlYGIZdZoWUAkasS1P+uoIY39OjjnhRuMIUXD8hvPz8QU43fKqO
	 PwlnmZOJ4BM9hQthQhyK2y8qjG55aDkqVGH95ec+Yl8EEpOw729BFEqfaMdJNjhpUlXln
	 lJvYwLIm0Ww1qh44R31COHDmA2LekhM7scTJ79TNjCOaEq7I6/rXj+pFTXV2oMEvQwu3F
	 4VtvoV9gyzRmxp2mg4TopRve+eCIdWpTU9h2VhUvGHZDZCHLfz0moKXC68hfUEz71+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T85Blkig;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BE4606A32F
	for <linux-integrity@vger.kernel.org>; Sat, 19 Dec 2026 21:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3BE4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T85Blkig
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5235be7be9so437199566b.2
        for <linux-integrity@vger.kernel.org>; Sat, 19 Dec 2026 13:58:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797717506; cv=none;
        d=google.com; s=arc-20260327;
        b=MLLZHoDr9U1lGwTVsmuOD4b/5JA+3qvKiC4M3qaLwCYiXO6VvqHzliEySeqiZ34Be+
         UNZFm/lBi4WaEg7It052b+jK2c0nGiX+HCmX1K0uPXw08Y5koxhCtN62LfzqNRpLbd7n
         7kRyWdCZc8GCbWWDgv/YIOwZRiThZ4sPKSN3YCS8FWuMAqDC2zQXU0mpjowPevJMVJYH
         Kdk2ArMhoaS6dwQDcva5Koyt66R3fRxTxIwU10QrIW5+tNkWJewcqavyt8v4+941+5Yv
         N1caYFY02P0g6kCskVYB473qa2lFrjl2TVv4RmXuWBjTJGpdK2h6KvbjuaQmrnsn28au
         R5yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=97zPxMYsWdffgNLBvg9DdCJS6ue+OzB4Nd4EiQS8dV8=;
        fh=pfK20pZh1IdJN3x9okCNwLyqLE7AVahW9QFiEUD0oYQ=;
        b=EIqvyX8GA+/+Jn5KVcXQl9x4TG4RGEJ0NiA7kRBac8wF2sXJWYxehRN+C3RD7whFxP
         +7P4HVvMKutCGRTitmVZeiArGcOBJva1tlls9G/4eaeh2B3kgP+qnp4YHk5Ahfpk+CPV
         ExQTeY5ILY6YaR7ml164hZ0oAWxO6ta2njHlqwxRFTQyBS7wVuz7qL5I0TqaKkOIsUzM
         anB4MaPONHq5vZL4O7T/GEGx/Ak5dcslZmTUHAg7HIl880ZDuAC43WpcNAkq3BzCu4tG
         l2PUP+PtD+4lLaB65DdTghxYosJVJgcIzQnSNSTfvMatdi24Kxmn4t5GYD/sv9+fD1Cp
         nnPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717506; x=1798322306; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=97zPxMYsWdffgNLBvg9DdCJS6ue+OzB4Nd4EiQS8dV8=;
        b=T85BlkigSbGeL54vHpAARtSJKeRRMPAZ1cMTadlfJ6m+IHM+WadpVrWJJXjhnCFEU4
         FSYxp2OVvxcMnXK9ZRPibsLU4Sh6OCwkdAeEoeWWTeq9WE2qZFWLo1vOCHl/oSbhFXVf
         2mCJm2TWetYZF/8a4Ej3F0R5MRlvrgFCCe7PuUIom75SZr2kpx4ZrT2Y4yvYRMqwpgZP
         za71AUUBJXPwUO4oYK5VtKKdNdiiGrIkCAGVmArcF/IrJZPskmgrV/d/OQ+Q1zaKraSF
         PoQ7KFa5jVV6cnBc7K2BaqySXgfmFXTlXch8WYYTf/E6EMS+mThUOzoIUU1qGGNAIpVy
         GPvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717506; x=1798322306;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=97zPxMYsWdffgNLBvg9DdCJS6ue+OzB4Nd4EiQS8dV8=;
        b=g8RrT82TRiHjn5vufzEdrFFbWCVzyxXp8Yv12WBqEbRM/Tt1FzJyM9uvir7zxGgbTc
         3PWQykjetTrE3gqIak6iav1RXiSXT5zirH3J8xjDdAT40MceZiNNRtMwOpEe2kgcVCzo
         QBy9mszWx3SAu6ZYXYv78+o9odBcXDbMyO1KDDdGqBcWTs+XnbuY3kN5IcEUDyPTfQAk
         TwwfSQjNmxfA8f7di6XjKPl03UlzKxzcUb63u+9rek6o53s3J+rTyEghmNe7pTjUgJ/C
         53/Nta6FqCIiKNve1pP/ZRc4WhP6cuRDUC4Ldbfdbq/llnA7k1r/0qdvKDiPdn7TJCs5
         I5kQ==
X-Forwarded-Encrypted: i=1; AL+hErFC6bJeQHlW6E6ySi75ceRoa798yHkLG5AFhYAHD0eZG919ecu7s8ksAZ7pYr6qBui0b8zRKlL614+P39vLuqQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqAxrQygtj6J6NHO7aIXIRs4YhOKbRQTiWBIIPrVGEc10AbIil
	4YHA1Gi1+HFGLlTM7sF7rKmnA/WU3dHiGwvoalvz8mbGTErjjC82swluZQANSFtt5obiAdIks8E
	gEfie2U2vkYnYYsTcNwBlnPzuuMpV730=
X-Gm-Gg: AZFdTZdLPboFDfMVSTIudxk5+V3vYONWWEDPBq4UTAKCBeoy5bJKTxnd5hiWWgRqYxY
	OiTvdxXXb3MrJPLRdJIIfVy3eefPugRJ57EuTTRDktmW9a12Dkyti9sJ9AC/n98lmKDH8Yltj4U
	yDtMOJ/bXER9EOB1bxZ37gDlYGsjXz17q7FriJbLX729qir1LIiQq4Firac10scvovCeY0LSfnS
	Ay7znlIcBrHHMf+SW184DI+yek4aJ7RwrhfkvWzPoK6U25k1p7tueBTlpE6/7W4fPkUHInJA/5z
	zuzHFI7IETW6cB2d0tofIqZpNP5f+4NBoTGFRclHbqpuTwt2HFcCb5FrQ7ZTLKF66ZQpcp6ORth
	l3ZOqXi8ZggsqxJ6+4U2xElF4HCzBoaHK7GjkWrWvH7XEwFUOH93wNx0nymw=
X-Received: by 2002:a17:907:96a0:b0:c55:822b:18ca with SMTP id
 a640c23a62f3a-c599c6e1720mr137668166b.18.1797717506010; Sat, 19 Dec 2026
 13:58:26 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Brian Cardozo Unrein <cardozounreinbrian@gmail.com>
Date: Sat, 19 Dec 2026 18:57:37 -0300
X-Gm-Features: Aa3M54rKsI196GcFiYLnlMPe_578Ks3fVoNwGJx126-Gxmxb-lBYNmw1WFIFbeA
Message-ID: <CA+WDs20cUSM48PMf5yFuEpot1-Mz6v3FDpCkpnuj7nMSSrUagw@mail.gmail.com>
Subject: [REGRESSION] tpm_crb: missing /dev/tpm0 on MSFT0101 with _CID PNP0C31
 after platform_driver conversion
To: "Rafael J. Wysocki" <rafael@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Peter Huewe <peterhuewe@gmx.de>
Cc: linux-acpi@vger.kernel.org, linux-integrity@vger.kernel.org, 
	regressions@lists.linux.dev, Thorsten Leemhuis <linux@leemhuis.info>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Len Brown <lenb@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

Commit 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
caused a regression on systems whose firmware exposes Intel PTT (TPM 2.0
CRB) with both _HID=MSFT0101 and _CID=PNP0C31: /dev/tpm0, /dev/tpmrm0,
and /sys/class/tpm/tpm0 are no longer created on 7.x kernels (tested on
Arch Linux linux 7.3.6-arch1-2 and linux-cachyos 7.3.x; working on
6.18.66-2-cachyos-lts).

#regzbot introduced: 48fe2cddc85c
#regzbot title: tpm_crb: missing /dev/tpm0 when MSFT0101 also declares
_CID PNP0C31
#regzbot link: https://github.com/CachyOS/linux-cachyos/issues/1200

Cause (still present on mainline a7074f67f842):

48fe2cddc85c assumed that whenever struct acpi_driver binds to an ACPI
device object, the ACPI core already creates a corresponding platform
device. That does not hold when _CID is PNP0C31:

- drivers/acpi/acpi_pnp.c:25 lists {"PNP0C31"} in acpi_pnp_device_ids[],
  and acpi_pnp_attach() (lines 342-346) unconditionally returns true.
- In drivers/acpi/scan.c:2457-2464, because acpi_scan_attach_handler()
  returns > 0, acpi_default_enumeration() is never called and no
  platform_device is created for MSFT0101:00.
- tpm_crb_acpi (drivers/char/tpm/tpm_crb.c:919-929) is now a
  platform_driver matching MSFT0101, so crb_acpi_probe() (line 786)
  never runs.
- tpm_tis (drivers/char/tpm/tpm_tis.c:138-162) rejects the device with
  -ENODEV in check_acpi_tpm2() because the TPM2 ACPI table uses CRB
  rather than ACPI_TPM2_MEMORY_MAPPED.
- Booting with pnpacpi=off does not help: pnpacpi_disabled
  (drivers/pnp/pnpacpi/core.c:295-317) only skips PNPACPI registration,
  not acpi_pnp_init() (drivers/acpi/scan.c:2909), so acpi_pnp_handler
  still claims the ACPI device node and prevents platform device creation.

Observed state on my machine (Gigabyte H110M-H, BIOS F28a 07/31/2024,
Intel Core i5-7600, Intel PTT enabled, Device Select = TPM 2.0):

  Broken (7.3.7-2-cachyos; also reproduced on Arch linux 7.3.6-arch1-2):
    kernel: ACPI: TPM2 0x00000000AA57F978 000034 (v03 ALASKA A M I
00000001 AMI  00000000)
    (no tpm_crb / tpm_crb_acpi messages at all)

    /sys/bus/acpi/devices/MSFT0101:00:
      status: 15
      hid: MSFT0101
      cid: PNP0C31
      path: \_SB_.TPM_
      modalias: acpi:MSFT0101:PNP0C31:
      physical_node -> ../../../pnp0/00:00

    /sys/bus/pnp/devices/00:00:
      id: PNP0c31
      resources: state = active, mem 0xfed40000-0xfed4087f

    With pnpacpi=off:
      /sys/bus/acpi/devices/MSFT0101:00/physical_node: No such file or directory
      /dev/tpm*: No such file or directory

    bootctl status: TPM2 Support: firmware only, driver unavailable

  Working (6.18.66-2-cachyos-lts):
    kernel: tpm_crb MSFT0101:00: [Firmware Bug]: ACPI region does not
cover the entire command/response buffer. [mem 0xfed40000-0xfed4087f
flags 0x200] vs fed40080 f80
    /dev/tpm0, /dev/tpmrm0 present
    /sys/class/tpm/tpm0/tpm_version_major: 2
    /sys/class/tpm/tpm0/pcr-sha256 present (PCR 0-23)
    bootctl status: TPM2 Support: yes

Other affected Intel 100-series AMI/PTT systems reported with the same
pattern (MSFT0101 + _CID PNP0C31, TPM2 start_method 7 / CRB, control
area 0xFED40040, no MSFT0101 platform device):
- Acer Aspire GX-783 (H110, i7-7700, BIOS F22)
- Gigabyte Z170X-Gaming 7 (i7-7700K, BIOS F22m)
- Gigabyte Z170X-Gaming 3 (i7-7700K, BIOS F22j)
- Gigabyte GA-Z170X-Gaming 3 (i5-6600K) and G1.Sniper B7 (B150, i7-6700):
  https://github.com/ublue-os/bazzite/issues/6435

Full CachyOS report and logs:
  https://github.com/CachyOS/linux-cachyos/issues/1200

Possible fix direction:
Removing PNP0C31 from acpi_pnp_device_ids[] unconditionally would break
legacy TIS/FIFO TPM devices bound via tpm_tis's pnp_driver. A minimal
fix for stable/mainline could have acpi_pnp_attach() return 0 when
id->id is "PNP0C31", acpi_device_hid(adev) is "MSFT0101", and the ACPI
TPM2 table exists with start_method != ACPI_TPM2_MEMORY_MAPPED, so
acpi_default_enumeration() creates the MSFT0101 platform device for
tpm_crb_acpi while leaving legacy PNP0C31 and FIFO MSFT0101 devices
untouched. Alternatively, reverting 48fe2cddc85c (and follow-up
ddd3380 "tpm_crb: Check ACPI_COMPANION() against NULL during probe")
would restore 6.18 behavior until a fuller conversion/fix lands.

I have not tested a vanilla mainline build or a patch yet, and I am
happy to test a proposed patch on the Gigabyte H110M-H.

Best regards,
Brian Cardozo Unrein
