Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894239;
	b=1TJA4+l2muL/vzNyEXrJDcg+aFBgwvjDNrdlI19T7T/yQLMVkgCOC7T+K0q0FBFhD65w
	 Cb2hHAYAO1xXwEZqVlUXGQt9Eok5pC66cxgwPIPVuoCUCl7Rm23C4sWik1THQUX7xPqk5
	 6RcmppvAg1d+PDb+QAdA5gYS8bK0omWYVFDycxR3oZWe8vNitzNMng0O/0SQZi/IfjUoO
	 K4NiwvJG3+0nT0uECqhk/cG8f6kjTN0yAd/gj5gKNH3x87Xxy66ML30O4EVt6InGJRe3G
	 +E3chkJnzAfJ8wOdhJE2oTtdDjEMprrOYftyNeIsf3gKXjPn165lb7UhF/mO1tf4KZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rjjTV1zmgdDyFzlZOnIKWYEmh/d+ny8r/5qQ6XvcSdw=;
	b=EB8GrWT37eBoXgm21Mk6Auff5shS3Z2aY+hQbJ2ni2/WKCpxDgYQkK2oIuM5xXGsMwTq
	 XikByz1VurpmlvRg4I0K5dKZUF0oU3Sh3ZMCYnyJ0KJZfGW2GjVqKIdU72ript3+31fYm
	 PyAGW6AVo6OzeB97UUlbWlXE5hyQcFFpqeG6wAyLBFNLbo6bX8rMOghq4VoNTBFfs7h9n
	 Q0WZSGz0vA8qmBTPL0N7/HR06pD2OAtSsxi2o28/G9J5Mryt69gT1/wtG4e4e9vwcFxxN
	 7lMSxVWrNPFk0KIPm+FlB3keY420xNVfYDL0RjGxTHBYkncd0mMRCneymR4ITbWn6XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sil0z/t3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 41D57606A31F;
	Sat,  2 Jan 2027 12:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sil0z/t3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 58D671F000C4;
	Sat,  2 Jan 2027 12:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894238;
	bh=rjjTV1zmgdDyFzlZOnIKWYEmh/d+ny8r/5qQ6XvcSdw=;
	h=From:To:Cc:Subject:Date;
	b=Sil0z/t3UCf4DAStMz3m47jWKDzkAyf5O4z12070QUSgTeh9LaEdLlH69fGysvCGc
	 mcrQfvBjVo49sLf8jRHTun37j+KZwbUvB8H0M534Xpx+kT/ehM96c4+bfsH9OcagRL
	 oJ0s1u5YtKCcyo5wJMiuDN9oPqiLfiqJdb2ch19PuwEgLxz/l9ZvPQ/9eQ5MmAJu5D
	 KAD8mlTMmG18BLSj4CJ2ydiULRQP9rHCxgJSfN0XT3A/bhb387d94WlaB6dC+0HpXO
	 E7glBeWw50ZlCFrMeByjGYL8zP20W6ORvNhbGg2y/LqtH7UBp3s8c82xkmMKgesHGG
	 +RtZGK21Z4nDQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v6 00/10] tpm: vtpm_proxy: vTPM proxy driver refurbishment
Date: Sat,  2 Jan 2027 14:50:17 +0200
Message-ID: <20270102125027.2306243-1-jarkko@kernel.org>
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

The vTPM proxy driver is used in SoC development on FPGA prototypes [1],
but it has two problems there:

1. TPM initialization is slow because the driver polls for responses. I
   ran into this a few years ago while working on a RISC-V SoC.
2. The emulator cannot be deployed at boot time. It is started from
   userspace, which is too late for IMA.

On a RISC-V SoC in the FPGA pre-production phase, a TPM can sometimes run
in machine mode, hosted by OpenSBI. The firmware then uses the Physical
Memory Protection (PMP) registers to keep the kernel from accessing the
TPM's private memory.

BREAKDOWN
=========

  01    Use atomic bit operations on proxy_dev->state.
  02-04 Allow retries after -EFAULT, honor O_NONBLOCK in read() and
        report EPOLLOUT only while waiting for a response.
  05-06 Cancel pending proxy_dev->work on close and queue it only after
        copy_to_user() succeeds in vtpmx_ioc_new_dev().
  07    Wait for a response on proxy_dev->wq instead of polling.
  08-10 Register tpm0 before ima_init() on x86-64 (RFC).

REFERENCES
==========

[1] https://lore.kernel.org/r/ayezc_NFWte7eKo7@kernel.org/

CHANGES
=======

v6:
- Refer to [vtpms] instead of /dev/vtpmx in the subject and message of
  patch 02. /dev/vtpmx does not implement read() and write().
- Reserve the emulator's pages right after e820__memblock_setup(). v5
  reserved them in efi_init(), before the E820 table was trimmed and .brk
  reserved. If mtrr_trim_uncached_memory() dropped the pages from the
  direct map, the driver would take a page fault.
- Refuse a table below 1 MiB. v5 released such pages to the page
  allocator, although the kernel keeps that range reserved.

v5:
- Use the vtpm_proxy name throughout patches 08-10. Rename
  LINUX_EFI_VTPM_GUID to LINUX_EFI_VTPM_PROXY_GUID without changing the
  GUID itself. Rename /vtpm on the emulator's ramfs to /vtpm_proxy.
- Accept vtpm_proxy_elf= when the firmware does not support Secure Boot.
  v4 stopped the boot if the SecureBoot variable did not exist.
- Use the last vtpm_proxy_elf= option if it is repeated, so that the boot
  loader can override CONFIG_CMDLINE. v4 stopped the boot.
- Do not use the emulator when AMD SME is active. The EFI stub writes it
  to memory before encryption is enabled, so the kernel would read
  garbage.
- Release the server file with __fput_sync(). In v4, if the emulator
  exited right after registration, tpm0 stayed registered and IMA waited
  for up to two command timeouts of 120 seconds each.
- Mount the emulator's root without SB_KERNMOUNT so that Landlock accepts
  rules on it.
- Set the mode of /dev/null to 0666, as init_mknod() applies the umask.
- Add vtpm_proxy_elf= to kernel-parameters.txt and document that the
  emulator runs as UID 0 without capabilities.

v4:
- Drop v3 patch 08. Using WQ_UNBOUND for tpm-vtpm did not reduce the
  median time to start eight vTPMs concurrently.
- Add RFC patches 08-10 to test IMA with a vTPM before mounting the
  root device.

v3:
- Retain the dedicated tpm-vtpm workqueue. Registrations waiting for
  userspace could exhaust the active slots on system_dfl_long_wq and
  stall unrelated work. Use alloc_workqueue() with WQ_UNBOUND so that
  registrations queued on the same CPU can run concurrently.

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

[v5] https://lore.kernel.org/r/20270102101627.2103016-1-jarkko@kernel.org/
[v4] https://lore.kernel.org/r/20261224122500.2024904-1-jarkko@kernel.org/
[v3] https://lore.kernel.org/r/20261220174406.2545901-1-jarkko@kernel.org/
[v2] https://lore.kernel.org/r/20261220164551.1836126-1-jarkko@kernel.org/
[v1] https://lore.kernel.org/r/20261220155457.1497298-1-jarkko@kernel.org/

Cc: linux-doc@vger.kernel.org
Cc: linux-efi@vger.kernel.org
Cc: linux-hardening@vger.kernel.org
Cc: linux-integrity@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-riscv@lists.infradead.org
Cc: x86@kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>
Cc: David Howells <dhowells@redhat.com>
Cc: Eric Biggers <ebiggers@kernel.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: James Morris <jmorris@namei.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Mimi Zohar <zohar@linux.ibm.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Stefan Berger <stefanb@linux.ibm.com>

Jarkko Sakkinen (10):
  tpm: vtpm_proxy: Use atomic bit operations on proxy_dev->state
  tpm: vtpm_proxy: Allow retrying [vtpms] I/O after -EFAULT
  tpm: vtpm_proxy: Honor O_NONBLOCK in vtpm_proxy_fops_read()
  tpm: vtpm_proxy: Gate EPOLLOUT on STATE_WAIT_RESPONSE_FLAG
  tpm: vtpm_proxy: Cancel proxy_dev->work instead of flushing it
  tpm: vtpm_proxy: Queue proxy_dev->work after copy_to_user()
  tpm: vtpm_proxy: Wait for the response in vtpm_proxy_tpm_op_send()
  efi/libstub: Install the LINUX_EFI_VTPM_PROXY_GUID configuration table
  x86/efi: Reserve the pages allocated by efi_vtpm_proxy_load()
  tpm: vtpm_proxy: Register tpm0 synchronously in vtpm_module_init()

 Documentation/admin-guide/efi-stub.rst        |  31 +-
 .../admin-guide/kernel-parameters.txt         |   9 +
 arch/x86/include/asm/efi.h                    |   6 +
 arch/x86/kernel/setup.c                       |   1 +
 arch/x86/platform/efi/efi.c                   |  96 ++++
 drivers/char/tpm/Kconfig                      |  14 +
 drivers/char/tpm/tpm_vtpm_proxy.c             | 422 +++++++++++-------
 .../firmware/efi/libstub/efi-stub-helper.c    |  15 +
 drivers/firmware/efi/libstub/efistub.h        |   8 +
 drivers/firmware/efi/libstub/file.c           |  80 +++-
 drivers/firmware/efi/libstub/x86-stub.c       |  16 +
 include/linux/efi.h                           |  16 +
 12 files changed, 543 insertions(+), 171 deletions(-)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.47.3

