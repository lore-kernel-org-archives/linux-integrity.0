Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797788668;
	b=S5oq2IlrdRL7OxEnAn7zSj+wNrWOHXr4mTfR7V43x7EJazUkPTwpuhxmOtxYFeB8tmdA
	 dTPm9tpDkcLo727uTZJ+sD5E9LGUZA7gZ4/FqKxNZSJS0n2BwkERxeZHLov0IWpw3Q38f
	 /QIJNX03WKrdtFUMfn9ioHkrxbFUFnZSGxOE6r/9hatd4pTlbBLnB5Gq9aA9CTxhQm+Px
	 uU52fhG6i5LhjoY7eZIPEGFNRxnN1ePwN73PDPlNu0fzf6GWrNqTe4AKqkfLi/ARWnzDF
	 2KNL1ImqO/e/zDM0YJV+FsYFlGBxtE4YOQN8HgPpaML+8Hhz3yr2zPTEc3BJgzy64+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797788668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RudBbGM+tVbS8zAhlmFD+tQ8S0EDdn84zyFAOlRRzA8=;
	b=0LS9V/En9L3c7m1O9fv7PeVEDnVB9seS3bbH2tgciWSg0EpKxeZ8745Ddp004XM0Zcj6
	 tV4vZ0xViW+SeFWhevr7cTJpF2w49pTdOR0NpajvmXeGkVZb70aEkuJEvCrIs3UO08gaZ
	 Aflatzd3PIZJC3blvEo7Hj9zXgM9t68JxhXQL1VaGBMxLHTjAceLwM/5eiGRgukG/OTj0
	 atRwoRP0ueG9Qiz4EOB9h1fQknSXTo9lIhA+fZpyhdmZN2P1fUB9/74mG7Reun53q4xs1
	 ln18D0DbtHcrJcZApROPrnvjVjek4dLUFwr9WU3lL1Kaz6QSu6FdbUA1DMh1fNvqbsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dt4L3Isp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7FBE3606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 17:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dt4L3Isp
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 84CD31F000D9;
	Sun, 20 Dec 2026 17:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797788668;
	bh=RudBbGM+tVbS8zAhlmFD+tQ8S0EDdn84zyFAOlRRzA8=;
	h=From:To:Cc:Subject:Date;
	b=Dt4L3IspLN3TNH+1ro/VfpEHpyB3iY4ZjXVVWbQYKgdFDAd7Wq107u/XN8o4kLgD8
	 hO2cr1UbWqK+TugGOv78mJ+1FeU/GfX1CE8u+Y4w0mwbr7dYFGMmhwLiyK/C/HRvh8
	 0gP/8CPYwKrhk5jlF4irARb6oW52vgJt8Um1Ht5nY2p2ojiZXJV2QOkxRN8Yjrjory
	 qCshPp3PQ424k5aG4YBL9IPLppHd9/qhRGD9mnFo6PTHQOMIvFyD8kUtjU7FoaANgb
	 Z3sD/NoElKV6cKQuFGJMZGZUdxioqvQyFu5xKAVp7ERhM1v0+WKOabwwcZ7aF5+3HZ
	 uKVe0sTSgMELw==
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
Subject: [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
Date: Sun, 20 Dec 2026 19:43:58 +0200
Message-ID: <20261220174406.2545901-1-jarkko@kernel.org>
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
  08    Queue vtpm_proxy_work() on a dedicated unbound workqueue.

TESTING
=======

Tested TPM 1.2 and TPM 2.0 with swtpm under QEMU/KVM with one and four
vCPUs. Userspace could read the first command for a second vTPM before
responding to the first vTPM. Workqueue tracing confirmed that the driver
queued vtpm_proxy_work() on tpm-vtpm rather than events_dfl_long.

REFERENCES
==========

[1] https://lore.kernel.org/r/ayezc_NFWte7eKo7@kernel.org/

CHANGES
=======

v3:
- Retain the dedicated tpm-vtpm workqueue. As Sashiko pointed out,
  registrations waiting for userspace could exhaust the active slots on
  system_dfl_long_wq and stall unrelated work. Use alloc_workqueue()
  with WQ_UNBOUND so that registrations queued on the same CPU can run
  concurrently.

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

[v2] https://lore.kernel.org/r/20261220164551.1836126-1-jarkko@kernel.org/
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
  tpm: vtpm_proxy: Queue proxy_dev->work on a dedicated unbound
    workqueue

 drivers/char/tpm/tpm_vtpm_proxy.c | 270 +++++++++++-------------------
 1 file changed, 101 insertions(+), 169 deletions(-)


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
--
2.47.3

