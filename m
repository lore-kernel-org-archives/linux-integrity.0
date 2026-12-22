Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976972;
	b=jirKFu12f9Es/PkRf7Tub/1AQo7sUTV1iVCe2XyiK9WYZMyhWsGKxHaM/ShuOebdX9hg
	 LEjJfFaOxW9kzpddcXmXiRWtJ2jp4xzQoa7uTxho+3KO+Fhg2oKAhcZ8wcXw3D7m5lkem
	 kQLryH43/Hpsl/IG7uSQE+epUDq6Kbi618FOoC/LwhGLrMv5o1p4VMRpIEMqd3dUDxjGB
	 GtPPhnAcjM6NldFRJvHpL/GC5BSyJVCUlddz7DJIDuprqxr+9hy1YrfDH+G2YLkECvESX
	 SfQBP1RhJtQ34BTb+bjEgHRYhySaW1S4WohA5Hjbl3WAfweeMEQvvaHmCK7SPYMcWDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976972;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RE5ylZCATl9G5dJGbwRt0+TK8Ib6gfIabFP7Zp7UIVw=;
	b=Wnq9+R9HcOFTzb+QEtOIy8zO07HK37hYbJGLHR+volRBGYr7LtWjgVCXZvJVMCI2rlPj
	 e0oJm3Kf8e7YtBnVwmkr4LvFZEw+viFBM3qeeAuU5AyOOcwafTtp7YXlyDjck+xRM5uk/
	 S2GF+TieULCML2vk5TZnA28KRqAqidcTqXY8L09v960OYmhxay7Mdp1ZW/1yK88LIIGgn
	 pg245ZAXbsKJGFDbwptD8ym4oWFE88rF8p/HZxybB9A+cFQV5VIJdZ7KkdlUdOs9hz7Q+
	 rLX3L6CYXrMseNHMomaJa8I0AJdOFsWNiwuIp0pxUAALUsQHHnRiWaO4QrS+e/rDdjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KAk/eoTF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5C8FF606A31A;
	Tue, 22 Dec 2026 22:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAk/eoTF
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5DE721F000DA;
	Tue, 22 Dec 2026 22:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797976971;
	bh=RE5ylZCATl9G5dJGbwRt0+TK8Ib6gfIabFP7Zp7UIVw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KAk/eoTFXE7veUzHHj4/Y3S4BfdBV/4JQfyQ3gZ7NosAA4bZnCtqNQhSHoMZfnBF6
	 bpxdnGLS2k/GtV3/hFtteqRieqanNe9mlKoZYI4t3xylrOdf/yReXIxQO/vsbjLBr/
	 /LjoXXUsGuv9matJ7IevonEI3lCx3lkvEwgp5ZdlqU7G7DT+NWZuKDUOOviwPaBZmR
	 NXuFHZ2j/ril2uQ5gvixg6RU6zA11hzlXl7yymW05RnR5IvRX6uNe3WnnFDu5R/jQi
	 9eMNsHKCtlMx5R2ehTuQ5NLyqQl4YKhkmScnzfT7477xaa1mYn9UEeuL2aQMl53Tyl
	 jW7NG62WAbYEw==
Date: Wed, 23 Dec 2026 00:02:47 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: l1za0.sec@gmail.com
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, noodles@meta.com,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] tpm: flush space only for resource-managed commands
Message-ID: <ayrzh1GMIhqla4XW@kernel.org>
References: <20261219044643.3921444-1-l1za0.sec@gmail.com>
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
In-Reply-To: <20261219044643.3921444-1-l1za0.sec@gmail.com>

On Sat, Dec 19, 2026 at 12:46:43PM +0800, l1za0.sec@gmail.com wrote:
> From: Haocheng Yu <l1za0.sec@gmail.com>
> 
> A failed command sent through /dev/tpm0 has no resource-managed space.
> Flushing the chip work space in that case can invalidate sessions left
> there by a previous /dev/tpmrm0 command.
> 
> Only flush the work space for a command that used a resource-managed
> space.
> 
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: e3aaebcbb7c6 ("tpm: Clean up TPM space after command failure")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  drivers/char/tpm/tpm-dev-common.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/char/tpm/tpm-dev-common.c b/drivers/char/tpm/tpm-dev-common.c
> index ee91f45..5c12a11 100644
> --- a/drivers/char/tpm/tpm-dev-common.c
> +++ b/drivers/char/tpm/tpm-dev-common.c
> @@ -50,7 +50,7 @@ static ssize_t tpm_dev_transmit(struct tpm_chip *chip, struct tpm_space *space,
>  
>  	if (!ret)
>  		ret = tpm2_commit_space(chip, space, buf, &len);
> -	else
> +	else if (space)
>  		tpm2_flush_space(chip);
>  
>  out_rc:
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> -- 
> 2.43.0

Stop sending garbage like this. NAK.

Br, Jarkko
