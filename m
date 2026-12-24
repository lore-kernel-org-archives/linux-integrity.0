Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798152463;
	b=ZM874UaKwVaAF9r0po/eoSeXVce0OGEq6x+A2jEOm/R4IShdJ4xdvLKZmsR8CjsAREI4
	 JVyiKTFm1ysIcj+3Xf/sxt4/Cdf1rpORxPOwrxfXcRFswATvRYZWXVNISSAjbsDw7FoDY
	 TNSDYm4Wtcl4EsHs81MbaLc08S/aj6iYSpN7Evz9Sh2H0G7zylILx1StmdYqpmAMteyTO
	 SdcNlrUwoxkGTqxWfZEoWOUpQ1wm23Afn/eHIqXtldJ6nzSoseRa0CwVv8UydTXcluKMh
	 HjzlHaDXT1ZAegKbVlbGtdTxk0raYF0mnuofKflPSewrpOAqbZh/17ileulLu3mCvIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798152463;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cUb6FDWbAmU34Ef9rPZX2pgONBvT64Ibl7VnN3vvxts=;
	b=3oeDDt/5u5wMvA61UtsoQST6T+xfW/EAIHctv1Xp/SyDW/pxanTVGfFJebOmhIY2D/5T
	 Ue4iJ9KwB6iCLl2Uaz9xlPX3Bg3Z9/t9PCu32BtblBrXXYBw8ELYHBkoukf83t/GF8hbj
	 RVT2tZQMAaFZVk0fAJbMvdEBXZd0EpBIwEtycDRFKzMi18+YF1Vdl8ie1FAvY43YUfsse
	 gLth9Mkpfi7QlXpk3E2O68kqPSPrNEwRlB9k6PdH5EZlUD4foxhci7ekmb6kYYV9Pzdoa
	 Vr9u+R6RIt48sBBlBqEe9sLU+13zZGqMwTx0lCG5zsZoShum+5Tvwy6qd2TYBPg6o5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ck3QsW7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886EF606A31A;
	Thu, 24 Dec 2026 22:47:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ck3QsW7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 397331F000DA;
	Thu, 24 Dec 2026 22:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798152463;
	bh=cUb6FDWbAmU34Ef9rPZX2pgONBvT64Ibl7VnN3vvxts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ck3QsW7HUkZh6RkEoYVYQHzYmBI1fhGRsy/YXa4jPwTcCzbzhievW1hDIjEHV6buR
	 aOhDhq0Sui2tDeTlOq9BTc7OgOe2Sbd3dBpExLpBYqHOSb6mCjDjwywNuEuF7rFY0H
	 emUcZ/4wDlt50RYAF972he77oNC43qu9zpYQmX4jrecC7LXlO0hRKkAGSEdo1n/1Yj
	 VfzPy0MDAnbB82Gz8PnijUXSxCrxYzHcZTQc1on1fXH9QDvAjv4Zwfaj/mNX+kzPq3
	 /vgaPrh5LDoBJqFQkz81JgDPvDSqm1Bma7SWkqYq38YylXZWJ3gpd9q2TX7ru3hZ2Y
	 I0qUgy0SuqUDQ==
Date: Fri, 25 Dec 2026 00:47:33 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Cc: Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	linux-integrity@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org
Subject: Re: [RFC] Pathwork guidelines for linux-integrity
Message-ID: <ay2hBXHlSQ8Vdfx1@kernel.org>
References: <aygAotEWWHdMcfcn@kernel.org>
 <ay0_rvZ3hNkL61NU@kernel.org>
 <20261224-festive-chimera-of-peace-ed6fbc@toolbx>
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
In-Reply-To: <20261224-festive-chimera-of-peace-ed6fbc@toolbx>

On Thu, Dec 24, 2026 at 11:31:15AM -0500, Konstantin Ryabitsev wrote:
> On Thu, Dec 24, 2026 at 05:52:14PM +0200, Jarkko Sakkinen wrote:
> > I wrote some tools with a compact Rust-idiom free codebase using libcurl
> > and libcrypto (no unit tests, no async, or any other crazy stuff):
> > 
> > 	https://gitlab.com/jarkkojs/kernel-mcp
> 
> Would you be interested in making this work part of the existing
> maintainer-container project?
> 
> https://llore.docs.kernel.org/en/latest/

For sure. I'll study this properly. Does it have ML?

> 
> -K

Br, Jarkko
