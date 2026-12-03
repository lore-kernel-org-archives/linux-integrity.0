Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264653;
	b=k2UlXgF1CVIz9zLTILBppEnO7TlBwJ8hsjdkrLWBPZ6Fqp4NhKvlcuV7f8duY7XWLhmF
	 8ot39xreiAMkRKiELpWiNjbH4WpiDaO5iQ7LWsr9wUgqmzWyDSHPuW2uAB+sa2XGRU5CW
	 SRAj4aYRzZxH9lr3NMHuYYGXiZmr6zUKgFbjTqD7lWlmZM6Eh6Wechry1naPUNXzF/6eC
	 G4Aetz49cYLafEoWfrjhPkftMXJ5/mkNWF9rUz2H6cSlQ5Wp0MDVgCDe5T226fhbRwkEa
	 ghFcWj8DD2Jy32gNrSCupsoyVACQ/B5pSt1LPv8Fs17y9ZpKctz8Olfzp4d02B6jc+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264653;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OsLjIUBTEQId1z1VbG8hrvecBq17QVkFog5dVZ+aSV0=;
	b=FkK+gwxI/eOw7rVQrrEJQ/R4q0Mdavq873uTxVH24gn16VvG/iM02YII82k5QS2ilm4b
	 DTPEABu0xwSN5crrMaUfmt85aaaGqScyHw8PppL2pXuTUJxGWjXyHB8FYf/HQYAUiwOnn
	 oCBOwnSRBSgaj7kATHHXSKQU7rfy5TdqTANP39P8x42LKONEJ3Ia6YEmGUvWcdzWJAVVg
	 3a6kI6JJ1ga1/EwBEJ0KUFKDJ7y73AA/ohOpbquhnGAtoJaGrJszU0GLpcARz3lkponJn
	 bNd7CuLFHX26SRAtezofbrMeBdUO437jJPfD0Lhn8pLrVmSaawAHh4HHUQxIK+RfToA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="ZFf/Sn4m";
	arc=none smtp.remote-ip=115.124.28.98
Received: from out28-98.mail.aliyun.com (out28-98.mail.aliyun.com [115.124.28.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5C9606A32C;
	Thu,  3 Dec 2026 02:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5C9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ZFf/Sn4m
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796264643; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=OsLjIUBTEQId1z1VbG8hrvecBq17QVkFog5dVZ+aSV0=;
	b=ZFf/Sn4mK1tw/RRKj35tMPZd6ddZsj90iKoostaUP92f46e+BL+0BLg0l1KuxGodPv9hKedl2IUjGA2FTO30/BMfCfsiGpfitIqpDxxlvqIQyA6trC3pvGilfTJXSom7ZDlY4U7szAexGEnsDocjH7nhXlutCmkNKt7xDo/2jiA=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2851815|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.190145-0.00215066-0.807704;FP=8845322269438324894|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kFNO6oc_1796264641;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kFNO6oc_1796264641 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 10:24:02 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Qunqin Zhao <zhaoqunqin@loongson.cn>
Cc: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] tpm: loongson: reject an undersized DMA window
Date: Thu,  3 Dec 2026 10:23:57 +0800
Message-ID: <20261203022357.44242-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202114445.37551-1-fangxy@xiaopeng.com>
References: <20261202114445.37551-1-fangxy@xiaopeng.com>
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

Hi Qunqin,

The automated review raised a coupling concern: if TPM_BUFSIZE is ever
raised above the hardware's per-engine window size (currently 4096 for
dmam_size = 64 KiB / 16), the probe check would reject working hardware.

Two possible directions:

A) Keep the probe-time rejection as-is (v3).  Simple, and correct as
   long as buffer_size >= TPM_BUFSIZE holds on all supported platforms.

B) Move the buffer_size bound to recv-time instead, so the driver
   adapts to whatever window the firmware provides without coupling
   to TPM_BUFSIZE:

     if (data_len > tpm_engine->buffer_size)
         return -EIO;

   Probe stays unconditional.

Do you have a preference?  Happy to send v4 either way.
