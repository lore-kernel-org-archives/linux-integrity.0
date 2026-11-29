Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953811;
	b=H73DwLKrSyPimsViEgI0gGwj41T9gxvIzbswgs7CGM4tS+JrVfYxgHKQu4Uouh1aQGBj
	 y1N7NjurojVT2S6hDra/gciI2J1uSapkCbP7z8i+VmCeZmFPtwD7M3CHaePvbk5Lts2nW
	 T+oqrVP34JHxk7kv0CGA6Erv9sQVCf09nCmv+nJpAoQl1JEMHCqp0q5ep50Rkrzf+fCwv
	 NcmZPpH7HZNOkRWWb6kMg4msWcNytuqcXpJgRp5Tm9iCnu7t9uVNJLSJjOQobSJiheCb0
	 cdj8aUsNf2SoH7cdg3T5SBd5j3DUODNZyOEhkK9zwOl3WpXuGynVQFwu8WrCHUyGqWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953811;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVaMnpl4lfRPwh9BOeDsZyn2g+hOJLEchjjG0eQO5SA=;
	b=DNCE6cZazjSQARbcu2J/RPMCIhsOalLWUoFl6eYtrPKzBTADA53A/pHtn8FacfZ6lidw
	 GDVTlyM/X54iv13meWX4E/i+YmL8ZUTNM3ip+xJX1SM1bDEIYHhHczU7AJDA31NlVzoqJ
	 yNukxAn2KJkx90vY5aQrloKYeKxzKG14FOklbLB5lmJjB42kfU1mcmzflnJojH1hMl859
	 lD3qon7h9VRumjuqZitlgTYW+Z8RlUWCqbieYSuxc6vg0wGmEFvqRVmdXjP6b7mSeDcmP
	 s/ObZJY1/IMMWp+HNCqb+ZKKG6X+n7NfI3QWiexynH6qrE2/41fyONy8TGs8jdkjXVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=pqjomCVP;
	arc=none smtp.remote-ip=115.124.28.193
Received: from out28-193.mail.aliyun.com (out28-193.mail.aliyun.com [115.124.28.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC6B606A31C;
	Sun, 29 Nov 2026 12:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BC6B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=pqjomCVP
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1795953800; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=uVaMnpl4lfRPwh9BOeDsZyn2g+hOJLEchjjG0eQO5SA=;
	b=pqjomCVP/orbt7musuySzVG3JSmWf42Gl5cUEcx3S6GXW2s/+B8WKVllqR/9dnfUpRCq2vbYbqrCZ/SLSR4ThVVhlT78qjN4aR4HqCcDlDftZ+rCI68vLoLQHs83U4HRuzQtnnsz64Q1rKK2dprAGfvkQIWgs3fk0gP/MHKPw6s=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04459845|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0155881-0.00125751-0.983154;FP=9576168791702326968|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kCYajb2_1795953798;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kCYajb2_1795953798 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 29 Nov 2026 20:03:19 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] tpm: infineon: validate the received packet length
Date: Sun, 29 Nov 2026 20:03:15 +0800
Message-ID: <20261129120315.83926-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

tpm_inf_recv() takes the packet length from the four-byte Infineon
transport header and uses it as the bound of both the receive loop
that fills the caller's buffer from the FIFO and the copy loop that
moves the payload to the start of the buffer, stripping the six-byte
data header.  Neither loop is bounded by the caller-supplied count,
and a length below six is also accepted.

A device that reports a size larger than count writes FIFO bytes
past the end of the response buffer during the receive loop, and
the copy loop reads past the buffer even when size fits because
it dereferences buf[i + 6] for every i < size.  A size below six
underflows the u32 accumulator at "size - 6" and returns a
nonsensical length.

Reject a packet whose size is smaller than the six-byte data
header or larger than the caller's buffer, and bound the copy
loop by size - 6 so it only moves the payload returned to the
caller.

Fixes: ebb81fdb3dd0 ("[PATCH] tpm: Support for Infineon TPM")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---

Base: mainline d998a300b881.  drivers/char/tpm/tpm_infineon.c
receive path unchanged since Fixes:; no upstream fix for this sink
has been merged.

Boundary analysis with the fix (6 <= size <= count):
 - receive loop writes buf[0..size-1]         (<= count)
 - copy loop reads buf[6..size-1], writes
   buf[0..size-7]                             (in-bounds)
 - return value is size - 6                   (>= 0)
size < 6 and size > count both return -EIO.  Previously size >
count OOB-wrote attacker-controlled FIFO bytes past the response
buffer, and size < 6 underflowed the u32 accumulator.

Testing: no QEMU model of the parallel Infineon TPM 1.2, so a
DEBUG-ONLY hook was added to tpm_infineon.c to feed canned FIFO
bytes into tpm_inf_recv() from a late_initcall.  Built with
CONFIG_KASAN=y CONFIG_TCG_INFINEON=y; the response buffer is a
plain kmalloc so KASAN tracks its slab redzone.

baseline (d998a300b881 + hook, fix reverted):
  size=512 count=128 -> BUG: KASAN: slab-out-of-bounds, Write of
    size 1 in tpm_inf_recv, "0 bytes to the right of allocated
    128-byte region [ff110000042fe700, ff110000042fe780)";
    returns 506.
  size=3   count=128 -> returns -3 (u32 underflow of size - 6).
  size=128 count=128 -> returns 122.
  size=100 count=128 -> returns 94.

patched (d998a300b881 + fix + hook):
  size=512 count=128 -> returns -EIO, no splat.
  size=3   count=128 -> returns -EIO.
  size=128 count=128 -> returns 122 (unchanged).
  size=100 count=128 -> returns 94  (unchanged).
 drivers/char/tpm/tpm_infineon.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/char/tpm/tpm_infineon.c b/drivers/char/tpm/tpm_infineon.c
index 7638b65b851b..cd873b3a1243 100644
--- a/drivers/char/tpm/tpm_infineon.c
+++ b/drivers/char/tpm/tpm_infineon.c
@@ -268,6 +268,9 @@ static int tpm_inf_recv(struct tpm_chip *chip, u8 * buf, size_t count)
 		/* size of the data received */
 		size = ((buf[2] << 8) | buf[3]);
 
+		if (size < 6 || size > count)
+			return -EIO;
+
 		for (i = 0; i < size; i++) {
 			wait(chip, STAT_RDA);
 			buf[i] = tpm_data_in(RDFIFO);
@@ -278,7 +281,7 @@ static int tpm_inf_recv(struct tpm_chip *chip, u8 * buf, size_t count)
 			return -EIO;
 		}
 
-		for (i = 0; i < size; i++)
+		for (i = 0; i < size - 6; i++)
 			buf[i] = buf[i + 6];
 
 		size = size - 6;
-- 
2.50.1

