Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598423;
	b=B/wwgsfZr92K1LoYU34tvGGxIbIepnOiNt6KxnNJON12pNbZ1wrDATRfUKut2kV4ehz+
	 Njdlyoscl0Z5y6vzla9j+7s8NUmJozUJesfX8F/17gEbnv1h3AK6jEZVSZgsj4m6EebfL
	 YgylpyMcN9VzOtm2qUrk0zV9gqjt6UaXq+krWhX6BxyBobDshQkDFNSbw2+HOEf3KQ78I
	 TfCHlwKZHozzChF39h10MBha2gqHj+VcxcgCCY0BusnkqILTb1XOy5Vq7f5L0uLAZ7AjH
	 /GkCGSu173zHoIuFFi7FWwyG9zrwNG6Vhp1sNtiC/1oskSUmhe6CzbkXjfFcqQmE0qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VT5WEUxXbA85Bj53YexIFiKTrSh+8P06M5slY9ooq7Y=;
	b=rB/GzXlj2ZUp6Bk7t/B0ahvSYIeIQGKJVEXWUy0x+sKP9tsgTFm59UqTZ0F54LrLU8PA
	 8M5TehO4fDE3twb4NhBn6NgYHTFbQYkvsMpAY1l3ruDS7caJswl/+LbiJP/S9cEPFm/xe
	 XbleuO+4NOQFhCx42qbIQq0ekC6Y/XHFPBVko9PZuuKbRq4u8HGIfRDLe4w6rnld04yyk
	 dE/SXlJa6gkh5UMrqey/q9tS0wDVht+wVIQ1QrWPrVPXu0cVC3/J/6KFQWZgDXCj5DfMo
	 i52Bu3iyl2kQaBfNtJGuUmhdLPhEoyiMGnjEDDAguCNbcOML3DarC01uYMOiEnco7jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAsLXsYU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CC160A262F;
	Fri, 18 Dec 2026 12:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAsLXsYU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4D631F000D9;
	Fri, 18 Dec 2026 12:53:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598423;
	bh=VT5WEUxXbA85Bj53YexIFiKTrSh+8P06M5slY9ooq7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cAsLXsYUzato9TsUZnwH6EihauZ2qZlzKeERcGnzz+JoVaZiTCSjJXtFMzrjr/DAZ
	 k9tTjb15ptLuuidLP8TEEJoUy4i2/ewIm5xPKbuoVBrqvL0c+PdMfUCW0s04uxn3+j
	 AhB+G6edZcSNz1H7oEqsxtG/KgzBttVJeQL7pqDUZ0JQ8/l+5XYoxOBS2YhVvknV3Q
	 PivyGA19n9JW/fn4S2qqvVjbrcIcIpk3Ax4e+QUrbq8y02Nc/VRRgnZHVYdOtWZTAO
	 3F7ObQ8kNM3lNkMwVPhnvZKnL5lcNT8+WdZDT/hcEq2jEhd6x+3ZKS3LsFg8g3fSeT
	 VCLO0yjIMtM7g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Jim Broadus <jbroadus@gmail.com>,
	linux-integrity@vger.kernel.org,
	Kaptan <kaptan@myarchieve.net>
Subject: Re: Backport request: tpm_tis settle time for Nuvoton 0x00FE (6.12.y, 6.18.y)
Date: Fri, 18 Dec 2026 07:52:58 -0500
Message-ID: <2026-12-17-1-daily-reply-0040@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c3007d3f-7616-4368-af9a-3ef09fcde565@myarchieve.net>
References: <c3007d3f-7616-4368-af9a-3ef09fcde565@myarchieve.net>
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

> please consider these two commits for 6.12.y and 6.18.y:
>
>    c4d52950536b ("tpm: tpm_tis: store entire did_vid")
>    661f4d304960 ("tpm: tpm_tis: Add settle time for some TPMs")

Queued both for 6.18, 6.12 and 6.6, thanks.

-- 
Thanks,
Sasha
