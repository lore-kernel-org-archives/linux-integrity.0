Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796690071;
	b=nbfnLdX1f0Eb1T/rHsXglh9yeBhqX1CgyADA+knAJKUEz1Vf8N0HY7mV/U/a/iiPUPZX
	 RmVsVMQKKz9g6CH3TkvgERk+ktKeQCkzw0hn25T1R7PRiefFNG1mxIiDMmCWlkhOSF05p
	 6W6yhBtprUHssBhwg0AcRTo5OfHFJ1W6FJNK8crIaYXags1TAw+bQcdgvGI24kkPts+ml
	 O1U8SD7v4XmEByilF6N7mrrGH1qKytYVnvdCYGxW9zcVjnvSHrYD+DKuPBErJcCY5TO+0
	 ZNDPHF+0E/7Kq6liA4r0HlVoa7/VNb9WBZYgORYwZXbmEqvU8TrmUtgWQFErOqPIumg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=dFVbWshY2/FmcySYXIwLNoGRNDaL4HPRED5WOqgjb/M=;
	b=OR1mOXIT8f5Y3FXsh5oqJ9uvDvpq6EfwGLM1eibVVeEzEHk55LGLrJcUewcIm5TC9WsZ
	 77SpY6eJWqpcaYg6Pb33pL3P7yvLEQHO2F1KruPgMHQrUX5vRMrSJitNuYOfT8LpmRskJ
	 3P+4TCqwra53B8mY9RL0afYsoJEaFdHGo1FWBDhDfzMq2NZEGsZNMGHgZ7oZStkAjVRX4
	 ltbpewd4rE4xplI0aECCQboOAhgMyqWGH0LntQOnBh/PkUzj/V2Kh8UwGDEEIVGabmWjA
	 MWbltf1zXTpyzPH3RWRqlVcwAaogxyV4qBwEE3WdtN/YfNs8b7QZ3t7yLczUCz9UgFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mWzGwZPm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98FC606A69E
	for <linux-integrity@vger.kernel.org>; Tue,  8 Dec 2026 00:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E98FC606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mWzGwZPm
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-703be215729so1694993eaf.1
        for <linux-integrity@vger.kernel.org>; Mon, 07 Dec 2026 16:34:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796690070; cv=none;
        d=google.com; s=arc-20260327;
        b=a64zYyZyMneNjuv7tRvcyytLU4xjq2k7wgcW9bset9gRpM10o7Cv/n7tIgPUtJvytG
         THy6B/cP/TloibU4qgHJdOYBOZfnx9sZX5p3ocNmyLSemL0Z0QfE0WnXIkS+kHqdrTL1
         4MGlZYmLQlg8Hfmg08bM2pOTJK2jBT32J/RLzf0sscUvrDYRb+APHoLCdtrHODGDx1fo
         87zO9Yflnhz/ljxyFSzmbkSwBpc9wYT6QtCe029EQoJmtAsZxbFPETI9YAWiEMY2H6OK
         /fKkrUIVbBiUPVbIzrYr4JOUEunn9DmbZe3Wq9o0nKPw2hX6SngeQHgRrDHSM+CzFsZF
         jwDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=dFVbWshY2/FmcySYXIwLNoGRNDaL4HPRED5WOqgjb/M=;
        fh=z78M36N7w7MZ6DchHfavy7CnJYa3xgiKb/IY76cHALg=;
        b=Lv1dEN6rvKHOptWm7T+1bsd5jVhz+92fM/6wkUg6RXIzbypawSCx5hSgDJe/c8S0NA
         UzJ2/DAHqgs4bsKmlhJhLhAueo6OFMV2rNB8WIKjnevag6WZpd383yjo+oHsAoIy5nI0
         dktTLr76FX4s5Ji316y1a9CJ8Qn5H6FGIHM+KCoF8RazyhSFX1Erhg+PhX1wN4H+caSw
         tRfKc0nmh+Vi+Buij/BWZ6GDi5zF2Dc3xhLG88I6wM8cPD4ZqZ9wYIrqcz9uvHUIcU5l
         4dSXRhEGBnJRRtljgQ651pBmM51x9B/ST6XMavw8+aq8jbNAgMcWq+mVtbvImJhXA2Pz
         k0sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690070; x=1797294870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dFVbWshY2/FmcySYXIwLNoGRNDaL4HPRED5WOqgjb/M=;
        b=mWzGwZPmM5rr0UK37LPI6CJQRhJTZ1DM0aCTfc5wGqqoM7IYDr6PJTaoxCORN3+zSh
         pVxDgrsMf0+GtUGk+ZNmul9Ze3z7Gp9fUePEs83BwCRULoOCzf79jBAAYdKpJ8JTLV42
         wLkGklO/cK9O9gQxIALtNcKupBduOPZK14loXKNM3e10+mYRUZsep/1mtJCe6OnwZ+l4
         bbqug8yAswxLXPDF7+myspF9cyRx7eFGsD5idIv4bPsrmrQeEP12+6L5fTWgzjZTjRz7
         I3/+fXKQbQuD3uNoHT5uoOw9h1gkcb1aD3lca2ZBSHWtwBJ65U7LzwAWL6etp8N7XQe0
         L/HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690070; x=1797294870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dFVbWshY2/FmcySYXIwLNoGRNDaL4HPRED5WOqgjb/M=;
        b=Y5Nasm28EOMjeO21rf1CA1EL2Qk6wt8OcKnlAUhTCFu13J1qY7WriAYnN2rKREFbZG
         D9h6ljG2Kt/btR/pCm0Uw6jUWg7TB0N0fSa9U1UQzMQeZqwXDs+P2MqDLtZ8R4G2S7R0
         Ur/XzcnP2LRCYvaws4HPHPSq/JnKO6G7rSBOIIRExy849aVX7if7JxZNBY18Pwnplb9P
         u+2EdkKdAZFkv33lnwSw3pcrd3Gb9W4My7KmM8yIZAG/xe1zKwBvQrcMsaZRk4W2CKDn
         OU4tZOtPS0FBDbFZUQgiDV3RAAh4mtpJsn7xK3BWQYmsAOqGeKi8Sh1SsT9t8Yo8l3WS
         eoWw==
X-Gm-Message-State: APuU4Z9trsmYimHTB8+xzF6AthwpDFb0L8XZPP0WYuD23uz5oLUDfRn/
	DgeSVxVm1G9o6/CKtFzX8/sNlCo0php7n+eMqhTQAPDGH7yHiEu10vsAHWoWyuR2lPNKdCIOLnI
	i7O2YV04q6ykQc/DboUGAfNbUp1Zpo0ZhMG9xROb1VWk1
X-Gm-Gg: AZFdTZdE9qz9BVdc33PKLLjBt08UvoRFEyAY3gANH80HlgOnlzXk6GLzppZY4jxw0dW
	u9Dxbx3NpM6p7N1zAl6wh49vUSrpqvVQhsMDntI+MEBk2LWcf9kjfCScoYbM9L4RMZteBjzutkz
	aeP83U9d6gvJH1UJ1c7MMKCikWfhVKvnJxOu85zkmcXBvS7tWoZX9P78gHpS5GXxx6wD3W1ECfT
	5pmSfkAxYIdyhFl8gMy+cW4Gyy44evrqJbHM5s68rl0+cCzINVmH9F598WSnVFEWBA7b0sf9fIA
	5+fRpuR5RaXN49agMuVR4NeXIPISNuJhwiiymfGynAvMmjP8WZfjiDC1vcbaXEzylwbvcehTEna
	yNY3O/9UjZQ5LPDVdsLHbLOJ2KwRGm3O8sOiJ9X4QebCiiw3XSZQpkr1PCg==
X-Received: by 2002:a05:6820:2226:b0:70b:8307:9bd9 with SMTP id
 006d021491bc7-71bf20a23b1mr10012654eaf.78.1796690069675; Mon, 07 Dec 2026
 16:34:29 -0800 (PST)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Saul Santos <collflix123@gmail.com>
Date: Mon, 7 Dec 2026 18:34:18 -0600
X-Gm-Features: Aa3M54rc2oVufn4xY8iFgTljlMaINS7GpJbDpBGdJ-KEPRlOtqNPtLyKJ_XDTn4
Message-ID: <CAMqipP93AdaCreG3SvM9E8W8YdFCZJ5WvMC0A+QDDVk=VNm0Fw@mail.gmail.com>
Subject: [BUG] tpm_tis: Nuvoton TPM 2.0 commands time out on Dell Latitude E5470
To: linux-integrity@vger.kernel.org
Cc: peterhuewe@gmx.de, jarkko@kernel.org, jgg@ziepe.ca
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

I would like to report a TPM 2.0 communication timeout affecting a
Nuvoton TPM on a Dell Latitude E5470.

Hardware

ACPI device: MSFT0101:00

TPM device ID: 0xFE, revision 2

Manufacturer: NTC

Vendor strings: NPCT

Firmware version: 1.3.2.8

Environment

Debian 13 (Trixie), running the Debian kernel:

6.12.121+deb13-amd64

The TPM is detected by the kernel, but TPM commands fail with errno 62
(Timer expired).

Commands that fail:

sudo tpm2_getcap -T device:/dev/tpm0 properties-fixed
sudo tpm2_getrandom -T device:/dev/tpm0 8

The kernel reports:

tpm tpm0: Operation Timed out

The TPM driver uses polling:

/sys/module/tpm_tis/parameters/interrupts =3D N

Experimental test

I built and booted an experimental Linux 6.12.113 kernel after
changing the following constants in drivers/char/tpm/tpm.h:

TPM_TIMEOUT_USECS_MIN: 100 -> 750
TPM_TIMEOUT_USECS_MAX: 500 -> 1000

With this experimental kernel:

tpm2_getcap completed successfully.

Five consecutive tpm2_getrandom commands each returned 8 bytes successfully=
.

This is encouraging, but it is not a fully controlled comparison: the
experimental kernel was based on 6.12.113 rather than 6.12.121, and
Secure Boot was disabled because the custom kernel was unsigned.

The symptom appears similar to the Nuvoton NPCT6xxx issue discussed in
this earlier patch:

https://lore.kernel.org/linux-integrity/20180302195039.13583-1-James.Bottom=
ley@HansenPartnership.com/

Could you investigate whether the polling intervals are too short for
this TPM and whether increasing them to 750=E2=80=931000 microseconds is an
appropriate fix?

The issue has also been reported to Debian:

https://bugs.debian.org/1156706

I can provide additional diagnostic information and perform further
tests if needed.

Best regards,

Saul
