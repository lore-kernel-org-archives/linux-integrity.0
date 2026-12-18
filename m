Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599157;
	b=yPMBujqbVD1Qy/z30YpEzwVL3C/Fs+yc7rExCUj7MX8WfuvrgnnG/MBJpD9Xh43AQBOA
	 jwsTDXz4lDsTMry74XqaujpQGdNq17jdqKt8cUSUatO+UrA7wbG/kWbfoFF9RIkNNTs5L
	 +pxU1C0ViCwEhtxIs/9zdFxM+leEuw0NORVi7uCNpcx5DJ1xlJnjlfZwsyYXe1vsRnWAu
	 UJo8LRp4HeRVxDs10uZIk3Oh1CuXM/TYZIcTab1CedvnqD8oCL6/xlDO30V+RDgtOZ6FE
	 3nPs9q1oM0yJUBNcvKQ5J5Ci+18wr1yOP0lnOhsxcanYyW314nWO/GMot/zDLmCi2PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599157;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cQB+zVaOOquQULg7gzjJdJ80ljG7oTthIoyNSTcPbUQ=;
	b=fcXXIfaP6zPk1I8MIZ9rOv0MkUSWq1efHDOli2s1UKbtEHms447GZeAZM/9otON/fbdo
	 liGJ12RNrC1cAVncmnxLzSDdAk2+yYnWuxgUJyocxX0R5d2r3ZuTpxe97IosPc8G+RVup
	 xectL1iJq238mfRoOfGGS6GQLH4FFOleoqOlY5uC4R8FdFLkFjvkO9/D5rcuqO56eMJyq
	 iyAjow+ABIHTFYYIiTmOSEzEtQAcTkpNFn07aCgJer1sGET9stz2SQosACPdTywMIR6tV
	 84qIB+2XmNAryf/rX9j6IiQpjipG+H2iO+gT98VeENARP2d9956JpPA2fkj8q1GJJ5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dHizg/6/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 68E5D606A6A3;
	Fri, 18 Dec 2026 13:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHizg/6/
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7971C1F000D9;
	Fri, 18 Dec 2026 13:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599157;
	bh=cQB+zVaOOquQULg7gzjJdJ80ljG7oTthIoyNSTcPbUQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dHizg/6/nJglxLUKuyi6IihRv2E2RSOef2wPiGP06/xuQb4ayF4iiDFqlzzGXd9kt
	 XcqXhkz6kV7kTFdv57N1XZdTBsBIRoacawqwJktkpF4/gBgNE5J5qLxRjJ8utrzLTR
	 qJs9SxDixPYljE5wVpvcpBvPPjF3yDSBPML6UOJbyWJxyyqPFaXw9OBgd2+1ivzdFl
	 ijvNZ1a+82lFDmQ7sSC8zr3QsGMDClBrAshj6Ut1TRTxWiQafLuBueIbPOho6vQ1Vo
	 7d4gek9WK0YprWacMdwOJz3RSKAQpVu6aVuUKlAiTz1g2ghSF6J1XmPilk52S0de+L
	 GSekFb/Xd0BzA==
Date: Fri, 18 Dec 2026 15:05:53 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Jim Broadus <jbroadus@gmail.com>,
	linux-integrity@vger.kernel.org, Kaptan <kaptan@myarchieve.net>
Subject: Re: Backport request: tpm_tis settle time for Nuvoton 0x00FE
 (6.12.y, 6.18.y)
Message-ID: <ayUvsXrwALzvDrcD@kernel.org>
References: <c3007d3f-7616-4368-af9a-3ef09fcde565@myarchieve.net>
 <2026-12-17-1-daily-reply-0040@kernel.org>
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
In-Reply-To: <2026-12-17-1-daily-reply-0040@kernel.org>

On Fri, Dec 18, 2026 at 07:52:58AM -0500, Sasha Levin wrote:
> > please consider these two commits for 6.12.y and 6.18.y:
> >
> >    c4d52950536b ("tpm: tpm_tis: store entire did_vid")
> >    661f4d304960 ("tpm: tpm_tis: Add settle time for some TPMs")
> 
> Queued both for 6.18, 6.12 and 6.6, thanks.

Thank you Sasha!

> 
> -- 
> Thanks,
> Sasha

Br, Jarkko
