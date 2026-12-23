Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010385;
	b=Qe9RzNV2lHNiuC4P0sP0MvVsqctu71BSzIsBnx03JzzxNG7QG/BdKtc1wMWOV5efdX0b
	 ehc4Q7GVSsPxlWWwKdS4V+QNQc8WuTBjNqDHkAuFS82dO+QbLQu2vgoZBeIr/EoD+QoHV
	 r7F6DqPM7z62wKJZubO5zQQrWii2xtDjB+4Zw6O1MZQFeuCpTVbb6GE8PbFx4drZhYvh3
	 TF3c+OkLTROjPVL/LvWDRg0gHAajOynZN0QsPAf04cCEjLlKGmcUDUaNhU5tTK5sHmkm0
	 DsDgxl3P+j6cbtEJqVBAx5ctxV7Cli4jAYjyLEjJcFBTwE/huDmqIzA1P4x0KvmH+Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010385;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sfleQwzvB1/4OusuwM9JL7jtT8A6rQqBLLrB6At3EKQ=;
	b=D9ejUnoQV1CYJIU3bRgRsf2QrcI0DpnlbtJYlMZvKXhXoIkjTZsPCmay1DuTFvwhAKDy
	 RrfLzlQcoHL5HM8AmXGXB19Wg3XlRy2IzL7iA6AL7qHWMEUmbLxBYAT9LCm6ytJMASs2v
	 Zy5QolTceSsZ0AFzg+lG4kOLdlVmZIX5SWu7uPM3AbfncsfJufaxykzZeqR1GJSBzNAws
	 GW9YVZo8Dmy7iV6m2jkGMV9bntBfbvpJYLoqmU0a0UK+N2twpYrAwPPKmR2QAD0eFBKAG
	 UNq2b9rmb/xS9c5JXJ/XaZBmWByeY4AdLOIu1IbrV+sVCokpSDsv5xlAbFTjZ/HEcgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZTPnkn4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 58BE4606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 07:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZTPnkn4
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A64E31F000D9;
	Wed, 23 Dec 2026 07:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798010385;
	bh=sfleQwzvB1/4OusuwM9JL7jtT8A6rQqBLLrB6At3EKQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VZTPnkn4mxE/l0DruOY8IlBQidWrLWhiUcnsVH40y4mza8Ij+YIJKYUp1APfImW5/
	 2h6/cAXCf18riTppzoAEajDNPTPjTmzcnThOIl8INZYKYXmLDbmuql9nKyYYj7aR47
	 ASPQHHqFNLuq/xh3bAHjeKfLTRYLY22CaEzHqrIAL8FVi0VmASDa0x6DTOYym+4pND
	 GjiKqhDLj/Bv7GrqJVHgsgx9K0HChBYhZ44YUCv2hwtuzAPJVn3FYy7r7aVj929QXu
	 YVSJq6SVYi9D9Ef3DsXhtp0n1Dg3qinpsKwMl8TQILSmenIMmwziP5r9N/gYReSEko
	 mOxhmvhZr0vvw==
Date: Wed, 23 Dec 2026 09:19:41 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, sudeep.holla@kernel.org,
	stuart.yoder@arm.com, linux-integrity@vger.kernel.org
Subject: Re: [PATCH v2 2/2] tpm: tpm_crb_ffa: Synchronize commands with
 device removal
Message-ID: <ayt2DYoGV4BGiqZw@kernel.org>
References: <20261223062900.736594-1-jiangtianfeng@linux.alibaba.com>
 <20261223062900.736594-3-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261223062900.736594-3-jiangtianfeng@linux.alibaba.com>

On Wed, Dec 23, 2026 at 02:29:00PM +0800, Jiangtian Feng wrote:
> The global FF-A instance, shared message buffers, probe and remove
> are not protected by one lifetime lock. Remove can free the instance
> while a command or busy retry still uses it, and it leaves the device
> drvdata pointing at freed memory.
> 
> Protect the global instance, message buffers, probe and remove with
> one mutex. Pass the local instance through internal helpers so an
> in-flight command cannot dereference a freed global object.
> 
> Remove now waits for active commands and retries before clearing the
> published instance and freeing it; later callers fail cleanly.

This commi message is non-compreheable.
NAK.

What are "message buffers" and all this other nonsense???

Br, Jarkko

