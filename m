Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483065;
	b=R/+jVcJlmMobp0Wa9vskGIDuuFKhgCvp8H/vH70VXQ9pyRghuae+zGSDArjJc7f/kcsX
	 WurcbzBZ0AjYe7jp2gQs44bS9ZiQNXBa9qBtyGhGFG3FK+uZ6dg9c/mtk8dLemGITRm5k
	 b1GyohHkOA8jydPgIqNMhZsawnAOYJvJBWjPynmGggsP/A3HffoA1RkFPJf8KblV6kUne
	 6YsAtPza18+aYNYUpOIj6PzvUvwH3iu+CkJMqjnoKZ+bqagXJgfAXMLaw0Mq2axY75g9J
	 HOZ9sJj3JlLamEFxGmAT3BcBdPensiFnPqtCQ/eDs0Z2UWMpER6WLAZA8IkTw1ePCMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483065;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date:Message-ID;
	bh=eqxAQ7+fSTcQmWlKt87v5jsh+4WQkCQMZ+xZr1Jea2o=;
	b=CpjKWqgWrByO1t86Sy4bUDfFEADYQlRofRbWjj34+lx+xk/+1z2j8NgRcBc/JZfr58LS
	 1iaS0jLLDx7/qhfpTolpdIq1CiI/iQdEuLIBDftfBxAoMk+nrVV3s3Fv1fnKd5bgQ3aaJ
	 jnqYp6vkWgi1qpzqirVmVSCNv816xOw4yHuWWGCGubuEF99FXHPjjZ9fV3LVatjmdf3lJ
	 8F+6wWEcldGX9RM4l7WCrlNK9AtfhGe0grdZgzBAtjd4S2CXqtWPiqOcj/CwDXTJhhKc4
	 pX3r8hWcA+L9dPtDtARjJdMzCyi7oX/kKcqoZoIkpl5093slCuCEzh5+2T3uEQFVxeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=FLpXsSG+;
	arc=none smtp.remote-ip=115.124.28.77
Received: from out28-77.mail.aliyun.com (out28-77.mail.aliyun.com [115.124.28.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B8D4606A321;
	Thu, 17 Dec 2026 04:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B8D4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=FLpXsSG+
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797483052; h=From:To:Subject:MIME-Version:Content-Type:Date:Message-ID;
	bh=eqxAQ7+fSTcQmWlKt87v5jsh+4WQkCQMZ+xZr1Jea2o=;
	b=FLpXsSG+7RuU3YFFBZf+TzRe/nBBcpve2UZQDbxR2bHNNl/iFD9yxQUcBez08ZVAaEYDn4LQ9BKslu92N+KzZO/TTlLuqbgVPNVvYOfxBHegv614OIDj5ixnHDAp8E4Z0FrWzrODwtKvgPCWj1HsIUsteetxDBccLEgTSZCmamk=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.09253594|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.0279886-0.00167359-0.970338;FP=4455142996750479387|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=14;RT=14;SR=0;TI=SMTPD_---.kPsJuIM_1797483051;
Received: from 127.0.0.1(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kPsJuIM_1797483051 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 12:50:52 +0800
From: Weibin Liu <liuwb@xiaopeng.com>
To: linux-integrity@vger.kernel.org
Cc: linux-security-module@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Mimi Zohar <zohar@linux.ibm.com>,
 Roberto Sassu <roberto.sassu@huawei.com>,
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
 Eric Snowberg <eric.snowberg@oracle.com>,
 Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>,
 Steven Chen <chenste@linux.microsoft.com>,
 stable@vger.kernel.org,
 Zhu Guanglei <zhugl3@xiaopeng.com>,
 Lin Qiaojie <linqj@xiaopeng.com>
Subject: Re: [PATCH v4] ima: fix races when deleting measurement list records
In-Reply-To: <20261113145610.1826692-1-liuwb@xiaopeng.com>
References: <20261113145610.1826692-1-liuwb@xiaopeng.com>
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Thu, 17 Dec 2026 12:50:51 +0800
Message-ID: <179748305111.410950.8798816957147379359@xiaopeng.com>

Hi Mimi,

Thanks for cleaning up the patch description, the rewritten version
reads much better than the original.  Please go with your version
as-is, and thanks for taking care of it without asking me to repost.

One small note: the original also mentioned the resulting lock order
(rwsem first, then ima_extend_list_mutex on the write side and the
seq_file lock on the read side).  I don't feel strongly about it, but
if you think it would help future readers, feel free to keep a sentence
on that.  Either way works for me.

Thanks again for the review and the patient feedback.

Regards,
Weibin
