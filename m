Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785195;
	b=MwFoMviCsplNZbVZwm6XWtQyewt0iPfVhmmyXjwTHZHJStCpp69dTQysD/ZkSQkyrVcg
	 MaL0U9mXJ6GaDqSOkW0OX62MPeVIalV6o0hvI+HeqD9fftqqF50GFCgKKrmAFjXhqP7Zx
	 Ju1O7bVHEb9AuM19EIWoCCU44JYtRGfuVWOtmjWFqFSMYMsWVCiqeyUBPshEa5foEzNB/
	 srVbt9v9ZhheADbHNWShfNoYJvBkvxtfWnJx+xS2QuYYyUkAbNQXO7CFZk3P5I4ryrzXE
	 aBd9ZRR+j0RCbu0LzCIHTvVt/gkxZJ4ZSPntaCIGKDN9G3uxEYXlooDMlw9N9dYMlyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785195;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Un4PB/w2Dcgidhmn/JBFUFk7hrq/YpMsVLB8FttdA8c=;
	b=igZMIu1d9+7dYmff70C/OgG+fHhV5FT7XmeYLRa21tJH8pIq7H5j6HINf13AkmuHyYT1
	 Hy2ziqZz2CU9DEUJJICRUKBWBEWVb0YO+SjETj/YMQ0ssubw6KwugZ2O3aQlM7YKcdftt
	 F4XyZnSZsIXJJTt4TlGb6OkLDTPjffr3QbInUXYOhhRO/SNWsoAGt73Jhb+cfXdvzB57m
	 5PI/vctYNOUvrxLPtKODeAyI8HISjPgoZ3v6HWFe9wDG+uKcYsEH1NZJNdJwzzA3dArUW
	 9cEkdCICOJAzI3AYfKwTPD6g+3Km4Ap5Fubh3bQADsRgZXn0Mhu1DrUNvO06BQ8/5ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFgPs4DG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 572F0606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 16:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFgPs4DG
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 960571F000D9;
	Sun, 20 Dec 2026 16:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797785195;
	bh=Un4PB/w2Dcgidhmn/JBFUFk7hrq/YpMsVLB8FttdA8c=;
	h=From:To:Cc:Subject:Date;
	b=kFgPs4DGo7IRY+oG3gZ33gLtpeZW0eN80Sb3Atw9HQnww0jjhx/bX/84Ihrekk8lt
	 FYFZKauN/AecahA+bUILn3lyO4870A4WXC75kL3pt64UyqYNcvRqzHSSTP5PHD4l+X
	 7F0eh1umBDiNnIN491w6iFgk7IubVNNuQyw5UAYF3xiwYKvUJD5zWdP/TYEaekZSKE
	 cfDutwSfCRB5waUQJoFvzSXi1EnIWNf9rtQ+Mk7EQwqstuabddmZ8MZTjzbR6DyT1G
	 5ncbF8OD1KdjDY/g981cG7pbuWMtvX3FPbm3hCgtXvW0AlJPDSxdKXeeoE4NMo8A9v
	 9bBbX9C+GCJTw==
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
Subject: [PATCH v2 0/8] tpm: Refurbish the vTPM proxy driver
Date: Sun, 20 Dec 2026 18:45:42 +0200
Message-ID: <20261220164551.1836126-1-jarkko@kernel.org>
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

CHANGES
=======

v2:
- Report EPOLLWRNORM alongside EPOLLOUT and wake pollers waiting only
  for POLLWRNORM when read() consumes a request.
- Return EPOLLERR alongside EPOLLHUP so that select() with only writefds
  set does not block indefinitely if tpm_chip_register() fails.
- Use wait_event_idle_timeout() so that khungtaskd does not report the
  sender as hung while waiting for a response. TPM2_CreatePrimary can
  take up to 300 seconds.

VERSIONS
========

[v1] https://lore.kernel.org/r/20261220155457.1497298-1-jarkko@kernel.org/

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

