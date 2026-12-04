Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370475;
	b=1DxCEOKIqactCNQ9S0ffXTuaJJn3oLYSq5ONRtOgXDeqPT+g/5sMZYqEVT5jVrLWoSno
	 5i4zNBrkH/EloimQ1wlHm0OGuf6S0xAx409s/QBVvTrHepKEsTlYZR+7iqofZ2XCn4P6R
	 6eFPbpmIggnVAYzv8dwE2vHQoWGBWS1AyoCdYxpzdh7ABEC3GMsr62YfoNNG3NNqWTIOP
	 im7Y9mqJAFDvA/QtrztmLqye/oNxMFrr9LVzjXohuXvyWbrvl162DVZoUgwMDzApFAa+q
	 e57OrQL/+5FLn33rMP7z3gzHoS8/E9uRbgBrK1oFB4tgveyAP/zlSsi2r90CE8yFWwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370475;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=GAZovZYYz6rAPvnU4GUyZVBqoOvd0zVdBb2vD2g8PE4=;
	b=l2fh4kCcjdLBatBA/dUcXwGIwWYIFrGNHzFnCGDTfY/xG6Eq4rFH2b1KkPfwibuNFyYE
	 bQR0wqlZ3lsDElySVH7zxfNWIkCxiRcqsmbsyoebqxQXknqkdTZ7ajAZe0f04rwpMZ7Z+
	 tx6XqnYli/U+SyXMhFqihLRPZNxlT0stN3b9b0vbPDjFK4nYiiGmtk3Ddp5zg+B7XT/mt
	 gbNJfIXXWWvdxFMZtwDhQQKMQzFSWdpOBhU1Z4KfmdPNvXhEWFSmXRnwy2aaQDvJ8L779
	 54/ZtNLSxnwlScZud3k0YxMiVpIg3UTSZZodvdM8W4ykcPGrLLEOAULGT2Vf8u1+C+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67CE4606A334;
	Fri,  4 Dec 2026 07:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67CE4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.20.42.102])
	by gateway (Coremail) with SMTP id _____8CxvtAicBJrSawlAA--.12321S3;
	Fri, 04 Dec 2026 15:47:46 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJAxlMwfcBJrfGo5AA--.19914S2;
	Fri, 04 Dec 2026 15:47:45 +0800 (CST)
Message-ID: <d57083f5-9171-425b-a2f7-87ae5d28866b@loongson.cn>
Date: Fri, 4 Dec 2026 15:44:53 +0800
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] tpm: loongson: reject an undersized DMA window
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jason Gunthorpe <jgg@ziepe.ca>, linux-integrity@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261202114445.37551-1-fangxy@xiaopeng.com>
 <20261203022357.44242-1-fangxy@xiaopeng.com>
Content-Language: en-US
From: Qunqin Zhao <zhaoqunqin@loongson.cn>
In-Reply-To: <20261203022357.44242-1-fangxy@xiaopeng.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:qMiowJAxlMwfcBJrfGo5AA--.19914S2
X-CM-SenderInfo: 52kd01pxqtx0o6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoW7WrWkKw4DWF4rJr13tw45CFX_yoW8AF1kpF
	ZYk3y8AFWrAr1xKr1Fyr45Aa4Ykrn8X3y7Kay8Ga48Aw1qqrnYqry0qFnI9ry7urs7Jr10
	qrWvqr48uF1qyFcCm3ZEXasCq-sJn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv
	67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41l42xK82IYc2Ij64
	vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8G
	jcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2I
	x0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK
	8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I
	0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jUsqXUUUUU=


在 2026/12/3 10:23, Fang Xieyan 写道:
> Hi Qunqin,
>
> The automated review raised a coupling concern: if TPM_BUFSIZE is ever
> raised above the hardware's per-engine window size (currently 4096 for
> dmam_size = 64 KiB / 16), the probe check would reject working hardware.
>
> Two possible directions:
>
> A) Keep the probe-time rejection as-is (v3).  Simple, and correct as
>    long as buffer_size >= TPM_BUFSIZE holds on all supported platforms.

As commit 1e41cfc5549c notes: TPM_BUFSIZE may need to be increased 

again in the future, which may create compatibility issues with firmware. 

Let's go with the approach below.

> B) Move the buffer_size bound to recv-time instead, so the driver
>    adapts to whatever window the firmware provides without coupling
>    to TPM_BUFSIZE:
>
>      if (data_len > tpm_engine->buffer_size)
>          return -EIO;

Furthermore, I propose passing `buffer_size` into the hardware to avoid 

this situation and make returning `-EIO` justified. as follows:

@@ -12,7 +12,8 @@ struct tpm_loongson_cmd {
        u32 cmd_id;
        u32 data_off;
        u32 data_len;
-       u32 pad[5];
+       u32 buffer_size;
+       u32 pad[4];
 };

 static int tpm_loongson_recv(struct tpm_chip *chip, u8 *buf, size_t count)
@@ -61,6 +62,7 @@ static int tpm_loongson_probe(struct platform_device *pdev)
        cmd = tpm_engine->command;
        cmd->cmd_id = SE_CMD_TPM;
        cmd->data_off = tpm_engine->buffer_off;
+       cmd->buffer_size = tpm_engine->buffer_size;

        chip = tpmm_chip_alloc(dev, &tpm_loongson_ops);
        if (IS_ERR(chip))


Qunqin,

Thanks.

>
>    Probe stays unconditional.
>
> Do you have a preference?  Happy to send v4 either way.

