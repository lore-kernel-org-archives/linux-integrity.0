Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792155;
	b=r886KtWoZoZC6q6esL4aocgYGuFqmI/sErShZCqqzwhBO6YDs6/zS3sJkHCDAu3lg0HI
	 zNpN99yQxvpSOm89NW6dQItUJA+zMFyHv6azK0HkYx55xFAOGQ5FB4p1s2/NkniYm60/S
	 fQ6CKmvxITYR2XG/UViqmLltSaMQb+/njK5E44URMCcU1+z9Ve9wJR2lDbqmu+WWkmNkC
	 48clqVWSKLpt6OgmoORBimiV0Cp3pZe4m5r5SnY3GK6dNHbhEVpLnsySUxQt4zQd/dfU0
	 fxWLd+F0LJ3R8LegZo9RAw69etFlO+mFKu+zIBeiASf6REZvwEk66mZfYa8MSt+oO4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792155;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=did99YxJ3qvQTS7CWVZA4dd/BxSWG1aIYWhtO3UFzvU=;
	b=1QYeJdT/G1RrX5mld06H9JOlmhR0TcY9hE19Cz/t1FjkkOofZzNjHuiC1AtqlUdPfRri
	 1VRZpXJxqj70DE3+sw0/FVUdAcqeBpTwYsDRqevKn2KKmOUMnbcAa4iQzTm/oTPSx99I8
	 +JXdAtTokT6sBvKjnrAXvXsfT1G3SFOiz15Wxp7HIjdJiMrr3147GNzWDQDrvYvnbyVrG
	 Uxsnaqu5vLOE7vOh4Q5SGG/Pf7myFASaZRqUFguGylirkGYGWbr0K1DlmI9UtRKlSG8nQ
	 A+yI/FZal3bJV4sXnSMLIT5jCJsqC4XVfTWdx24GeM0gdspyBu4trCJ19Totvv6+/WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9I6mRQn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 82C6B606A31A
	for <linux-integrity@vger.kernel.org>; Sun, 20 Dec 2026 18:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9I6mRQn
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7B77A1F000D9;
	Sun, 20 Dec 2026 18:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797792155;
	bh=did99YxJ3qvQTS7CWVZA4dd/BxSWG1aIYWhtO3UFzvU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m9I6mRQnQoLXSVWIgRHibe3BLcoYPrx2y8Is+f9M9Pdtw9wuqHPDmc564hAR4Gm3I
	 1vX6F/JNHB3fclvubtEcZIturygAMEeOeZ6yMO8pr6mGAZvw6DGlO64YdWGwU4alG7
	 5rCjGv6aiTlnlLqRBDms8xnekSzV4IlKkBa2ax+0N1Hz01VFPA11JmqGlj0z+6iowZ
	 xttK741PVDMpjgqUkTXBVYXLPiyBGcukQccGiFgNgGUluftXM+0RbcuuMHLaaoMZnO
	 g2P7LSUmDZ9eMtBTIMJw0S8Pe8XqBFblQBNcfWTiZvyrH40aLxAGiO0ahfGYBcjPsG
	 ENv6zrRdUJZCg==
Date: Sun, 20 Dec 2026 20:42:31 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>, Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>, Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>, Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>,
	Stefano Garzarella <sgarzare@redhat.com>
Subject: Re: [PATCH v3 7/8] tpm: vtpm_proxy: Wait for the response in
 vtpm_proxy_tpm_op_send()
Message-ID: <ayghl4JvOHzXGplu@kernel.org>
References: <20261220174406.2545901-1-jarkko@kernel.org>
 <20261220174406.2545901-8-jarkko@kernel.org>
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
In-Reply-To: <20261220174406.2545901-8-jarkko@kernel.org>

On Sun, Dec 20, 2026 at 07:44:05PM +0200, Jarkko Sakkinen wrote:
> A response can sit in proxy_dev->buffer until the next status poll:
> 
> 1. tpm_try_transmit() finds no response and calls
>    tpm_msleep(TPM_TIMEOUT_POLL).
> 2. vtpm_proxy_fops_write() sets proxy_dev->resp_len and wakes waiters
>    on proxy_dev->wq. The task in tpm_msleep() is not one of them.
> 3. Only after waking up does tpm_try_transmit() check the status again.
> 
> Set TPM_CHIP_FLAG_SYNC and wait in vtpm_proxy_tpm_op_send() instead:
> 
> 1. Wait on proxy_dev->wq for a nonzero proxy_dev->resp_len or a
>    cleared STATE_OPENED_FLAG. Use tpm_calc_ordinal_duration() as the
>    timeout.
> 2. Use wait_event_idle_timeout() to sleep in TASK_IDLE. The timeout
>    for TPM2_CC_CREATE_PRIMARY is 300 seconds, so khungtaskd could
>    otherwise report the sender as hung before the command times out.
> 3. Use wake_up() on write and wake_up_all() on close since
>    wake_up_interruptible() does not wake a task in TASK_IDLE.
> 4. Copy the response into buf under proxy_dev->buf_lock and return
>    its length instead of requiring a separate ->recv() call.
> 
Cc: Stefano Garzarella <sgarzare@redhat.com>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
