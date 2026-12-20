Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783718;
	b=KSBY5DFv5h2vvBMSxhPUvfMqs97jeowAqphZCdO66M18k+kC3wRzM5WMRvO8gGtNHTp+
	 3jSU1uzug78pVj4g72PjX8P5o1KdnpsIcfGETha3CDqh9ESMfVVeS1RoF5N+1NfCIeQYS
	 aKxMBN1NfF8l+Er52Y+PW0SftA/EAzowR69Fsuwcd9USc1QcuUc7qej4ZCGy4d3V1KPSF
	 zzMOHachA7XKTW/bfd7fNqNw3YjXLomOVGic5ty5+7rH9Pt62Ph/3YGhf2tYbjtuONfV+
	 hhyxvC1ULTQtjtQIo+4qxs5rOk3Yg7xOP7s3jro5uAFXY/DedtwZpH5o3wHCF2rOReA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783718;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=cphdXzdbYtkLt082CvaTro/ht2JJYbpJTp6cCGS/6Vs=;
	b=X9suGYUJrHFDw6qltqxc5wLqFTfPl7TUvcBlHjJXDrC1bF9fKouuJ9Lo4z+1pBVcFDx/
	 AwxUmYoJNQdDkNTdQ6VrjpfXerF3Eg1VsKaFQZVog8ujWTZLb87u76YydipTS/BkoejSs
	 Ggz5dJTc6a8c689+LZn8zxZV5Gd5Xq55ocl7RJ6B+mqQaQjmRvgAoBdENjizkx3N6jT8T
	 xjd3xE6E1wVHGzTLaXT1sfwWoDJOWKJbemesWIgEQbwapsfx9hOJRNZ6UZllPY+Gj5omr
	 rToCGwsRTmIaBDwsbKtYEmojvn/dF5YtjN4ZjymvU72KtuYUG+Q13kiHl3+um02lgvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dV0WaMsl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 42B97606A31A;
	Sun, 20 Dec 2026 16:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dV0WaMsl
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 43F1C1F000D9;
	Sun, 20 Dec 2026 16:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783717;
	bh=cphdXzdbYtkLt082CvaTro/ht2JJYbpJTp6cCGS/6Vs=;
	h=Date:From:To:Cc:Subject;
	b=dV0WaMslWNl4VpdFhd8q3hdDch9L+M58Ii0FjDi024Q28GnnKuQ3EOvx/vWerRH5u
	 51fcH6Y2wtnbmhfZTT2IL+ryQGzqpqKlIM572KDYZS8djwxXDmOAJu6WDgsLnB24Bl
	 jVqB3I1lrkl6iDUzAbOWixBWRoCk4AszlK2MlusRNOMJLdK6rN1d5uPEkmVSdvpooz
	 6z013SFN2EndWcxQKiSBi6qlO4ibR9/MCkkRFmcgL/D5tqjfw/KvjlPPs+cvWiS/5v
	 wk3Qow7nCMEK+EG8wfnnRJsRPqBcTBjPreNVRuGBdmKt+BCdVWPy6BEb7/dNOFwnWs
	 +Mz8NJiTgYVVg==
Date: Sun, 20 Dec 2026 18:21:54 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>
Cc: linux-integrity@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Konstantin Ryabitsev <konstantin@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Subject: [RFC] Pathwork guidelines for linux-integrity
Message-ID: <aygAotEWWHdMcfcn@kernel.org>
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

I thought I open this up in public because I studied the topic, and
want to expose what I learned in order to learn more; not as much
to express any opinion. I just peeked and poked until I ended up
to an usable mixture of tools.

Discarded tools:

- git-pw: Literally even curl provides more ergonomic access to
  patchwork than this tool. I tried both and curl is across the
  board more user friendly interface.
- patchwork-cli: I don't know what this is but it looks broken.

Here's my best practices. Thanks to Konstantin for pointing me out
to b4's pathwork features. They do help making something reasonable
out of this mess.

Managing kernel patches with Patchwork
======================================

b4
--

Starting with v0.15, b4 provides a terminal user interface for browsing
outstanding patch series, updating patch states, archiving patches and
tracking series for review.

Unfortunately Debian Trixie ships with a relatively old b4 v0.14.2. A
newer version with terminal user interface support can be installed
with::

    pipx install 'b4[tui]'

Configuration
~~~~~~~~~~~~~

Configure Patchwork integration in ``.git/config``. For example, for
the linux-usb project::

    [b4]
        pw-url = https://patchwork.kernel.org/
        pw-project = linux-usb
        pw-key = YOUR_API_TOKEN

The API token can be obtained from the Patchwork user profile.

Start the Patchwork terminal user interface with::

    b4 review pw

Automatic state transitions
~~~~~~~~~~~~~~~~~~~~~~~~~~~

Automatic Patchwork state transitions are also supported by earlier
versions of b4.

The following configuration enables automatic state transitions::

    [b4]
        pw-review-state = under-review
        pw-accept-state = accepted
        pw-discard-state = rejected

The configuration maps b4 commands to Patchwork states as follows:

==================  ===============
Command             Patchwork state
==================  ===============
``b4 am``           Under Review
``b4 shazam``       Under Review
``b4 ty``           Accepted
``b4 ty -d``        Rejected
==================  ===============

Leave ``pw-review-state`` unset if patches are routinely retrieved for
testing without starting a review.

Patchwork bot
-------------

Kernel.org provides Patchwork bot integration for Git repositories
hosted on git.kernel.org.

The bot monitors configured branches for newly applied patches and
updates the corresponding Patchwork entries. It can also notify
contributors when their patches have been applied.

Integration can be requested by sending an email to
helpdesk@kernel.org.

When using the Patchwork bot, leave ``pw-accept-state`` unset to defer
the transition to the Accepted state until the commits have been
pushed to a monitored branch.

Maintainer workflow
-------------------

#. Browse outstanding patch series with ``b4 review pw``.
#. Review the patches and update their Patchwork state as appropriate.
#. Apply the patches with ``b4 shazam``.
#. Push the commits to a branch monitored by the Patchwork bot.
#. Let the Patchwork bot mark the corresponding patches as accepted
   and notify the contributors.

References
----------

* `b4 configuration
  <https://b4.docs.kernel.org/en/latest/config.html>`_
* `b4 review
  <https://b4.docs.kernel.org/en/latest/reviewer/getting-started.html>`_
* `Requesting Patchwork integration
  <https://korg.docs.kernel.org/patchwork/index.html>`_
* `Git Patchwork Bot
  <https://korg.docs.kernel.org/patchwork/pwbot.html>`_
