Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054789;
	b=TnbbhUddGcmd6juoUZRuW8xxujIrbd3QmHIa8xw8SCFL4ORaLNykEcJMVppf3ZH0U75t
	 wMTZX1rWtdFcG9IuDPHOc5cFSjr4ilxEtKs4Ru42jfTm7Rl/iQhVo7xCh0cCKicf65ezK
	 9XJgmfqxJpN+PS2BofQ37vXVESbcGkWRwi/9oe56ZJGeMpPszCGE9Glo5F3IVlXNeGDbr
	 ee4MboE0GUmCkUkcvoZxg2HjLrIvpdFzwqd67yXAGWTdWwCl7OxdYIuFG66Q1+QuEiJCn
	 XLyEmMjaba7ECHD/Fp9l24xlfhnDeeaAMhEv16DIV9Hb9sGbHfsOWOMOmlHkpR83tEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054789;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=P3+kgYMpgdtHq5rKHxsOPoyQ8z82rJhc77QTArLJM8Q=;
	b=RW1ZakbHypxfUlnz++ZHYJvWemzMQwmL1p7kSEQh1HQ/g64Dks4wR6iYF1BcUY4+oZUg
	 yVd+kXzG4yHpMFHBn5sm4sbrnhQyzOv+WSxcg/eFN1gGUghz690jg7Q8eVemBqlfqQ3bn
	 shjJPBRY5vIkflLRNjhOAu4Jol5iHqj2A4qr2i3GEAimvQRjjNyX0d1R56HQ8KnK/Mo0J
	 mFrZIdKdgwR6nWmMMr5yi1QiNrSiFaysDae7W3prV+wp5LhFAGP6pfmcSfwYNZdOTLUTr
	 B5CV+q3w8kX8lAff2EdzfIc640lPzDXUwGIPlZtAFpd7LPB8vGLNVPup9dzv5fUE0aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnwEHnbN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3BA606A31A;
	Wed, 23 Dec 2026 19:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnwEHnbN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F30EF1F000DA;
	Wed, 23 Dec 2026 19:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054789;
	bh=P3+kgYMpgdtHq5rKHxsOPoyQ8z82rJhc77QTArLJM8Q=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=lnwEHnbNaNiDOoKyXNad4Vf2rqk7XbHgRy+CCMOD4AAUiW9KszsimJ9g3vB9odXjY
	 b3sxp2PXMoFqjIyK+uCx2byjW8v9xgLFNOJ+Xv4fFmMufRx3lyihrNZRfC+5gc1n1E
	 tkDc4UulYZbdxaCKil2I5aQd79M6a879KV5aSElMvOrQqHabAc8xHCPg/FrZZWDqGN
	 4StnB2pmyX/1bwfPqjztO3hhFsLpfU1kxKzD3XVlHMRxm8ospzHeHEHx2t8CqC/Bp6
	 k2zkM9XOrHNB49gYGFbRHw07ddRu2VBZcbSlFdkJYpHCGlJmqDrA6hLRIyiQ9MWNr/
	 uaFxKc9RnUKag==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D023808236;
	Wed, 23 Dec 2026 19:39:48 +0000 (UTC)
Subject: Re: [GIT PULL] integrity: subsystem updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <01caf239c381cbf4c536949d3c205c6266670691.camel@linux.ibm.com>
References: <01caf239c381cbf4c536949d3c205c6266670691.camel@linux.ibm.com>
X-PR-Tracked-List-Id: <linux-integrity.vger.kernel.org>
X-PR-Tracked-Message-Id: <01caf239c381cbf4c536949d3c205c6266670691.camel@linux.ibm.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/zohar/linux-integrity.git/ tags/integrity-v7.5
X-PR-Tracked-Commit-Id: fc113587386e1db82c95d9cc8e638b4284c34d88
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: be3ef4e8a41c3cd987d83a4e04f1c26d1aeec347
Message-Id: <179805478743.1912100.10257759560287329526.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 19:39:47 +0000
To: Mimi Zohar <zohar@linux.ibm.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-integrity <linux-integrity@vger.kernel.org>, linux-kernel <linux-kernel@vger.kernel.org>, Roberto Sassu <roberto.sassu@huaweicloud.com>
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 22 Dec 2026 19:28:49 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/zohar/linux-integrity.git/ tags/integrity-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/be3ef4e8a41c3cd987d83a4e04f1c26d1aeec347

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
