Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395990;
	b=ZNQD19loNlF8i0IQGsEz7fMetHuEGfdaJz/8iVuInk8Fi2FMC03gXAhrUh9+Sb1n6cns
	 IDARiDzy3Prs4JZVvjg1Crqwzd4a8Tk4iwxFw9L5Ic59JhJ6kpuE/fx9IxKLHiTiK5MMk
	 vcRISHdnw9yDu4mrgWhikFMknw3I80iFQBABw9BQb1dCxQgjJpo89SqkVQqCq4gaG/aaS
	 ksNZr2W2NWpN2zJkEhkt6CCIcL1Nl60156/AI7Pxue1cWFpxqrR9oDfbGVV6pG0NNDC0c
	 YWlQo41pbgtqH8Sej04ybQAcZv0lGchs/leX2SYNsp4edN6quK4oxUo/LbNva1sa+rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395990;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=kH/dbWCrakeqVX06xJBhPg5IpeQUUYoGGzxay+EdEcM=;
	b=eiKIFJRiq2LIH28mcGDXu3yYpX1iFvecaYM5mBfsRdwECVmICrGEd4/aEc+B4P9L3NI0
	 IVgSfwMm1I1giToeMoTv7xuN7K/M6AdzHLckHLSPE1a703Ptf2T9GM64L5o37FcEeXFud
	 BE8Xgub5adcZG7x0iqajEWcUiMUPpgfcKL25bkMngdcHVhNvMRlDjXXsQ5PcXXBHAwHz7
	 6awPGdddWeIAlCCLrZgRg9F3xBGpSPTsyuh+nHxeUs0pXtFHIuOaDHky+/aNKG+vg3woo
	 e6rGFj9lvDmLZU7+n/2OmTI8SEg0cCW09A/w+vcuEjcKKBifNKUlnObV2VE9uipWgXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lzk9ytYW;
	arc=none smtp.remote-ip=95.215.58.127
Received: from mta1.migadu.com (out-127.mta1.migadu.com [95.215.58.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2F2606A33F
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 14:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD2F2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lzk9ytYW
X-Envelope-To: linux-integrity@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MIG8YcjHCLQBuk6VgecKKkBaIQEm9/HcxTp6w6RNq5g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796395988; v=1; x=1797000788;
 b=lzk9ytYWmYDoIyg+FEoDcKG6hSNhb7kGYabsxIHmnxT+y1aFiL/Fqq+Fv7wPVkV/iHoz3PQV
 xtHh+64Yy/a313oveUyKPdpLSI2qnx+72i+8LbiuKIZ8yJZuhd51TP9RD8AcEFZwj/lEcMJGpYp
 ayfm1jq+7CLtQTY/8WW4T9dc=
X-Envelope-To: linux-integrity@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 369927dc8ea3368c;
	Fri, 04 Dec 2026 14:53:07 +0000
X-Mizu-Trace-ID: 369927dc8ea3368c
X-Migadu-Flow: FLOW_OUT
Message-ID: <70a1e05f-af45-46d0-ad03-8592e0ca0342@linux.dev>
Date: Fri, 4 Dec 2026 20:22:52 +0530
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
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
To: Andy Shevchenko <andriy.shevchenko@intel.com>,
 Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: Ihor Odainyi <pv4k@odayny.com>, Antoine Sidem <sidemantoine@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Len Brown <lenb@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Sven Peter <sven@kernel.org>,
 Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
 Guenter Roeck <linux@roeck-us.net>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Sebastian Reichel <sre@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>,
 Jarkko Sakkinen <jarkko@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
 Roberto Sassu <roberto.sassu@huawei.com>,
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
 Eric Snowberg <eric.snowberg@oracle.com>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
 linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-acpi@vger.kernel.org, linux-gpio@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-hwmon@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev,
 platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-watchdog@vger.kernel.org,
 linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
 linux-security-module@vger.kernel.org,
 Linus Torvalds <torvalds@linux-foundation.org>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-3-atharvatiwarilinuxdev@gmail.com>
 <axLL5X8wA-DULZgY@ashevche-desk.local>
Content-Language: en-US
From: Aditya Garg <aditya.garg@linux.dev>
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 04-Dec-26 07:49 PM, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 08:12:42AM -0500, Atharva Tiwari wrote:
>> Add a backend that talks to the SMC on Intel Macs over ACPI.
>> It supports the old I/O port interface, and also MMIO and
>> interrupt-driven completion, which applesmc doesn't have.
>> If an interrupt is missed it falls back to polling.
>>
>> This is the base that lets the macsmc drivers replace
>> applesmc.
> 
> ...
> 
>> +#include <linux/acpi.h>
>> +#include <linux/bits.h>
> 
>> +#include <linux/byteorder/generic.h>
> 
> Wrong, the asm/byteorder.h has to be used.
> 
>> +#include <linux/cleanup.h>
>> +#include <linux/compiler.h>
>> +#include <linux/completion.h>
>> +#include <linux/device.h>
>> +#include <linux/devm-helpers.h>
>> +#include <linux/interrupt.h>
>> +#include <linux/io.h>
> 
>> +#include <linux/ioport.h>
> 
>> +#include <linux/iopoll.h>
> 
> With this, io.h is not required.
> 
>> +#include <linux/kfifo.h>
>> +#include <linux/mfd/macsmc.h>
>> +#include <linux/module.h>
>> +#include <linux/mutex.h>
>> +#include <linux/platform_device.h>
>> +#include <linux/pm.h>
>> +#include <linux/reboot.h>
>> +#include <linux/spinlock.h>
>> +#include <linux/time.h>
>> +#include <linux/types.h>
>> +#include <linux/unaligned.h>
>> +#include <linux/workqueue.h>
> 
> ...
> 
>> +#define SMC_TIMEOUT_MS			1000
> 
> Why not (1 * MSEC_PER_SEC) here ?
> 
> ...
> 
>> +struct apple_smc_acpi {
>> +	struct device *dev;
>> +
>> +	u8 __iomem *iomem_base;
>> +	u32 iomem_base_addr, iomem_base_size;
>> +	bool is_mmio;
>> +
>> +	u16 port_base;
>> +	bool has_port;
>> +
>> +	int irq;
> 
>> +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
>> +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?
> 
>> +	struct completion cmd_done;
>> +
>> +	struct blocking_notifier_head event_handlers;
>> +	struct work_struct shutdown_work;
>> +	struct work_struct notifier_work;
>> +
>> +	DECLARE_KFIFO(event_fifo, u8, 64);
>> +	/* Protects event_fifo, shared between the IRQ handler and notifier_work */
>> +	spinlock_t event_lock;
>> +};
>> +
>> +
> 
> Why double blank line?
> 
>> +static int apple_smc_acpi_port_wait(struct apple_smc_acpi *smc, u8 val, u8 mask)
>> +{
>> +	u8 status;
>> +	int ret;
>> +
>> +	if (smc->interrupt_enabled) {
>> +		reinit_completion(&smc->cmd_done);
>> +		if (wait_for_completion_timeout(&smc->cmd_done,
>> +					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
>> +			return 0;
>> +
>> +		smc->interrupt_enabled = 0;
>> +		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
>> +	}
>> +
>> +	ret = read_poll_timeout(inb, status, (status & mask) == val,
>> +				USEC_PER_MSEC, SMC_TIMEOUT_MS * USEC_PER_MSEC,
>> +				false, smc->port_base + SMC_IO_CMD_PORT);
>> +	if (ret)
>> +		dev_dbg(smc->dev, "port/wait: timeout value:%u, mask:%u\n", val, mask);
>> +
>> +	return ret;
>> +}
> 
> ...
> 
>> +static int apple_smc_acpi_port_write_key(struct apple_smc_acpi *smc, smc_key key)
>> +{
>> +	int i;
>> +
>> +	for (i = 3; i >= 0; i--) {
>> +		if (apple_smc_acpi_port_write_byte(smc, (key >> (i * 8)) & 0xff))
>> +			return -EIO;
>> +	}
> 
> Missing blank line.
> 
>> +	return 0;
> 
> This should use proper __be32 type instead.
> 
>> +}
>> +
>> +static int apple_smc_acpi_port_valid(struct apple_smc_acpi *smc)
>> +{
>> +	int ret;
> 
>> +	ret = apple_smc_acpi_port_wait(smc, 0, SMC_IO_STATUS_BUSY);
>> +	if (!ret)
> 
> Huh?! This is way non-standard. Don't do that.
> This is a semantic mistake.
> 
>> +		return ret;
>> +
>> +	ret = apple_smc_acpi_port_write_cmd(smc, SMC_MSG_READ_KEY);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return apple_smc_acpi_port_wait(smc, 0, SMC_IO_STATUS_BUSY);
>> +}
> 
> ...
> 
>> +static const struct acpi_device_id apple_smc_acpi_ids[] = {
>> +	{"APP0001", 0},
>> +	{}
>> +};
> 
> Where have you been last half a year?

He is a new kernel dev. Not your fault for assuming he is a seasoned one. Can the maintainers be friendly and point out code errors rather than the RTFM thing for LKML as well? Or atleast point out some examples rather than just ranting.
