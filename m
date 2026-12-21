Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837723;
	b=UQUlXvLRvZ0RnlIV+YnhkAn9P9kUJypvDWGAn9GVsporbDMTze5J1VJLdAkD4In9kPf1
	 NSDV2+BBz0Gd2acEi/DtzuJxVnpAL2YDDSOKVpvl+87Jr0oijh5Ae85KbTU/qvfzjsexL
	 wimIeGiq0CIaBOTo2y0jalcekuuEKYgS6f58sEpr1UjaSIGKc08Hf65bLRhixUqG8oP55
	 3MB3CVLZUau/hFroXJkGE1jCcLpjFh7IL/o9JYbpGvLiC4a5+VBoAFuDbU0gXSX1qaVfP
	 dV3cAQyLssxLpNr7v/90gk0mlM8qFF62ZBP0tDtTOKyMhxGQV/iwo/640k2hOt+ia9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837723;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=7v8r3cbkYw2Ft5oHurmr8wU8vWBV0uHzjTSDrwgGcyY=;
	b=E/k7+J+2MnyFXAowVUgiwWnD7LKGpYnwK2ImPkpXDtuGBjIzU/vaBLKRJvqPT7k7P+9M
	 vVu4vVFDwnxB2ba1lnp6iB/E29ebY39PsiobGzoxKppxh0zSLn9CIK5Ii3IQEASnW2j+m
	 3ZLbq3BLC0N8Pa2cyzxAskRWjhhILwMB3Xok93PBQSDumUL0GfMkkZ2T2YngzHycn73+q
	 5zupPYNTjut8CUgUTz0nayHdHYfxiNTsMwF3icljbGAJmcjhK7nJ4O6A4Of3hxEZkV72v
	 2TKrXpDoy32wcFSdpf5EdFY5zRd55g+pOJ/5Z4boXvmlDuFD1Oupy3OP0KY0IBG01iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDDE606A333
	for <linux-integrity@vger.kernel.org>; Mon, 21 Dec 2026 07:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEDDE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABHmGOD0yhreYOPAA--.14010S7;
	Mon, 21 Dec 2026 15:21:52 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Jarkko Sakkinen <jarkko@kernel.org>, Peter Huewe <peterhuewe@gmx.de>
Cc: linux-integrity@vger.kernel.org
Subject: [BUG] tpm/st33zp24: SPI DMA tx_buf/rx_buf share cachelines with
 adjacent struct fields
Date: Mon, 21 Dec 2026 07:21:39 -0000
Message-ID: <179783769962.7822.4380527360837774383@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowABHmGOD0yhreYOPAA--.14010S7
X-Coremail-Antispam: 1UD129KBjvJXoW7Ar43XFW7Aw18tFy5AryDGFg_yoW8Wr1xpa
	yqkFWqkFWDXrykZr17Kr17urWYgan5W347K3ykt34YyF4jvr93uas09FW7ZrW7Gr9akayU
	WFW7K347u3Wvyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPvb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Jrv_JF4l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_Jryl
	Yx0Ex4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2
	xSY4AK67AK6r4xMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E
	5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXV
	WUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY
	1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI
	0_Cr0_Gr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
	vjxUqaL9DUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Annotate `tx_buf` and `rx_buf` (and trailing non-DMA fields) with `__aligned(ARCH_DMA_MINALIGN)` / `____cacheline_aligned` (with appropriate header include) or allocate separate DMA-safe buffers so `DMA_TO_DEVICE` and `DMA_FROM_DEVICE` mappings do not share cachelines with each other or `spi_device`/`latency`.

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/char/tpm/st33zp24/spi.c:57`

```c
				  MAX_SPI_LATENCY)


struct st33zp24_spi_phy {
	struct spi_device *spi_device;

	u8 tx_buf[ST33ZP24_SPI_BUFFER_SIZE];
	u8 rx_buf[ST33ZP24_SPI_BUFFER_SIZE];

	int latency;
};

static int st33zp24_status_to_errno(u8 code)
```

Analysis:
SPI DMA buffer cacheline-sharing defect in `drivers/char/tpm/st33zp24/spi.c:57` (`struct st33zp24_spi_phy`).

Verification:
LP64 struct offset verification (`gcc -O2`) on representative layouts confirms DMA buffers share the same 64-byte cacheline with each other and adjacent driver state (`tle62x0_state`: `nr_gpio=40, tx_buff=48, rx_buff=52`; `snd_at73c213`: `wbuffer=64, rbuffer=66, lock=88`). Full kernel driver builds were not run.

Note: Verified struct layout still lacks cacheline/DMA alignment on `torvalds/linux` master. Because SPI DMA buffer isolation changes struct layout and requires Kbuild/driver-owner confirmation (no full kernel build or hardware test was run locally), this is reported as a bug report rather than an untested patch.

--
wangyang
wangyang25@otcaix.iscas.ac.cn

