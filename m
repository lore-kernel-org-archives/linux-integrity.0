Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127542;
	b=FAe5OOowcJYukq3+otMiw0N4wPWl8KADUvjWXRPhn+eRHhau966HWd9nFtXqD0q3ia3g
	 Lb+Il5V0gLAOAYNvGv+GO+NYgtO6z7aG9kPKmIp9R3yxARtQGAY7YPdY7w/8vAN2aq+X0
	 XcJcN2uPtI04+l5aJadxQU/aVmG499ua/v6qBIS4C4i9CX5TItkThPt7+U3Gn5MDBF33f
	 ygaoSRDzJ9ODyV1wIKHo6Kad+hyEFtMbhs1T2ZUb9CwT5DfXKMzUejeY/OwJ+F9rc05Wp
	 qYQ+zma8maxCUZq0I5EbOtA0mPwvANSSlXkymLj4zC45V8vLf7sKDqFPIiJ2uA64zTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127542;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=e4e+x2ZKk6TaK1zPvZ0SWGeZGpUBn99yjme/fYgRUYs=;
	b=295djuKvPjOGVB8vPspZlsrBqtwfG5FbnnQdkysYPI4aRi60j+7T+IuIB2Q01deZrFaz
	 535JTlYOgycjZx9hiShISfRCQYnPcuhn7BEdthkMq1dGBJB1Gz/vDte/YEZcGhUUg74x8
	 lLHRQ0mzpfP96hr/ER+bWaP1hfjOHk8ccOm7zvpFq3X+Af6iorPqk4xAb6cX0YB5L3VpJ
	 RZ30gAAAgXUUg69eaRvT8yuCREoG4IlBomeWTaJ24ETLQmOm2ZZ8eEE41eKMWzQBDGuaK
	 gBjFCwq+tVm2Esudn2PoV6syjviPp48e4YiEyBS/VI8S3QSGOBcE89ZG3ZyJRFVKf6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeEV9HOs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5FC606A31A;
	Thu, 24 Dec 2026 15:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeEV9HOs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 833241F000D9;
	Thu, 24 Dec 2026 15:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798127541;
	bh=e4e+x2ZKk6TaK1zPvZ0SWGeZGpUBn99yjme/fYgRUYs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NeEV9HOsnRywGod/REMXFDbCcEGjeWc0TTdE6DqhECfkxN0AXjSqnEyMWYvNqIcIY
	 u6F517EAW1fIuudzmQHfyd6sy3NqGbuwkFk9Rys+IQ7daxMDAm/vdfZe62GwIPv9fP
	 piokhJZ1BV5SO5ZG5JzSqEm4/AeSPUy79dutvpEF9DGPd5e0OE5i8CuD0c3V1K6dHO
	 OhJzbimmo0tezWMwl9bDxiiAxPuzDutuJ6xybboBDtzJ4u/2QdXhAIHFAanfSKOyjj
	 UUMoRsX69gh2jB9e1uYalFojxjK0AtEBb2rr1Ha7ksAlR2gzKQFB4ED7KXiJ3R9yIB
	 fbFBYNg1OOmRw==
Date: Thu, 24 Dec 2026 17:52:14 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>
Cc: linux-integrity@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Konstantin Ryabitsev <konstantin@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC] Pathwork guidelines for linux-integrity
Message-ID: <ay0_rvZ3hNkL61NU@kernel.org>
References: <aygAotEWWHdMcfcn@kernel.org>
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aygAotEWWHdMcfcn@kernel.org>

On Sun, Dec 20, 2026 at 06:21:54PM +0200, Jarkko Sakkinen wrote:
> I thought I open this up in public because I studied the topic, and
> want to expose what I learned in order to learn more; not as much
> to express any opinion. I just peeked and poked until I ended up
> to an usable mixture of tools.
> 
> Discarded tools:
> 
> - git-pw: Literally even curl provides more ergonomic access to
>   patchwork than this tool. I tried both and curl is across the
>   board more user friendly interface.
> - patchwork-cli: I don't know what this is but it looks broken.
> 
> Here's my best practices. Thanks to Konstantin for pointing me out
> to b4's pathwork features. They do help making something reasonable
> out of this mess.
> 
> Managing kernel patches with Patchwork
> ======================================
> 
> b4
> --
> 
> Starting with v0.15, b4 provides a terminal user interface for browsing
> outstanding patch series, updating patch states, archiving patches and
> tracking series for review.
> 
> Unfortunately Debian Trixie ships with a relatively old b4 v0.14.2. A
> newer version with terminal user interface support can be installed
> with::
> 
>     pipx install 'b4[tui]'
> 
> Configuration
> ~~~~~~~~~~~~~
> 
> Configure Patchwork integration in ``.git/config``. For example, for
> the linux-usb project::
> 
>     [b4]
>         pw-url = https://patchwork.kernel.org/
>         pw-project = linux-usb
>         pw-key = YOUR_API_TOKEN
> 
> The API token can be obtained from the Patchwork user profile.
> 
> Start the Patchwork terminal user interface with::
> 
>     b4 review pw
> 
> Automatic state transitions
> ~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 
> Automatic Patchwork state transitions are also supported by earlier
> versions of b4.
> 
> The following configuration enables automatic state transitions::
> 
>     [b4]
>         pw-review-state = under-review
>         pw-accept-state = accepted
>         pw-discard-state = rejected
> 
> The configuration maps b4 commands to Patchwork states as follows:
> 
> ==================  ===============
> Command             Patchwork state
> ==================  ===============
> ``b4 am``           Under Review
> ``b4 shazam``       Under Review
> ``b4 ty``           Accepted
> ``b4 ty -d``        Rejected
> ==================  ===============
> 
> Leave ``pw-review-state`` unset if patches are routinely retrieved for
> testing without starting a review.
> 
> Patchwork bot
> -------------
> 
> Kernel.org provides Patchwork bot integration for Git repositories
> hosted on git.kernel.org.
> 
> The bot monitors configured branches for newly applied patches and
> updates the corresponding Patchwork entries. It can also notify
> contributors when their patches have been applied.
> 
> Integration can be requested by sending an email to
> helpdesk@kernel.org.
> 
> When using the Patchwork bot, leave ``pw-accept-state`` unset to defer
> the transition to the Accepted state until the commits have been
> pushed to a monitored branch.
> 
> Maintainer workflow
> -------------------
> 
> #. Browse outstanding patch series with ``b4 review pw``.
> #. Review the patches and update their Patchwork state as appropriate.
> #. Apply the patches with ``b4 shazam``.
> #. Push the commits to a branch monitored by the Patchwork bot.
> #. Let the Patchwork bot mark the corresponding patches as accepted
>    and notify the contributors.
> 
> References
> ----------
> 
> * `b4 configuration
>   <https://b4.docs.kernel.org/en/latest/config.html>`_
> * `b4 review
>   <https://b4.docs.kernel.org/en/latest/reviewer/getting-started.html>`_
> * `Requesting Patchwork integration
>   <https://korg.docs.kernel.org/patchwork/index.html>`_
> * `Git Patchwork Bot
>   <https://korg.docs.kernel.org/patchwork/pwbot.html>`_

I wrote some tools with a compact Rust-idiom free codebase using libcurl
and libcrypto (no unit tests, no async, or any other crazy stuff):

	https://gitlab.com/jarkkojs/kernel-mcp

I wrote patchwork-mcp and sashiko-mcp originally as cli's but then I
thought that it is better mark the words sashiko-mcp and patchwork-mcp
so that they don't end up to a bad actor.

So thus, I implemented also 'serve' subcommand, which serves them
through MCP. It's there for anyone who cares (I personally do not).

Use of Rust was also a choice of governance because it seems to
always happen ;-)

There's three GPL-2.0-or-later licensed crates, one of which is
'kernel-mcp'. I created it maintain compatibility with things
like making sure that URL's are processed the same way:

https://docs.rs/kernel-mcp/0.4.2/kernel_mcp/

Example: sashiko-mcp map https://sashiko.dev/#/patchset/20261223001652.3530561-1-jarkko%40kernel.org

entry dismissed:1
[PATCH v2] vdso/timens: Publish frozen offsets after vvar initialization
Review #316870 · Reviewed
No issues found.
https://sashiko.dev/#/map/316870

Dismissed concerns
  dismissed:1   In commit_nsset(), timens_commit() calls vdso_join_timens() to zap the VVAR VMA before switch_task_namespaces() installs the new nsproxy, which could allow a concurrent fault to re-map the old time namespace VVAR page before the switch completes.

  reasoning: 1. Before commit_nsset() runs, timens_install() calls current_is_single_threaded(), which checks both signal->live == 1 and scans tasks when mm->mm_users != 1 to verify no other thread or process shares current->mm, so no local concurrent thread can fault the VVAR VMA during setns().
    2. Any remote fault against the task's mm (such as /proc/$pid/mem or process_vm_readv) is explicitly rejected in vvar_fault() via FAULT_FLAG_REMOTE returning VM_FAULT_SIGBUS, and find_timens_vvar_page() additionally enforces vma->vm_mm == current->mm.
    3. Therefore the VVAR VMA cannot be re-faulted until the calling task returns to userspace after switch_task_namespaces() has installed the new time_namespace whose vvar_page was already initialized and published by timens_set_vvar_page().

    ...

Transcript is not from the very latest version.

The latest AppImage's: https://gitlab.com/jarkkojs/kernel-mcp/-/tags/0.4.2

I'll write v2 of my workflow doc with these tools included.

Br, Jarkko
