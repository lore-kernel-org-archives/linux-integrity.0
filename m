Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753246;
	b=e/XhdE2ug3zDm8AjhpaWYRp04e6C8PJ3hD0mzvorzzgHrVSxjNo2AIcxoznPiPdvV5gT
	 UxAM7v71S+5ykR+rpsfmoY8IYzZ8Lz12QDd3JPI1xWbakzFgwxHxfG1fRxkM725BXkK3c
	 DFusQkMhL5E8HF7iXnuVpqtsa8cgNuPB641Qm7pd6hne+U4NUOcXvoTCIeid5fiDLe6GU
	 iV/HBUoydPtWc6Ia0jWfYMAWwa11BHigBAGXOCnF3quYP8C9P3mFwDA2r1grlXg7xphtR
	 1BZ6PNDaEh0KhX7kGf6+WqqrY/303BzHDxQmPK2X8XF8pTxQL8+/ZcX3VSZozpW1mKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ythzW29KeaO3p4VD0yHj8JlGDS505FGEakyMAar85gE=;
	b=pwMPNcxzCvnc8wvYvCq0qNrCyguljZkdJLeyHJSDiaZgwIqN4fKRRt4UuEXxCvbIsFHH
	 QY4bIiUaaHOCY2VoZjxXnTKslB0fl22eC2Hl3RXbfWLKSdMucXkaS/RLZMaldbWB+VAPV
	 2eK3slIlM5kTksv/F3dI6+mvbxE4quVm9qqEiox52iIxm7vDxiVFa3N2clUiBsGB0eCFh
	 +UU6cIziNmKibdKsMnlX56BYy+MsocjlQslpALH8w9ZAYOka0qtNxwMcOyBJ/aCziz7IE
	 4lw/RirzzBVh7rRjyIYWCB2DvcFHvJ+xMtHbgTk/Ji2bkAUIzDL581xGzDo5AdVux0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ku0W4NG+;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 476C1606A31F
	for <linux-integrity@vger.kernel.org>; Thu, 31 Dec 2026 21:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 476C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ku0W4NG+
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab8092b33so12629473eec.1
        for <linux-integrity@vger.kernel.org>; Thu, 31 Dec 2026 13:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753245; x=1799358045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ythzW29KeaO3p4VD0yHj8JlGDS505FGEakyMAar85gE=;
        b=Ku0W4NG+JxFIG2kMzrNdvUWFK/4BamnhpDi5ZbhXwXMw7AIyKhPBB2uP2c0MHTHAsQ
         nZVDkRrYtpmpDSTJS/VyrJdcisU+ksD+Hm/nv/P7ciSEf0SXmjWlLP+oYpy/sHqWwv29
         Er8ycltpsD1FcXDKQNrHTrU14aOupi5Js86TuqrP3m3Vcjyr7CKt3OK3rEnsp2iU4/aU
         ecKJL8aqQPdalKzOnWWfpmyHJoBc/+s5+skMen+KPFrx+8LnyNfulz4UJ9vIgkDkbZti
         MepH6yJUls6+bHHEVFUjwYvvLOitQg0gAJMBvx4bvF18GMja6M3UDUbUiZlXdTOm+pM3
         7V/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753245; x=1799358045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ythzW29KeaO3p4VD0yHj8JlGDS505FGEakyMAar85gE=;
        b=IJrK2aGuPmJuSe8MBGutdfmnzAqj0ycAGCmBWidU78Qs+jfDLL/PZdySk28OmqNNB9
         9qDE6Y9rVGgSIXyqzq7nUDi0BvpiwCEtGY0dviSSEAFXK/vJRBXVpXUsUuUpKbES+JU0
         Ybib4gcKtLTNoNeXJtlgUxMhwYfkwr9arfWgYFFhKg5+K2XXnfRtiOChxHLbHHBJyZg/
         SnjlmttFfls0rQCLvn56Uv66AEnz1YDuoUsyXLxnbA3j7K5jeLmPhzomJrvzLOiIgjD0
         XielBIV81o9FFESsla2LUq6UvO6qFex/agpcA0zw6XC2KBpXDHpdq9fcuVxhR3Qwir4m
         e+LQ==
X-Forwarded-Encrypted: i=1; AL+hErGRVVlbQxZ94a8VRHiM5O7PtD7+JZh4G3cdOTRDhQGG3q6yLXUPzGHVHcltxiqwvcsNDjfvhu7PTpxhvx8Rdc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIyKuTTZxZpJSoVQCc46oG3gkj4tiFgbQNea0/y/9px+Digy+i
	msMM08v99j3pUo6Bc17gKzpYUJ/7hct7pRaJ2hg0RRIVewIMzekHWU5zdOKHvUZReoqNCw==
X-Gm-Gg: AZFdTZd4eAbZ81t/BXcdZfGORUtjC6gPRans5vewZzDL+ez2yio52Ot1teHSbuyZKTe
	3o1VzatoxyiYDzwawObl19ZVXf0sl74dDwoqj5qgO7l0xKa0dKPm7CNF83mRzbsxGvqH4zLlzDg
	36tCk4pJEVZRqKNYbMnWdLRAx1eYteiwiO1SHPMJjL6SlK+gR57SF/4FmI5Tmj88BYFMMhOhEI5
	rfMdy3uAbUU8BMqRCR73jwXsHE5dMvwDOyVKeMVKEYgU9ORJsaosMJ+GnUjdYBsrwYVoBojO6Yw
	DWOFWg2eIpdZcsHzyx9/GrpPYi8rvviGghocy4cKk8PaYRA9I1X9ad3yHYRx9JM+ZitQWtQToLO
	o8AS876KY9yINyyTTfKT6CqmumCPomo1YE35/rncK/WT9VvNGXzg0W4vcCyCdchXTLV0ivw8xrb
	k2h9eEk8us6hesmB64NC5TWugiNoYqgbGeLavotuIZJZ2pw40FPHGZ26b6l0mS/milT0hTsxwUy
	XFLxIbMtGXStlJt3pdCFRG4/3VPaYuzIPB/RhIi229KTkqG2OqKavbRwZfOST2BN714lLoOn3zg
	AKDWqD1u7dFjoMIz1N0zOLJE6ybRd61/2Vc=
X-Received: by 2002:a05:7300:6ca8:b0:38a:5954:46c0 with SMTP id 5a478bee46e88-38b2787c109mr43798017eec.8.1798753245156;
        Thu, 31 Dec 2026 13:40:45 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm119339892eec.4.2026.12.31.13.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:40:44 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Peter Huewe <peterhuewe@gmx.de>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	linux-integrity@vger.kernel.org
Subject: Re: [PATCH] tpm_tis_core: free the IRQ before flushing free_irq_work
Date: Fri,  1 Jan 2027 05:40:38 +0800
Message-ID: <20261231214038.3331191-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231203027.3227386-1-0xbeac@gmail.com>
References: <20261231203027.3227386-1-0xbeac@gmail.com>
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

Hi,

Please drop v1 -- I noticed a bug in this patch: clearing priv->irq = 0
before flush_work(&priv->free_irq_work) races with an already queued
tpm_tis_free_irq_func(), which can then call devm_free_irq() a second
time (or with irq == 0).

I will rework the fix properly before resending v2. Sorry for the noise.

Regards,
Yuansheng
