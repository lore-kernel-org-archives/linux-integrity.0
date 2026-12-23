Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022218;
	b=mLg7SmWAzH671AUGERGp363q2LoY09yFJB/zeQy5UICIC7ZtUhotPCQ9tQ9JfQh9UNDx
	 rDYml3f7n/oNyfuYy76347foVdPXhGv3JqPFOSJ3XAhhzu+ScvTE5biYU6CvHH5DHPb7O
	 dT5cQi3pR8s4d2SMzYQeaCi1umESkq47scj3eTXVAc/4Tjn9MInqqhYohMnDQnMvwxmFy
	 iK/m8trplLav1t7ugJYkKu006HS9hx6ZSyjJM496CN2WbvkQf0yOCp+0CMX8yqqGdz7Nx
	 6mp/rsUVX8gOAc5aAPcKlxJfvzsvg/fnyydXJBoysM5LJiqrRIHxwZxkjgMXTvzJa3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022218;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vYDYqcCCtm64w2XA6+5J2EX8gfen4W0mQuYR262AhUI=;
	b=MTXb0+B+HDyZYrR0gWpPZ8AzqA4uMoiyON73QmB5ODegkW4AN2IlehvisrJolOOh0hAb
	 uHDG9ldZ6jHRvTGc7WCnI/sSAhAnUHMZFM1Jk0gEzIvoa7qC8DkeNOP4p/AQgCZJXEymv
	 D3IQ2f7Bq4IQcXO6DTDQUjbvBnCBCmufup7CYHgVUDtNWo3bkeJN+GB9cTbKOa7ID+j+p
	 p1QNyQKSEmuZ5s+2MQizirXGlS80JbXHWKkhVkxa+MUf8ojPMeDIM9lz2ZJlk5WUlLPha
	 bJssNNZbimJr5PR91BO3ZQO5JSWDiKbsR5qKPUKsUTl0NagC178pCekYRNJH65A8mXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzQQjT68;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id D529A606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 10:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzQQjT68
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E0A111F000DA;
	Wed, 23 Dec 2026 10:36:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022218;
	bh=vYDYqcCCtm64w2XA6+5J2EX8gfen4W0mQuYR262AhUI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RzQQjT68ejPOkVPpS9rr2P20dOekSIKr/m66xiQATwMCax+LqjE7eKeFIYtbWDuJW
	 cOhc7fwzmdXmDeBlxLIHgg7zkFhMI9J6ZlzSwmROBXdaglSCNNoRBi7nOuzUPwEjkv
	 zbw3qB1PSBZGVkzdhaRpazbW2Cpjc+ZyUbmIkr8mNqaeRvRP5O2iZIvMHFTpiKyZqm
	 4ksjVuuVQn+g0oZqM1IY7Iwf+xpTIUKuOh8Qp6fP6s7wIxHCCMZVz0fLkBuq827TrW
	 njB7oZJ3kIWp6ru05z+Vyd9i7pamqHs4z0q/qghPQ4Mewx9kgxG3xguMMvGKHouYGy
	 rY10EasNatXGg==
Date: Wed, 23 Dec 2026 12:36:55 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: linux-integrity@vger.kernel.org, Peter Huewe <peterhuewe@gmx.de>,
	Jason Gunthorpe <jgg@ziepe.ca>, Eddie James <eajames@linux.ibm.com>
Subject: Re: [PATCH] tpm: eventlog: do not read the log after the chip is
 unregistered
Message-ID: <ayukR8pWVUjVLGYP@kernel.org>
References: <20261223093040.447725-1-zhenwenliang@google.com>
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
In-Reply-To: <20261223093040.447725-1-zhenwenliang@google.com>

On Wed, Dec 23, 2026 at 09:30:39AM +0000, Zhenwen Liang wrote:
> Since commit 441b7152729f ("tpm: Use managed allocation for bios event
> log") the event log is device-managed on chip->dev, and since
> commit 699fb50d9903 ("drivers: base: Free devm resources when
> unregistering a device") tpm_chip_unregister() frees it in device_del().
> An open binary_bios_measurements file survives securityfs_remove() and
> holds only a reference on chip->dev, so a read() after the driver is
> unbound walks the freed log.
> 
> Clear the log pointers in tpm_bios_log_teardown() under a new rwsem,
> and hold it for reading from the seq_file start() to stop().
> 
> Reproduced on next-20261210 in a QEMU guest with swtpm and KASAN:
> reading an open binary_bios_measurements after unbinding tpm_tis hit a
> use-after-free in tpm2_bios_measurements_start() (10 of 10); with this
> patch the read returns the buffered data and then EOF (10 of 10).

Remove this AI test env slop.

> 
> This problem was found with AI-assisted search for siblings of recent
> fixes; I have reviewed the analysis and the patch.

Remove AI crap as it won't change anything.

Explain your change properly because it  is wide and perhaps consider
if it is the best possible way to fix he issue

I skip reading the code until I get a decent explanation.

Br, Jarkko
