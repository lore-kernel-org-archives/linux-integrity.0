Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=itQHMCi/45W1egc75a6dyGNnDn1cCAYAx0G8qFQFXPX0NSme9BThrkLi6/FA3Jc8WT29
	 +3gg+XpNdytez3lcp2A8/Z67JrK6bfDdCnjYWzThvGhyC8kOLOWM3tylvFI444WzO/xDT
	 t75X2GTxktDAyHksoVpayfUKhF3HHrRaYZHBTyRTBuvvUc8ozh53RRsI9x3qKsRcFc9ah
	 jDPEo/DVs+JEMZSt2hN9ZeXhC3OibDXupRWpFORgZBC78+qG46/7qcv6+gkwYV4rwpd/Q
	 kuz5jbI/dRuNCEti5bV8F0Rd9CjLhHbEFNq+vJCp3zrraAoN+HTkDOgoNGH5gWo/w9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=IwfArw7InnbE8eVYEPdyTCfA2ENnDaedD0mpPT3xyYuTXhUYixu/+iTIAcm5hmivemKi
	 7z3kocGmTSUH4LPrvSms6aucsb6T5n9ZDEMmaDDHTPaV5zpqGCmg62rzIgcFsd3GXL26v
	 kZvOb+pcxdWfeyF1KiVOmLmepplgQ2402aXgC37fyaESJ6RfHVXkjL4AsAFpfRIQKpojH
	 7cx5g7OFmNL6F3ajnSiaVrIinfRZ/GkBTOTaMnCwc8HTOA1JxVZoD/t799DY/3vEDstgD
	 PNWETvWpbpVhbG5lLokpzbWmJqCiJ2n8dlyH3hhb1DE6A9MYcl5HkdMzDeq9+NuaTkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBB7606A32D
	for <linux-integrity@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EBB7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so1927583eec.1
        for <linux-integrity@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=oMCwEZV/z1rhpfymQb8zxwCYTj2OmXptGOdH9g2ah47Mf2MzRKs0g0s0gpRDvFjQt7
         9/8jou2BYVOpDjemqZgXnEWyfKVTiZd7uLaFt4vGz1zlq21kw0MY9Wi7Krwib3SS5nt7
         l2FNPQ9g2s/wUyGyzggCtOayqrk0D/8StDzRaUVidobN4XqxxYJxG1+y2NzrSVUjkbHq
         06OoQaEcWYxBJieFzzAAMXkMlkQsDlDUMSzTZq3zrXAOMEr7YIHgT3O9jHZUHIqK+SOq
         OxrQVzZPhvqWDOhffeB0O7JgjbpL2ewkUI12Ae6rIlopkf5snSB2krbHr63Wh4U/9SAB
         4djQ==
X-Forwarded-Encrypted: i=1; AL+hErFSqSvGs580X4ycfIE13BsappaPK8LejCl9EJmowC/XY4D0zAtGB0m6T+B1KddAeVm72YUPwVfS8y3H1zZjJ+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd9R045mD4Khb/CnPVoP56mnG/KmSI0u73+AGprEIEMMtdeZOy
	gsMWTxeWbzEN8awyGsZ/D7Au14zUUNUcDpiNEgHY/qGwIl/Pwk2BvdY=
X-Gm-Gg: AZFdTZcll3kY2PMCEzGAXw09kxwfwCQfbCdUKbZUi0wldCmTkZXSxT83zftzJjzc05d
	ZBrCtB+ae3NTA3BQmaZs099gajEJwG5rA+0Mk3+h2ERTomzlCn5DEcTt6mrsKYExBFqJ/9CQIcH
	9EV7HLWlkgMRs67KVMF2LdQw/RepR6IImcQCT7zPAZhOqWuVDA55kS2pEOQJxXSJ/pLgmr1ptU1
	10Ur7fB4SxnCSF+zlIBmiEeDRmHC+VSVtsbN1UcR+Myq2ySdSjhOQLfIT1V95L4l716e+MTQRBy
	RUknngqM/WW6dT+sLZYXWRO1sinmBuGUUDnl44w5i00c+k3JxQ/Wk7Bh6FQOgO40nJ5NbP5DzNr
	DyBpidExUqXaMaMcqzRfQtjMNZ8gnlzcodCTx46YJUaOuXAbYXsn5Ue7I4zHRe/osCVqfr0WcMQ
	jD01JIOTA4AP/ZxCFFimHyu1k88w84WDd1gHAPcn6v6O1Pn4Cfj3SvTfsmHa5iRYC+QrScVp58U
	fbY7WfzMTOupvDEs48SWj2fYGCWp7O9mdP8IuZ8mSC5SYHsY6qNnhi53KkEQOND1uDUyXz7jfJ3
	/RQkA8XT636x4yr6HTGfWda2IC5WdvEphFsje4JQTulaUvwtbHNYBn+LnVZatg==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
