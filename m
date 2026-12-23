Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010471;
	b=HwfpFDUBlr5WeZdbFamD7bta3GQIJoCQgu9SzCLj9mTrSfgvAksg05YgPe/aOf1c2wUl
	 yNLhnUWrlcr/0q3MNAP/XBJ9uNKP1FvNSMoGKFj2USUpWzaYT24UoA1SvxkN3G7DfnPbu
	 HHSEe+cldQdrtBVHVHc/Coz4vUuXaUPixWcZW7tPD2h7PaExJOX4IJpyCGEWMvLA6Ppcp
	 Hjj4YoYY76wWQUSR241xflsMtsDxsA9QkAFm2F4ttL66C32lgXBkLvGHuNh+llS75Wicz
	 HEIFxhfbN/D8s2GgalG24Gz6skzD6OgsfHeUaYy7A7i+5OD/jrdl0xjJ2/UvGqpzCng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010471;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dQizsozyr14GL8jY2U5138WmN9taHzEsvvz5FfCNvwA=;
	b=AW/hdoDvsAOxqUHWQ6lWb/1RapTeuLacFtrQiE3ZM/5GNn8+bvpQNjxoebI3xXU4fRbQ
	 jyuW2gZklWKhI6lPNrpIguJlzcLZrzvG1OOdUhF+KTqpdJDIc/soVG3KIp/Qc27fhJvU/
	 UPESLBKxNyWbtw2WO7139JYpzVHKAMp6L+VhN12meW9TdF8zQq6GqYfdtZcn583wq5J7v
	 14JkGiFwoL37hoATBOhTinKdimUHgw5h1lHmDa14Sqkva3X0SfVSfpAOh1RqrFfbssA/C
	 lb8lsOs/vUrlvYDrjkVLEM7arkXU7q0o/hk+HuCF6D+7DS9k+71TxEjjrQTQsYdk6Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UygqN72x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E9392606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 07:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UygqN72x
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9CF471F000D9;
	Wed, 23 Dec 2026 07:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798010470;
	bh=dQizsozyr14GL8jY2U5138WmN9taHzEsvvz5FfCNvwA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UygqN72xDERcnJCidoEcWfr0SVE9VqijCg97x+4zZ+Gh3f6WHdU1wBdCcG1Ic36z5
	 qLvLvFC42mo+7GEhiGXhPH3mWxhGmU5Xu9/GQwxAfk5QJWQKm+KfZSkZli6//wabef
	 /ZMPr8HsuVWg6urHe7DDsb2eCt4qymZ7W7oQ/DeEONg91SLSWXdhzeF5MCVE6pZ2Ap
	 dl+cD4RXB2yAScu6OD9Igb16BeXGF8c2C5iFAaKiQJjdvdt+Lx3XEkQTf1WjwVUWeG
	 FeySusBntZmSfsJJ2wWKjpVoBgYKJ0eq+BDe9SAXxE8XsfK3AqpHU40l+m2Ubt69jt
	 Lr7zq3JwrShcw==
Date: Wed, 23 Dec 2026 09:21:06 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, sudeep.holla@kernel.org,
	stuart.yoder@arm.com, linux-integrity@vger.kernel.org
Subject: Re: [PATCH v2 2/2] tpm: tpm_crb_ffa: Synchronize commands with
 device removal
Message-ID: <ayt2YlrowMXIlNe8@kernel.org>
References: <20261223062900.736594-1-jiangtianfeng@linux.alibaba.com>
 <20261223062900.736594-3-jiangtianfeng@linux.alibaba.com>
 <ayt2DYoGV4BGiqZw@kernel.org>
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
In-Reply-To: <ayt2DYoGV4BGiqZw@kernel.org>

On Wed, Dec 23, 2026 at 09:19:45AM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 23, 2026 at 02:29:00PM +0800, Jiangtian Feng wrote:
> > The global FF-A instance, shared message buffers, probe and remove
> > are not protected by one lifetime lock. Remove can free the instance
> > while a command or busy retry still uses it, and it leaves the device
> > drvdata pointing at freed memory.
> > 
> > Protect the global instance, message buffers, probe and remove with
> > one mutex. Pass the local instance through internal helpers so an
> > in-flight command cannot dereference a freed global object.
> > 
> > Remove now waits for active commands and retries before clearing the
> > published instance and freeing it; later callers fail cleanly.
> 
> This commi message is non-compreheable.
> NAK.
> 
> What are "message buffers" and all this other nonsense???

There's not even a SINGLE SENTENCE that would provide any information.

It just LLM inventing words for things. Please don't send crap like
this.

Br, Jarkko
