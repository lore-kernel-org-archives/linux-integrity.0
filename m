Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458349;
	b=XjoVizD8LIX3xRxd7TXr9gBUlcdvmiUavbw5I02N1L3FUQQR+xEB0htyatddmhb3cepa
	 OTw9cufpv+Cxa44q7ynYXAXIqW+d9k4RrQZka+pLD05IIlRKiA6UP4LSBk4e6sweJ8Teb
	 Vx0gfkp543IWKursvmiAnFoUG6o340DXUerTD737Yp0miB4kW3KZdHwIbxiczQHqlx3Xw
	 GUe0fZSwK338xJoKOW7b2Hg+QFlN7F9r3mssbiOvD1VSUNz1LOcpuCG75nBF+SObYyYo0
	 CRmBhA/HqccpbImj99UZorIEX8oZLaNK8/1dacdmpbIrXl0HqQypFyrErIj2VVJCz9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458349;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=72DcnCzH/Fxp0DfDk9Sedy5qXFHNp49xAA77fM56b/k=;
	b=p578PisjPtU6xYzaBVWMRaaoxLIA8rLTLfaH4h/MHgxjHbqzc6JsUtb7ZclqKpnF3+ye
	 ma0hnZIVbpCGlD0O24bqBUNbotdwRhJmz8hz6vSu3k8DWyARluRHQfH8gzTLuuVWpemZB
	 rJ7U+F3HnXwYq5bSYcDW+2I5AuX03E7GjeJdAisR6HPPSpRcpm5KfPEcF/UrdnXPlulhM
	 RE+A27SGFmG0aztBkZ2vL1zwq9OjVtPFUkqcoAEtnxZvP38gXjNXuPtKQi0+U5OTIRncY
	 lGHmYH9Rt0kICjl2ktvPN+bbUZIy5EnIQSXYBVeQIUU2cbcb12ZtvonzaS3+h+CzWOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=Xz9+MHQp;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7CE606A31D;
	Wed, 16 Dec 2026 21:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC7CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=Xz9+MHQp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1797458345; bh=cELTwRS+YtOALej1FvlPEi3Jj9/BesJe9/kwRpPG2nc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Xz9+MHQpkqHCIHPedNQgPzxu77wnXaaKGc0X6bs1x37Rhhxh1HbZxyMN8YLrjkmUl
	 6g4MmIgSKRjlGbeLSjzCmiXULrQ/Q+7MkIzvfzO2CbqWIJgYkN2TcSKBS+YmqJptN/
	 zhUPzebNs5TXLV4cncZG0I9VEcIMkdoy8kiKsykg10vsPGV2uhSGQuI6JQXPcEthtU
	 TsN80IpF4L0rB0iMIwIBcCz40vKgW0mjZu+mzqJ2T7c7c3AQh768eU6KigS28OiVhI
	 KomKwnAF3S/q3KyP04MMaQHP6gsMOz+h4ExsoMvAZI8en28HdbkbGljgZKx+UEcFpB
	 /PfaKNzW4v5jg==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 802BB565; Wed, 16 Dec 2026 15:59:05 -0600 (CST)
Date: Wed, 16 Dec 2026 15:59:05 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Mimi Zohar <zohar@linux.ibm.com>
Cc: Josef Bacik <josef@bacik.io>, Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ima: don't print the raw value of a kuid_t
Message-ID: <ayMJqQ8tNQvMmQ7x@hallyn.com>
References: <20261215-b4-ima-show-ids-v1-1-ab25149a44c5@bacik.io>
 <85375dc867b33a59cc40e5ea8e6b5fc74cc27b28.camel@linux.ibm.com>
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <85375dc867b33a59cc40e5ea8e6b5fc74cc27b28.camel@linux.ibm.com>

On Wed, Dec 16, 2026 at 04:49:49PM -0500, Mimi Zohar wrote:
> Hi Josef,
> 
> On Wed, 2026-12-16 at 15:18 -0500, Josef Bacik wrote:
> > ima_policy_show() prints the raw values of kuid_t and kgid_t, which only
> > happen to be the ids in the initial user namespace.
> > 
> > Use from_kuid() and from_kgid() instead.  No functional change.
> > 
> > Signed-off-by: Josef Bacik <josef@bacik.io>
> 
> The patch looks fine, but what is the motivation for it? Reading the securityfs
> IMA policy file requires CAP_SYS_ADMIN in the initial user namespace, so the IDs
> displayed will be the same as before.
> 
> Is there a cover letter, or a link to an LWN article, that explains the reason
> for the change?

And again, as with 20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io ,
the from_kuid(&init_user_ns, kuid) is effectively the same as __kuid_val(kuid),
just with a bit more work.
