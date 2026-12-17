Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494672;
	b=a9EaRY5xIHELcsuPj9IWSdS7BvxGL0JQe7HHSG8y65Q9zB5x9j5L0hEIJ3iNH6uoEG4X
	 TnUURlsTVFK25lE/HxXXAMzg/M5tVg60lN+RL/1Ntg7Q6RdPgDBH2iCmciuZHl/LWLoHF
	 2xB0uvHBQqi5I8+BssPRWuOItHAULvuWKSFci6XssyZmW/FE4uoVLe5OnPsKxmYRKGSnn
	 hmScvxCzbjLht8sAJIptQ47j6wNFn6mfimESqvOrLvLu2XQVaKeJm26HwGOtf6qKv+JYS
	 SY2SmcopFYh0v6V93rTH+1P9es0DAL2o27eKTa5p9QhzRauKtGr6JYDZbIjvSQsPTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494672;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Content-Type:Message-ID:Date:
	 MIME-Version:To:Cc:From:Autocrypt:Subject;
	bh=cqfQod4HiEIAisPXXQ+kU1znXgtHShrORWmQ37Fy+K4=;
	b=gl2EyN1lUnaqOzfeiVUKdqmhPqcWBOq+CS5/cmShWdosdMOch2uzPr8SO/dtqbCTtAcB
	 xHcILU9zj70/T6bMMZyaZ7ON49GZx0NYVDW4yMzn0JNCr0D/IDzKsKAI/bXlelCZf69Ty
	 oGV91A3Ke1QqlOH2ErW7NmYoM4Sq0JCs2ldPno6zMkpsYtsBztJiv/pKa/uTcdgmzU5jU
	 9Yz/e2HoCUupMjHaMm9aJMRAQJaJyCr6FteU0Ciz3wb9oUNfjh+GtXG3x/X7bxUi5jJmB
	 zhY/nLtmrDnMhPSt1Zj9cwToqKF9oJSFU1DgzTtu1kQs+B9z0K+5vnfKDVX0dRf79Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=myarchieve.net;
	spf=pass smtp.mailfrom=fe-bounces.myarchieve.net;
	dkim=pass header.d=myarchieve.net header.i=@myarchieve.net header.a=rsa-sha256 header.s=fe-e311006ed0 header.b=BoVeYiHg;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=TSVvw0lv;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90273606A32C
	for <linux-integrity@vger.kernel.org>; Thu, 17 Dec 2026 08:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90273606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=myarchieve.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.myarchieve.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=myarchieve.net header.i=@myarchieve.net header.a=rsa-sha256 header.s=fe-e311006ed0 header.b=BoVeYiHg;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=TSVvw0lv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=myarchieve.net;
 h=Subject: Autocrypt: From: Cc: To: MIME-Version: Date: Message-ID:
 Content-Type: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-e311006ed0;
 t=1797494665; bh=cqfQod4HiEIAisPXXQ+kU1znXgtHShrORWmQ37Fy+K4=;
 b=BoVeYiHgF9gPmM+tAyc4EfNGzE/DOjn4MRUfBzH6Dgk6ShMbYpoVqMfcRhPBeA33Djq5H9zwe
 wSdexTHeHGiRAPnXZoTbqzRNcqLo4vlS9FflJG87BeXoSlyXOgy3JzjP37YgGVvSwNxxeAlSro7
 aEEYLuwrO8DaMy0wo2EG1Bs=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Subject: Autocrypt: From: Cc: To: MIME-Version: Date: Message-ID:
 Content-Type: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1797494665; bh=cqfQod4HiEIAisPXXQ+kU1znXgtHShrORWmQ37Fy+K4=;
 b=TSVvw0lvbPIbq9ps9pMeZqZoXtJ7WeodFTU95GlBh2Fbm/B7M4cf61Ra/34W1mSLLskBpfLVd
 eLVeanMtx9r8p69wVR2iZl+TwbNJwnd5C9N4ppeSUzhxYrpupqoz9Qee7ALzbCA8jjtoolCOjQC
 7lLlWYRqNEdUo8RmpAnxAok=
CFBL-Feedback-ID: 6b2397859c6cf0b84f3eba4c:47cb9df77f99fba0bcc8a660371ded4f
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b2397859c6cf0b84f3eba4c
X-Forward-Email-Sender: rfc822; kaptan@myarchieve.net,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Content-Type: multipart/mixed; boundary="------------mjHHAgY4hhbdP325rmh426PV"
Message-ID: <c3007d3f-7616-4368-af9a-3ef09fcde565@myarchieve.net>
Date: Thu, 17 Dec 2026 08:04:00 +0000
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: stable@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>, Jim Broadus <jbroadus@gmail.com>,
 linux-integrity@vger.kernel.org
From: Kaptan <kaptan@myarchieve.net>
Autocrypt: addr=kaptan@myarchieve.net; keydata=
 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
Subject: Backport request: tpm_tis settle time for Nuvoton 0x00FE (6.12.y,
 6.18.y)

This is a multi-part message in MIME format.
--------------mjHHAgY4hhbdP325rmh426PV
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

please consider these two commits for 6.12.y and 6.18.y:

   c4d52950536b ("tpm: tpm_tis: store entire did_vid")
   661f4d304960 ("tpm: tpm_tis: Add settle time for some TPMs")

Both are in mainline since v7.2. The second one depends on the first.
Neither has a stable tag, but the bug they fix makes the TPM unusable
on affected boots:

   tpm_tis: probe of MSFT0101:00 failed with error -1

I see this on a Dell OptiPlex 3050 Micro with a Nuvoton TPM 2.0
(DID_VID 0x00fe1050, RID 0x04) running coreboot with an EDK2 payload.
It does not happen on every boot. It happens on the first boot after
flashing and whenever I enter the firmware setup menu before booting,
and not on a plain boot. The kernel is a 6.8 based distro kernel; the
probe sequence in tpm_tis_core_init() is the same in 6.12.y.

To see what the chip does I booted with initcall_blacklist=init_tis and
replayed the sequence from userspace through /dev/mem. The firmware
hands over with locality 0 active (ACCESS 0xa1). Relinquish followed
immediately by request:

   good boot:  ACCESS 0x83, then 0xa1 after 2.1 ms (granted)
   bad boot:   ACCESS 0x83, then 0x81 after 2.2 ms (request dropped,
               nothing for the next 750 ms)

That is what the commit message of 661f4d304960 describes. Only the
first relinquish after firmware handoff is affected; later
relinquish/request pairs are granted right away, and rebinding the
driver from sysfs brings the TPM up.

Without the fix this needs a rebind workaround in the initramfs before
anything can use the TPM for unsealing.

Thanks,
Kaptan
--------------mjHHAgY4hhbdP325rmh426PV
Content-Type: application/pgp-keys; name="OpenPGP_0x98D76BA4ADA9DE0B.asc"
Content-Disposition: attachment; filename="OpenPGP_0x98D76BA4ADA9DE0B.asc"
Content-Description: OpenPGP public key
Content-Transfer-Encoding: 7bit

-----BEGIN PGP PUBLIC KEY BLOCK-----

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
=/P/9
-----END PGP PUBLIC KEY BLOCK-----

--------------mjHHAgY4hhbdP325rmh426PV--
