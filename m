Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390450;
	b=qYsONnTKD30rXLMK3CLGQRmUOybs6DciiMXUZzleTlf2mU/B0CbKvXfFzwUFGqgNyGt3
	 dOnYuCdKGt1m1ewHsjl8ri4QF7c34z4TXt/8he1SHX71oR2dz1Im3gqoK6Jz0exOpIC3F
	 L/7eYuHdNP+sj1v5J9MsWIhv6bYxCxcmdIBwqE4BGPNnWWxbBA+bWnZT3e0va/Iu6LUww
	 jhpVaGJbtLe6BgQ6ba+d7S0wEdXDfpw9LYygeCzsvpuBpSbdjBJ/S1Vgu/nYjlCaeZ/8s
	 u64hivn8f4A1o1HFNKQaL/r32Il6C482Ws1C/uAOGLxpBH28GVfnNxUQsYDAteoYYpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3sFiSIHNz57G7cKQvxTSOqgUdraqbQ0fkM4KU/u/DsM=;
	b=E8R5d84fLsYPJvSuL4q6jThtiWfVfV8t38vJK60NxdYbts9fU04tFKCF23Rbzs9YurG4
	 uSqlEqVMVqnTdnuk3mDQvi0qsQUKzJfFEnCmVONJmssTuO+ARjyJXFiZZRd9gBf64d+bS
	 E6LGfxtnpJ2eUV/bYJT3D/qk5YrzEwjK4fHeX0HTvgJlujUslWHe0sGYUneW0LCvUdiVE
	 r7BO0pa63A82Fv+AK4s20xIQc/N6RMhf0tHsp7zSWHi977YxfCbEyhbHToBlG5ykzoIzq
	 MlhlZW2G5AId9QvqZ2YolU2s8hFVsur5EuHx5Kvrx36XA70NH4cyT5lFBsrtlKfsReA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJ25W9kd;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8075A606A322
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 13:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8075A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJ25W9kd
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385d8a00598so1273735eec.1
        for <linux-integrity@vger.kernel.org>; Fri, 04 Dec 2026 05:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390449; x=1796995249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3sFiSIHNz57G7cKQvxTSOqgUdraqbQ0fkM4KU/u/DsM=;
        b=vJ25W9kdDO25w0PuMk1ay+NoUan8/F0DA49xaqUrx92T37nBgc8NYhFOT1zV9kywNk
         2F68kKjssHvHeDtjdbFV3y/FxOi1hoizKtIrqmOJseCJ5yzWMRPOdgAEpcUb4RhoHMXM
         WK7kxgaBQmQXkb3ODk44dM4k/nCve0tvfFh47lWWvClo0VLwbHVtOf0rDmQbjoNNQQRb
         RmL+dACDGCvCbTm7PP9z1UWm/j00BGVDyBFRPNDGWr1AVZ1e9huY+N8hMr9Co3NyBSCQ
         wujpcatX5DJlxvzI2qAsvv8WInA3ntzU7MLbULS/YMUML0QGeCqra02eumksPjwSy1RI
         +uvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390449; x=1796995249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3sFiSIHNz57G7cKQvxTSOqgUdraqbQ0fkM4KU/u/DsM=;
        b=0oG0OrUwtbIZ/CjEqi1mH2hUyCOregMOIfyV9GC5y96/qs+xjP+/THipz0Z4WdzCsV
         4bGYHWLh4eySuEIXEbgb57/cwb9JvSDgZryrGlVOXuviBlqkoB099HDxCcX8GWEu+7sm
         YDNHJRjFm5raXnQDqsFGySXyrgPc3Gwm4e1jA2SiGJVQM2S2/ESYl2B2Hvo46gwLe4wh
         PKarYVGAj8Rt0/ygN6M4wxXI3ONiweeSzAJ3cskPRUyu768/IsB2hZZ6LNwEJO688B4a
         1pPm0cQq4n7jJ9g56OCydi+4deTtEeZcJAvI4z+SLa05fo2Y0oMOVlqAjImHj7g4clrD
         4m5w==
X-Forwarded-Encrypted: i=1; AL+hErFROuDQRoO1vLVz6pHovuv4dt3D/uNDTSU9JAlYErpggbh1ybBtFVrMXnTA5onCAu4JMCnPFeDfpFGSMLOlDog=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQosskupzf+NCf+CgQIGAQ0bZ1XL3WXekTmXV3UzHGmGLQAWK/
	OGP/CWm6HHncwGOPQG/LNtu1dpje79qjJBFHD5fsPB8Q6VBsB1mfARo=
X-Gm-Gg: AZFdTZdxH6UE9dx6fjfagOn3YfM+hOwN+BPw0bVr6u764if5QOw+bTpUD2yRkc5K1nI
	iGj1wgYMB2c8XVkQilMX2jOdHUSgLUlymzQWATaC+6vrCgd6cuc9qctdhS6tftFX5W9KRksuJAz
	g+8OiOsBPIhkxXtCK3Ke2nYdjr62ivg0NadNYuwXSnFvcn1v6Pc1E6+XDmKsKa2ZW5TGPchW8sc
	TLYzf6aSpa/Zed3DXURPCYBnvDBKDavjCr/zPT6u9LVGuyN1hu1006A8LIRPKPi5kexajCgnydf
	LV1P/xlcMKhTlgDMQmX1kw702IbfM0cF8OC5lTUp16UGz2U5qOMiwsl9rkKutQfv3SMZjSHHnZz
	SeuG2VClyqTyd48rDzZylGUhi8nPv1fDAV2Vpl5CdtpshzGNEeBnf3J2SZ5Ali19rB+ybLBeadD
	JDXdO5tNfxG6vWDVWLD44PDCeZznsh+Vr90lHN0b+I4TMna1UYSLO5iK/Mme9usNQtN53S+GH2k
	tYCmtUGitYbaQwabRZWFG2ZYUTKCgF/F0Uzd0pm0K0yNHX1RhyqKgS0zO8SN3dgW3L9jGPhN0s1
	CI6N7MCvC/AJy6LUzF6ngqjWMrIiRKGBRZiLMreOooI0TKkirKZHGG3B3IIvWr/M2Z1ejM5NWfw
	bnxETzlY=
X-Received: by 2002:a05:7300:3119:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-3875213a1f7mr2148252eec.13.1796390448598;
        Fri, 04 Dec 2026 05:20:48 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:20:48 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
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
Subject: [PATCH 05/14] iio/accel: add driver for apple SMS
Date: Fri,  4 Dec 2026 08:12:45 -0500
Message-ID: <20261204131619.5059-6-atharvatiwarilinuxdev@gmail.com>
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

Add a driver for the Sudden Motion Sensor accelerometer,
exposed through IIO. It reports the three axes and also
drop, orientation and shock events.

This replaces the motion sensor support in applesmc.

Tested-by: Ihor Odainyi <pv4k@odayny.com>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 drivers/iio/accel/Kconfig        |  10 ++
 drivers/iio/accel/Makefile       |   1 +
 drivers/iio/accel/macsmc-accel.c | 260 +++++++++++++++++++++++++++++++
 drivers/mfd/macsmc-core.c        |  10 ++
 4 files changed, 281 insertions(+)
 create mode 100644 drivers/iio/accel/macsmc-accel.c

diff --git a/drivers/iio/accel/Kconfig b/drivers/iio/accel/Kconfig
index 141ac9842..50bc127a4 100644
--- a/drivers/iio/accel/Kconfig
+++ b/drivers/iio/accel/Kconfig
@@ -532,6 +532,16 @@ config KXCJK1013
 	  To compile this driver as a module, choose M here: the module will
 	  be called kxcjk-1013.
 
+config MACSMC_ACCEL
+	tristate "Apple SMC Motion Sensor Driver"
+	depends on MACSMC_ACPI
+	help
+	  Say yes here if you want support for Apple Motion Sensors, that uses
+	  the System Management Controller.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called macsmc-accel.
+
 config MC3230
 	tristate "mCube MC3230 Digital Accelerometer Driver"
 	depends on I2C
diff --git a/drivers/iio/accel/Makefile b/drivers/iio/accel/Makefile
index fa440a859..52fe661de 100644
--- a/drivers/iio/accel/Makefile
+++ b/drivers/iio/accel/Makefile
@@ -54,6 +54,7 @@ obj-$(CONFIG_KXSD9)	+= kxsd9.o
 obj-$(CONFIG_KXSD9_SPI)	+= kxsd9-spi.o
 obj-$(CONFIG_KXSD9_I2C)	+= kxsd9-i2c.o
 obj-$(CONFIG_MC3230)	+= mc3230.o
+obj-$(CONFIG_MACSMC_ACCEL)	+= macsmc-accel.o
 
 obj-$(CONFIG_MMA7455)		+= mma7455_core.o
 obj-$(CONFIG_MMA7455_I2C)	+= mma7455_i2c.o
diff --git a/drivers/iio/accel/macsmc-accel.c b/drivers/iio/accel/macsmc-accel.c
new file mode 100644
index 000000000..79891fd13
--- /dev/null
+++ b/drivers/iio/accel/macsmc-accel.c
@@ -0,0 +1,260 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Apple SMC sudden motion sensor (SMS) driver
+ *
+ * Copyright (C) 2026 Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
+ *
+ * Based on drivers/hwmon/applesmc.c:
+ * Copyright (C) 2007 Nicolas Boichat <nicolas@boichat.ch>
+ * Copyright (C) 2010 Henrik Rydberg <rydberg@euromail.se>
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/container_of.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/errno.h>
+#include <linux/mfd/macsmc.h>
+#include <linux/module.h>
+#include <linux/notifier.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/types.h>
+#include <linux/byteorder/generic.h>
+
+#include <linux/iio/events.h>
+#include <linux/iio/iio.h>
+
+struct macsmc_accel {
+	struct apple_smc *smc;
+	struct iio_dev *indio_dev;
+	struct notifier_block nb;
+};
+
+static int macsmc_accel_read(struct macsmc_accel *drv, smc_key key, s16 *p)
+{
+	int ret;
+
+	ret = apple_smc_read_s16(drv->smc, key, p);
+	if (ret < 0)
+		return ret;
+
+	*p = (s16)be16_to_cpu(*p);
+	return 0;
+}
+
+static int macsmc_accel_dev_init(struct macsmc_accel *drv)
+{
+	int ret, total;
+	u16 buf, write_value;
+
+	ret = apple_smc_read_u16(drv->smc, SMC_KEY(MOCN), &buf);
+	if (ret < 0)
+		return ret;
+
+	/* 0xE0 enables the interrupts and the actual motion sensors */
+	write_value = buf | 0xE0;
+
+	for (total = 0; total < 100; total++) {
+		ret = apple_smc_read_u16(drv->smc, SMC_KEY(MOCN), &buf);
+		if (!ret && (buf & 0xE0) == 0xE0)
+			return 0;
+
+		apple_smc_write_u16(drv->smc, SMC_KEY(MOCN), write_value);
+		msleep(50);
+	}
+
+	return -ENODEV;
+}
+
+static int macsmc_accel_read_raw(struct iio_dev *indio_dev, struct iio_chan_spec const *chan,
+		int *val, int *val2, long mask)
+{
+	struct macsmc_accel *drv = iio_priv(indio_dev);
+	smc_key key;
+	int ret;
+	s16 buf;
+
+	if (mask != IIO_CHAN_INFO_RAW)
+		return -EINVAL;
+
+	switch (chan->channel2) {
+	case IIO_MOD_X:
+		key = SMC_KEY(MO_X);
+		break;
+	case IIO_MOD_Y:
+		key = SMC_KEY(MO_Y);
+		break;
+	case IIO_MOD_Z:
+		key = SMC_KEY(MO_Z);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	ret = macsmc_accel_read(drv, key, &buf);
+	if (ret < 0)
+		return ret;
+
+	*val = buf;
+
+	return IIO_VAL_INT;
+}
+
+static int macsmc_accel_event(struct notifier_block *nb, unsigned long event, void *data)
+{
+	struct macsmc_accel *drv = container_of(nb, struct macsmc_accel, nb);
+	u64 code;
+
+	switch (event) {
+	case SMC_INT_SMS_DROP:
+		code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_AND_Y_AND_Z,
+					  IIO_EV_TYPE_THRESH, IIO_EV_DIR_FALLING);
+		break;
+	case SMC_INT_SMS_ORIENTATION:
+		code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
+					  IIO_EV_TYPE_CHANGE, IIO_EV_DIR_NONE);
+		break;
+	case SMC_INT_SMS_SHOCK:
+		code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
+					  IIO_EV_TYPE_THRESH, IIO_EV_DIR_RISING);
+		break;
+	default:
+		return NOTIFY_DONE;
+	}
+
+	iio_push_event(drv->indio_dev, code, iio_get_time_ns(drv->indio_dev));
+	return NOTIFY_OK;
+}
+
+static void macsmc_accel_unregister_notifier(void *data)
+{
+	struct macsmc_accel *drv = data;
+
+	blocking_notifier_chain_unregister(drv->smc->event_handlers,
+					&drv->nb);
+}
+
+static const struct iio_event_spec macsmc_accel_drop_events[] = {
+	{
+		.type = IIO_EV_TYPE_THRESH,
+		.dir = IIO_EV_DIR_FALLING,
+		.mask_separate = BIT(IIO_EV_INFO_ENABLE),
+	},
+};
+
+static const struct iio_event_spec macsmc_accel_any_axis_events[] = {
+	{
+		.type = IIO_EV_TYPE_THRESH,
+		.dir = IIO_EV_DIR_RISING,
+		.mask_separate = BIT(IIO_EV_INFO_ENABLE),
+	},
+	{
+		.type = IIO_EV_TYPE_CHANGE,
+		.dir = IIO_EV_DIR_NONE,
+		.mask_separate = BIT(IIO_EV_INFO_ENABLE),
+	},
+};
+
+static const struct iio_chan_spec macsmc_accel_channels[] = {
+	{
+		.type = IIO_ACCEL,
+		.modified = 1,
+		.channel2 = IIO_MOD_X,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
+	},
+	{
+		.type = IIO_ACCEL,
+		.modified = 1,
+		.channel2 = IIO_MOD_Y,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
+	},
+	{
+		.type = IIO_ACCEL,
+		.modified = 1,
+		.channel2 = IIO_MOD_Z,
+		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),
+	},
+	{
+		.type = IIO_ACCEL,
+		.modified = 1,
+		.channel2 = IIO_MOD_X_AND_Y_AND_Z,
+		.event_spec = macsmc_accel_drop_events,
+		.num_event_specs = ARRAY_SIZE(macsmc_accel_drop_events),
+	},
+	{
+		.type = IIO_ACCEL,
+		.modified = 1,
+		.channel2 = IIO_MOD_X_OR_Y_OR_Z,
+		.event_spec = macsmc_accel_any_axis_events,
+		.num_event_specs = ARRAY_SIZE(macsmc_accel_any_axis_events),
+	},
+};
+
+static const struct iio_info macsmc_accel_info = {
+	.read_raw = macsmc_accel_read_raw
+};
+
+static int macsmc_accel_restore(struct device *dev)
+{
+	struct macsmc_accel *drv = dev_get_drvdata(dev);
+
+	return macsmc_accel_dev_init(drv);
+}
+
+static const struct dev_pm_ops macsmc_accel_pm_ops = {
+	.restore = macsmc_accel_restore,
+};
+
+static int macsmc_accel_probe(struct platform_device *pdev)
+{
+	struct macsmc_accel *drv;
+	struct iio_dev *indio_dev;
+	int ret;
+
+	indio_dev = devm_iio_device_alloc(&pdev->dev, sizeof(*drv));
+	if (!indio_dev)
+		return -ENOMEM;
+
+	drv = iio_priv(indio_dev);
+	drv->smc = dev_get_drvdata(pdev->dev.parent);
+
+	ret = macsmc_accel_dev_init(drv);
+	if (ret)
+		return ret;
+
+	drv->indio_dev = indio_dev;
+	drv->nb.notifier_call = macsmc_accel_event;
+	ret = blocking_notifier_chain_register(drv->smc->event_handlers, &drv->nb);
+	if (ret)
+		return ret;
+
+	ret = devm_add_action_or_reset(&pdev->dev, macsmc_accel_unregister_notifier, drv);
+	if (ret)
+		return ret;
+
+	platform_set_drvdata(pdev, drv);
+
+	indio_dev->name = "macsmc-accel";
+	indio_dev->modes = INDIO_DIRECT_MODE;
+	indio_dev->info = &macsmc_accel_info;
+	indio_dev->channels = macsmc_accel_channels;
+	indio_dev->num_channels = ARRAY_SIZE(macsmc_accel_channels);
+
+	return devm_iio_device_register(&pdev->dev, indio_dev);
+}
+
+static struct platform_driver macsmc_accel_driver = {
+	.probe = macsmc_accel_probe,
+	.driver = {
+		.name = "macsmc-accel",
+		.pm = pm_sleep_ptr(&macsmc_accel_pm_ops),
+	},
+};
+module_platform_driver(macsmc_accel_driver);
+
+MODULE_AUTHOR("Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>");
+MODULE_DESCRIPTION("Apple SMC Motion Sensor Driver");
+MODULE_LICENSE("Dual MIT/GPL");
+MODULE_ALIAS("platform:macsmc-accel");
diff --git a/drivers/mfd/macsmc-core.c b/drivers/mfd/macsmc-core.c
index 6014df4fe..6567d2f1f 100644
--- a/drivers/mfd/macsmc-core.c
+++ b/drivers/mfd/macsmc-core.c
@@ -24,6 +24,10 @@ static const struct mfd_cell apple_smc_rtkit_devs[] = {
  * There isn't device tree on acpi backend, so we need to use
  * apple_smc_key_exists to register mfd devs
  */
+static const struct mfd_cell apple_smc_acpi_accel[] = {
+	MFD_CELL_NAME("macsmc-accel"),
+};
+
 static const struct mfd_cell apple_smc_acpi_common[] = {
 	MFD_CELL_NAME("macsmc-hwmon"),
 	MFD_CELL_NAME("macsmc-power"),
@@ -169,6 +173,12 @@ int apple_smc_probe(struct device *dev, const struct apple_smc_backend_ops *ops,
 				return ret;
 		}
 
+		if (apple_smc_key_exists(smc, SMC_KEY(MOCN))) {
+			ret = devm_mfd_add_devices(dev, -1, apple_smc_acpi_accel,
+				ARRAY_SIZE(apple_smc_acpi_accel), NULL, 0, NULL);
+			if (ret < 0)
+				return ret;
+		}
 	} else
 		ret = devm_mfd_add_devices(dev, -1, apple_smc_rtkit_devs,
 			ARRAY_SIZE(apple_smc_rtkit_devs), NULL, 0, NULL);
-- 
2.55.0

