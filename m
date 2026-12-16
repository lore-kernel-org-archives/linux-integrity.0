Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391441;
	b=rQhjquYehSVFWfoqmlwPE5TdQ4hGv9O3KeGIZdZ+kf7Onlygn1KMBDSxRo5iXANNyKJM
	 gHuVCIPduWS3mwyNn47v4MFK6dRHH+Z+wOh8yKoElQr+xOsZCntax/tirsApRwoHvxUxJ
	 j/BDNd3FLjmbq4o6fkVxzrZUjgiYGwuubSHMxn7Dthlgm/a1tQX6Mk35L5FinwNx6XLey
	 a56Msm42l7vQMWSYo1zN9MRKFqM2kn1kCAONAroHclHs+otpRE6eKtcxexQk3edd4B9od
	 Pc4PFK3cvjqEab9lp6opDAL2VKuNm4fugV0NjHfMwWC8zxBqtSxub///+mS8ETNGuwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391441;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yxwy6ho4l24w4u+UvWUg1NvGJaySg0BBqWQFhYLhj8Y=;
	b=tCB+JQ5e3cRQBlTrwO7o1vrMwDceDzNtcTw0EVt5J3TkvNKdsKA7HCdW17OI+hm6puYw
	 yHeAvtoRKFvV2mgAwryDWmMnTB8mVcNDn4irBsoea5U8QdNljcp9n08+3wxTwjbagvgOJ
	 GhVU2dMnpkRcME1r+EkIt7htKwbEtUTddqWZI5hnlxa6WIG2MyHS2ibyeKYaoq+65X8KP
	 EwG0/Ht7y3KiSeaLGb4pnluarpMZkFcpegP6NKjdydGSqwhk/mZ9aMUqG2KIMNpuwxTZF
	 P2bQRIREQQagjKiVUMYzQShdmIj+GZ6FJJ73PNx6s6cSSZQ9XRD9Or5bV6UwpSjztNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=FfyiA3NT;
	arc=none smtp.remote-ip=115.124.28.99
Received: from out28-99.mail.aliyun.com (out28-99.mail.aliyun.com [115.124.28.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A330B606A31D;
	Wed, 16 Dec 2026 03:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A330B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=FfyiA3NT
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797391428; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Yxwy6ho4l24w4u+UvWUg1NvGJaySg0BBqWQFhYLhj8Y=;
	b=FfyiA3NTvxevkeI/UQNW5VbtmHcZlqCmvyuAll0WNvwMNFZw/11BgbKUWo9ehtk4z+rss5Bhti7E3NvnGIq/VZrcutUS+yVoN8Qb1LIeyIQHlb94h1z+1Te3RrJ78/tcwv15kVSlueYJeYPkoiQfl00nlIZs6MdACNBHc7RY458=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1537074|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_news_journal|0.0172383-0.000739397-0.982022;FP=3305605372590618448|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kOvSM.0_1797391426;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kOvSM.0_1797391426 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 11:23:47 +0800
From: Weibin Liu <liuwb@xiaopeng.com>
To: Mimi Zohar <zohar@linux.ibm.com>,
	linux-integrity@vger.kernel.org
Cc: Roberto Sassu <roberto.sassu@huaweicloud.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Zhu Guanglei <zhugl3@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>
Subject: Re: [PATCH v4] ima: fix races when deleting measurement list records
Date: Wed, 16 Dec 2026 11:23:46 +0800
Message-ID: <20261216032346.289431-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <124f6dc00d17882aaeecbd85cf068e159d371286.camel@linux.ibm.com>
References: <20261113145610.1826692-1-liuwb@xiaopeng.com> <09e4d8ab77804ed42709f0c59778f988e450656a.camel@linux.ibm.com> <c1c13dec-5234-4df9-ab88-3317f5483485@huaweicloud.com> <124f6dc00d17882aaeecbd85cf068e159d371286.camel@linux.ibm.com>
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

Hi Mimi,

thanks for cleaning this up. Your version says everything the original
did in half the space, so please go with it.

Thanks,
Weibin
