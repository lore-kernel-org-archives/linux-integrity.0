Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390394;
	b=BhTthDgi/2f3fsP9UoIOAPzhMw0AwfWJ+Xj2czvti3iQiRSv46oebD3+/vH8rEOLbSc/
	 4GyHjVQUMV2VL43x6QjjDA1vZU28GoUnde3XOEs9tnNs7thDM0LKHk17EG/4fSk3e3X6h
	 cmDyxfWawjksognjjOMGEPPPFYCKRvmk5706aj9AiClG1HmbqB6I2ymfMh4wT8QYQsQgx
	 r2Om+D8/eM427JkaadKBdWAA38YCS7ev9ndz+wyXgpM/Lt/nWWbPxl6NRcj4OWVl9y1y4
	 c6YpfIKHdwNQA7Gg8zHi8QOK4FW/U399cHhUMFm62srJRVMQYXjkCRX2vCVeEqJKAug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hreOwEE3tbPHOZXuoCDkOLR0+DxI7gnGSEZIhxwW1AA=;
	b=pY1OK4P47m7RcI2B3asRGSlJoRp+xWlwg8raBSBoE+2bru5ASIWI35qXDI5/aX1/1+Qq
	 DQreNjucidiGPbVWcI0tCQiu6w4wBT88dSd+Uu+z+Z2kM3uUq5XRCZ/vQtI5VZbI5NPti
	 LoscDJJh7prY/lVdFLIhi13opJlGXLGfFENPK3cYYfFidBtAEE2XtCtqjK/HJ2Dbfw+lT
	 T2UCFGcsX0JeZnDEckk2dqflzMufZurMXXVHgXbtACud8NAaQ7qesFCodm8a+z1p3KaY6
	 yiIci0L2PZHl1onbPpYUoQax/6RWgvKO39v9SjDqqn+74Tv/y7F4HYZCIEieepTP4rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNXvqsQ4;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214A2606A334
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 13:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 214A2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNXvqsQ4
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so1672492eec.1
        for <linux-integrity@vger.kernel.org>; Fri, 04 Dec 2026 05:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390392; x=1796995192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hreOwEE3tbPHOZXuoCDkOLR0+DxI7gnGSEZIhxwW1AA=;
        b=zNXvqsQ43F2yYzLUphD+y3iXBj6Zn/GWVgISKslq4i6clsC5OBKtvxf4mdfQQ/gwJW
         VTrn1810iOOjQ4HSOokvGRMC6Fz62fDcN2oREPQ2YUGq/exR2CLtCjumd1kyXzA3W2Rb
         kMl9XMyo+YsOofKUQviZYUhOQsoKHpowLFUoEo8/9BZkPtCQvhyqhTB9z9IypIX4gieD
         EgH8F4zVdHwsE4A+bHPqTcWVaPdlysW4tIS2L0hjYMmLdZObmIZL807BWPCIhhjlPY1L
         bQoxPX9EQCbx1BlZjc3kg+Sz9oOfZAHT5qMrplFKYr4qtDOlXRF3m1sae/Arq1Ti/93L
         2eKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390392; x=1796995192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hreOwEE3tbPHOZXuoCDkOLR0+DxI7gnGSEZIhxwW1AA=;
        b=c73tSvt559GNLSf1f0LOHiLc9SFM7JTD5x6FM0Cc2BaJxt5IVVm3DbMwPbfUYEAR31
         9SZPBjVMaveEgZdPRPpPjp2RA7lr5OqyvpzPzhaEv2GKz8OpJ4D2NzW6xkZTPkJwC4GO
         eX2zt+BsehLnxClwt/978dLuuvUROuQAIaXT2xd12lT0GoPCLegUB9JqMNz74teFcJAU
         F9MQt+qD9euAJ/c6ygYRTYpAd/biE8vmD06I+TP4XC5VXyVv1Yclpll/oj6zc67PsTkl
         nKYc0OViPKwZJt3s0BCmSp8fJ5PzZbjoRbPU76OLlR2iz9ak+VQ73Tn4Yzzsd0iidgIK
         EQqw==
X-Forwarded-Encrypted: i=1; AL+hErECWxJf65hYoTDSpSfQe1cEcjFSoZUlsuDEpBdeTYb8XSiMhHsOin3EMtSqweuUYKatoXntVXUlpggYXpwdrn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOE4/VFwrjNtw4n82vlmjXc2rbxPjIRQCUFLr3EsSNPK3it3mR
	pkaNagooX94mEST3OfT2Ys8GMXpp1p+iw7jqDcXYrFkiKCFI33mfWCQ=
X-Gm-Gg: AZFdTZcln/rQUuY/4Gl+iLcOwebyIptNVZaM/eezMy6x4dCSVzvgS8SoNZIHKAZUidX
	1gQo4hM3Ykdw5XcFhhRnpwwONsGnoThptvbrHFYSXu/u2SzT/12q1tPVY/A+6RW3lqJZEg0nG6D
	VbDUQR/C8I/e0xMtL5VBDnYTOdJ7Jw6GTKZhO1q3E7LKhOugFYJN2lMmdvAk0HjIjnd2VjH4sm9
	PVjcjcD23ZgmJ/zYr+bSVMeAoPTK+vx7CG0rOBpm2sqryi5gXb/Mm/XLr31ArDlZtvBg87lxnli
	VPRL2Akrjg+utZwZNwPqzz6G1QFiDJQPHtu4NYdfAXpZ0aQLLzuEQAraD9rfkxQVbjsAgVsfHoe
	DN4olIUzUkYirfJ1lTOmNFA+F6Mv1qkG3v6Ms2VPP52bcxOwLj4RediRrGHae/4iyBwDjxbhjmc
	j2r9b+S2eo8QarhGET/Op+ydGQOtaxk0+3WXaGbYNWE2mXu5B5OB7ionnkkpsXnR2egAMKUnmit
	YTgNcumqpqSwqF61iQawqsXRaRz91qblSIa/Mbg0BRpgx4BbhSsHsP84SVp+KVtAcmpvLkPkdWO
	U0WLXLMWgH37a652VqARzON32Ak1pN6gG9ZB2NUZMapwsEzs4bhBHXp/3zXDHQ==
X-Received: by 2002:a05:7301:d805:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38751fc94b6mr2062790eec.3.1796390392127;
        Fri, 04 Dec 2026 05:19:52 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.19.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:19:51 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
	Aditya Garg <aditya.garg@linux.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-leds@vger.kernel.org,
	mfd@lists.linux.dev,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 03/14] watchdog: add driver for apple smc
Date: Fri,  4 Dec 2026 08:12:43 -0500
Message-ID: <20261204131619.5059-4-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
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

Add a watchdog driver for the SMC on Intel Macs. It can
reset the machine if the system stops responding. It works
on both newer and older SMC versions.

Tested-by: Ihor Odainyi <pv4k@odayny.com>
Tested-by: Antoine Sidem <sidemantoine@gmail.com>
Tested-by: Aditya Garg <aditya.garg@linux.dev>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 drivers/mfd/macsmc-core.c     |  11 +++
 drivers/watchdog/Kconfig      |  11 +++
 drivers/watchdog/Makefile     |   1 +
 drivers/watchdog/macsmc_wdt.c | 158 ++++++++++++++++++++++++++++++++++
 4 files changed, 181 insertions(+)
 create mode 100644 drivers/watchdog/macsmc_wdt.c

diff --git a/drivers/mfd/macsmc-core.c b/drivers/mfd/macsmc-core.c
index b8905c834..1c1469828 100644
--- a/drivers/mfd/macsmc-core.c
+++ b/drivers/mfd/macsmc-core.c
@@ -33,6 +33,10 @@ static const struct mfd_cell apple_smc_acpi_rtc[] = {
 	MFD_CELL_NAME("macsmc-rtc"),
 };
 
+static const struct mfd_cell apple_smc_acpi_wdt[] = {
+	MFD_CELL_NAME("macsmc-wdt"),
+};
+
 int apple_smc_read(struct apple_smc *smc, smc_key key, void *buf, size_t size)
 {
 	guard(mutex)(&smc->mutex);
@@ -147,6 +151,13 @@ int apple_smc_probe(struct device *dev, const struct apple_smc_backend_ops *ops,
 				return ret;
 		}
 
+		if (apple_smc_key_exists(smc, SMC_KEY(NATJ))) {
+			ret = devm_mfd_add_devices(dev, -1, apple_smc_acpi_wdt,
+				ARRAY_SIZE(apple_smc_acpi_wdt), NULL, 0, NULL);
+			if (ret < 0)
+				return ret;
+		}
+
 	} else
 		ret = devm_mfd_add_devices(dev, -1, apple_smc_rtkit_devs,
 			ARRAY_SIZE(apple_smc_rtkit_devs), NULL, 0, NULL);
diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index f7d0a0c2c..d80949bff 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -1517,6 +1517,17 @@ config KEMPLD_WDT
 	  This driver can also be built as a module. If so, the module will be
 	  called kempld_wdt.
 
+config MACSMC_WDT
+	tristate "Apple SMC Watchdog"
+	depends on X86 && MACSMC_ACPI
+	select WATCHDOG_CORE
+	help
+	  This driver adds support for the watchdog in Intel Macs using
+	  the Apple SMC.
+
+	  To compile this driver as a module, choose M here: the module will be
+	  called macsmc_wdt.
+
 config SC1200_WDT
 	tristate "National Semiconductor PC87307/PC97307 (ala SC1200) Watchdog"
 	depends on (X86 || COMPILE_TEST) && HAS_IOPORT
diff --git a/drivers/watchdog/Makefile b/drivers/watchdog/Makefile
index 9ac406677..275e6aad8 100644
--- a/drivers/watchdog/Makefile
+++ b/drivers/watchdog/Makefile
@@ -134,6 +134,7 @@ obj-$(CONFIG_IT8712F_WDT) += it8712f_wdt.o
 obj-$(CONFIG_IT87_WDT) += it87_wdt.o
 obj-$(CONFIG_HP_WATCHDOG) += hpwdt.o
 obj-$(CONFIG_KEMPLD_WDT) += kempld_wdt.o
+obj-$(CONFIG_MACSMC_WDT) += macsmc_wdt.o
 obj-$(CONFIG_SC1200_WDT) += sc1200wdt.o
 obj-$(CONFIG_SCx200_WDT) += scx200_wdt.o
 obj-$(CONFIG_PC87413_WDT) += pc87413_wdt.o
diff --git a/drivers/watchdog/macsmc_wdt.c b/drivers/watchdog/macsmc_wdt.c
new file mode 100644
index 000000000..e2fc7f4e3
--- /dev/null
+++ b/drivers/watchdog/macsmc_wdt.c
@@ -0,0 +1,158 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Apple SMC Watchdog Driver
+ *
+ * Copyright (C) 2026 Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
+ */
+
+#include <linux/mfd/macsmc.h>
+#include <linux/platform_device.h>
+#include <linux/watchdog.h>
+
+#define WATCHDOG_TIMEOUT 60 /* 60 sec default timeout */
+
+static bool nowayout = WATCHDOG_NOWAYOUT;
+module_param(nowayout, bool, 0);
+MODULE_PARM_DESC(nowayout, "Watchdog cannot be stopped once started default="
+		 __MODULE_STRING(WATCHDOG_NOWAYOUT) ")");
+
+static int timeout = WATCHDOG_TIMEOUT; /* in secounds */
+module_param(timeout, int, 0);
+MODULE_PARM_DESC(timeout,
+		 "Watchdog timeout in seconds. 1 <= timeout <= 255, default="
+		 __MODULE_STRING(WATCHDOG_TIMEOUT) ".");
+
+struct macsmc_wdt {
+	struct watchdog_device wdd;
+	struct apple_smc *smc;
+	bool has_oswd; /* Newer version of watchdogs in macsmc */
+};
+
+static int macsmc_wdt_write_timeout(struct macsmc_wdt *drv, unsigned int timeout)
+{
+	int ret;
+
+	if (drv->has_oswd) {
+		ret = apple_smc_write_u16(drv->smc, SMC_KEY(OSWD), (u16)(timeout << 8));
+		if (ret < 0)
+			return ret;
+	} else {
+		/*
+		 * NATJ = 2, makes the watchdog do force restart if NATi == 0
+		 * NATJ = 0, makes the watchdog do nothing if NATi == 0
+		 */
+		if (timeout == 0) {
+			ret = apple_smc_write_u8(drv->smc, SMC_KEY(NATJ), 0);
+			if (ret < 0)
+				return ret;
+		}
+		ret = apple_smc_write_u16(drv->smc, SMC_KEY(NATi), (u16)(timeout << 8));
+		if (ret < 0)
+			return ret;
+
+		if (timeout != 0) {
+			ret = apple_smc_write_u8(drv->smc, SMC_KEY(NATJ), 2);
+			if (ret < 0)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int macsmc_wdt_set_timeout(struct watchdog_device *wdd, unsigned int timeout)
+{
+	struct macsmc_wdt *drv = watchdog_get_drvdata(wdd);
+	int ret;
+
+	if (watchdog_active(wdd)) {
+		ret = macsmc_wdt_write_timeout(drv, timeout);
+		if (ret)
+			return ret;
+	}
+
+	wdd->timeout = timeout;
+
+	return 0;
+}
+
+static int macsmc_wdt_start(struct watchdog_device *wdd)
+{
+	return macsmc_wdt_write_timeout(watchdog_get_drvdata(wdd), wdd->timeout);
+}
+
+static int macsmc_wdt_stop(struct watchdog_device *wdd)
+{
+	return macsmc_wdt_write_timeout(watchdog_get_drvdata(wdd), 0);
+}
+
+static int macsmc_wdt_ping(struct watchdog_device *wdd)
+{
+	struct macsmc_wdt *drv = watchdog_get_drvdata(wdd);
+	int ret;
+
+	if (drv->has_oswd)
+		ret = apple_smc_write_u16(drv->smc, SMC_KEY(OSWD), (u16)(wdd->timeout << 8));
+	else
+		ret = apple_smc_write_u16(drv->smc, SMC_KEY(NATi), (u16)(wdd->timeout << 8));
+
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static const struct watchdog_ops macsmc_wdt_ops = {
+	.owner =	THIS_MODULE,
+	.start =	macsmc_wdt_start,
+	.stop  =	macsmc_wdt_stop,
+	.set_timeout =	macsmc_wdt_set_timeout,
+	.ping =	macsmc_wdt_ping,
+};
+
+static const struct watchdog_info macsmc_wdt_info = {
+	.options = WDIOF_SETTIMEOUT | WDIOF_KEEPALIVEPING | WDIOF_MAGICCLOSE,
+	.identity = "Macsmc Watchdog timer",
+};
+
+static int macsmc_wdt_probe(struct platform_device *pdev)
+{
+	struct macsmc_wdt *drv;
+
+	drv = devm_kzalloc(&pdev->dev, sizeof(struct macsmc_wdt), GFP_KERNEL);
+	if (!drv)
+		return -ENOMEM;
+
+	drv->smc = dev_get_drvdata(pdev->dev.parent);
+	if (apple_smc_key_exists(drv->smc, SMC_KEY(OSWD)))
+		drv->has_oswd = true;
+	else
+		drv->has_oswd = false;
+
+	drv->wdd.parent = &pdev->dev;
+	drv->wdd.ops = &macsmc_wdt_ops;
+	drv->wdd.info = &macsmc_wdt_info;
+	drv->wdd.min_timeout = 1;
+	drv->wdd.max_timeout = 255;
+	drv->wdd.timeout = WATCHDOG_TIMEOUT;
+	watchdog_init_timeout(&drv->wdd, timeout, &pdev->dev);
+	watchdog_set_nowayout(&drv->wdd, nowayout);
+	watchdog_stop_on_reboot(&drv->wdd);
+	watchdog_stop_on_unregister(&drv->wdd);
+	watchdog_set_drvdata(&drv->wdd, drv);
+
+	return devm_watchdog_register_device(&pdev->dev, &drv->wdd);
+}
+
+static struct platform_driver macsmc_wdt_driver = {
+	.probe = macsmc_wdt_probe,
+	.driver = {
+		.name = "macsmc-wdt",
+	},
+};
+module_platform_driver(macsmc_wdt_driver);
+
+MODULE_AUTHOR("Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>");
+MODULE_LICENSE("Dual MIT/GPL");
+MODULE_DESCRIPTION("Apple SMC Watchdog Driver");
+MODULE_ALIAS("platform:macsmc-wdt");
-- 
2.55.0

