Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782108;
	b=5ooxX0ZN+6Khu7cg4V4XYWoGH8CUTdISuXE15AKpu6PWUH6/SyosGMSE152a0Uc2pjUH
	 PDGYfw6E6DmUP6qzlyARo40b1j2GCI1k7aNoU2SBqkeADkY8PIM45jXCoyHFHM6hHrDw8
	 yqWqenTgauYj0qdQIQ6KQSwwR5ziP7tplvz4841141pe9Gd4y946ZH9iPAVvfWkSk5v3E
	 t+jAcXsNanFydMa7gzE0fkWL/m0MC7hAFn+i2XnLuQUrBF72iG+dJ54kCSjJzzXGJHKWT
	 6BD4XoqUgbwJbHD4eA5dIG+JORzfoF8MlwShye20Y8hgI514LmeNo9IN2Hlv7zmpmeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=32BiVjrDa1d3BHQmcuGuCQX6Lo8I071mEf44dT0fhMM=;
	b=psUbV42oPjMj9rkytj/5eS9yFvfUFlwxlLAzsxau4YwVRr15461ApVsQtRrE8xtrxuMk
	 T5rNr5n9SG1do5ffWTG1SexDjzpKwM8L9EXW34uJtZrqKFqEPLTp4t/2g3HRLdkawj9Ow
	 73twiyOfSfD/ocg+2TA+oLAJJ/J8s/YX9q8RcrjmpKHxMm4SaznQch0CuLlfj/lDshzMp
	 m50FA8MyJ/mpjQdxnl9vKun1X11KAjxvL074bB2bzp93Vzvc88l2CCZ6eQEQ/7YIrpEPB
	 hKI2ut77HXYi5s8kG+TDkHjrdmfauOYcmgoGK9dkBTTosz6z3rRsHbj21fMpzTK4cuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbFOdnya;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 133AC606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 15:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbFOdnya
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 61FFF1F000D9;
	Sun, 20 Dec 2026 15:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782107;
	bh=32BiVjrDa1d3BHQmcuGuCQX6Lo8I071mEf44dT0fhMM=;
	h=From:To:Cc:Subject:Date;
	b=LbFOdnya7KDCzB6ix6GQqzbRRg1bc6reY83JrkyR15Xkc3LQtEaCpiIZlTrdKRa16
	 uaBpr8eXBv+eAwofmZY3E1fKEl6OZceYQ68W8MalWLrHmPtQfpTVg5reU/a5yM4/if
	 wm0i9A2ndcErQ9bs6Hr5J5Ah85oN+niiGhIQKMJ35Xxw8qI2UHoPfUHekaqKWQEOTE
	 L7Dgi1dt4Ah15C/W23JI78KE0MLtInIT8lriC3myjIrUuL9wdnslrN55PF1cGc8YWd
	 frRQI4/zGPwScHIG+t7z5ALexDszPvcBqrCPi7vTvmjJ5SMYPQdLZ8fM2R2xrBWrsJ
	 ivQHP/TEQTOnA==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH 0/8] tpm: Refurbish the vTPM proxy driver
Date: Sun, 20 Dec 2026 17:54:49 +0200
Message-ID: <20261220155457.1497298-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

OVERVIEW
========

I ran into long TPM initialization times a few years ago while working
on a RISC-V SoC prototyped on an FPGA [1].

VTPM_PROXY_IOC_NEW_DEV on /dev/vtpmx returns a file descriptor. Userspace
reads TPM commands from it and writes the responses back to it. For each
command issued by tpm_chip_register(), the following can happen:

1. tpm_try_transmit() finds no response and calls tpm_msleep().
2. Userspace writes the response. vtpm_proxy_fops_write() wakes up the
   waiters on proxy_dev->wq but not the task in tpm_msleep().
3. The response sits in proxy_dev->buffer until the next status poll.

With TPM_CHIP_FLAG_SYNC set, vtpm_proxy_tpm_op_send() waits on
proxy_dev->wq. A write() on the same file descriptor wakes it up.

BREAKDOWN
=========

  01    Prevent concurrent updates to proxy_dev->state from losing flags.
  02-04 Allow retries after -EFAULT, honor O_NONBLOCK and fix EPOLLOUT.
  05-06 Cancel pending registration on close and queue vtpm_proxy_work()
        only after copy_to_user() succeeds.
  07    Wait for the response instead of polling the status.
  08    Queue vtpm_proxy_work() on system_dfl_long_wq.

REFERENCES
==========

[1] https://lore.kernel.org/r/ayezc_NFWte7eKo7@kernel.org/

Cc: linux-integrity@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Stefan Berger <stefanb@linux.ibm.com>

Jarkko Sakkinen (8):
  tpm: vtpm_proxy: Use atomic bit operations on proxy_dev->state
  tpm: vtpm_proxy: Allow /dev/vtpmx after -EFAULT
  tpm: vtpm_proxy: Honor O_NONBLOCK in vtpm_proxy_fops_read()
  tpm: vtpm_proxy: Gate EPOLLOUT on STATE_WAIT_RESPONSE_FLAG
  tpm: vtpm_proxy: Cancel proxy_dev->work instead of flushing it
  tpm: vtpm_proxy: Queue proxy_dev->work after copy_to_user()
  tpm: vtpm_proxy: Wait for the response in vtpm_proxy_tpm_op_send()
  tpm: vtpm_proxy: Queue proxy_dev->work on system_dfl_long_wq

 drivers/char/tpm/tpm_vtpm_proxy.c | 290 ++++++++++--------------------
 1 file changed, 97 insertions(+), 193 deletions(-)


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
--
2.47.3

