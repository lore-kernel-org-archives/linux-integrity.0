Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022052;
	b=i8Mqdo1ojiaqP0eXMdt9lbq5npW+0nxRlHNbtdeW/ZMQjWHsPCDx2zoYqnkzSRuxdLGx
	 Yw/xZj8DYOgunOa7SpCyeq+eDOkpH8r0cv2jlG7NkMPu+Qp1eWpWO+jbRXmT331mNp1vz
	 kBhqib6UHBldEOuE3vL/q4RtUphjAfvgmrR/ohz4LmWmZgvhUD9ZgQvntF9G3qcJDSy5b
	 a4+g8+m0VeuKdvyQhLIh8A3NF4n0IjOmwCL17HZ4Gq6tOmADmzXBqd3xiUaXvUsxi/YNX
	 OdIr13Ma1gzgMjM9qAlAATy4N+XrHarpKRuXqaY7919NGj0OFIh4WJbuYnKSlHx7crA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022052;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gw3VX3usfpl96JI1iSUnLrwkOwrs9dIOKFWn5zUWXiw=;
	b=RN6Ij2sqj3FmUaMPWELM6xSIjHWBrVIQjR+nlpVUXyT64ZF90jK0FNCknoYxTf1O0GUi
	 +jAFcbV+r9egVK5luCfV/w6l4wldVk61GPuxOlUlNr5oiLS1reig4uM/8cQZyUj/kv+wE
	 i3fEJx07nzpyjGj/fObFhpTz0/MIJGtm12nJJOYN0dbMX4Qrhj9bcOC9mpHRU6Bzct2Rd
	 k7WeUG6TPhoHQqPMit0+SDT9rcv6YGvWRSB2kV276lJuw+YtElF5kj3Sr+eX/pVE+RKyf
	 iym3NPiLHZIBxjxaa5rTFRAYo3RrPEEA7bKin6QeBMOxp6zGe5lKbHw+R9fOLKhVDTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJFMZIMH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A374B606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 10:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJFMZIMH
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9A0D61F000DC;
	Wed, 23 Dec 2026 10:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022052;
	bh=gw3VX3usfpl96JI1iSUnLrwkOwrs9dIOKFWn5zUWXiw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EJFMZIMHO0zmr+xFWfQ8jWlh9qe2Qzxykn0nzIOC9sMus9xXw99mYromyO5Ich2WF
	 hR9IyeuvuiqbbesubhFODZBbBIFU7umskFLrf+QjMOOkdutF7CrAOHhbOVuxXSbuYX
	 rNqvH/FXbbNw2PSV3if+qTneDoXJ6BJpw5Q6potVZp1QR+A0ZxOiCPUM5zIqu+0RhH
	 inH/Wpiu4y1jsMkIPMj/DdM8DnblykgRCmNOf9dMckT102/SU83vMTg7N1GU5inst6
	 muT9G8cO3lySnBKp/u7CU4W1xe+sqEmeKas7DMMZhYdBwQ/nxwMChf5Rs76bwFXHHA
	 jkj3OyWVE7YZA==
Date: Wed, 23 Dec 2026 12:34:08 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: peterhuewe@gmx.de, jgg@ziepe.ca, sudeep.holla@kernel.org,
	stuart.yoder@arm.com, linux-integrity@vger.kernel.org
Subject: Re: [PATCH v3 2/2] tpm: tpm_crb_ffa: Synchronize commands with
 device removal
Message-ID: <ayujoCasWp_2HfA_@kernel.org>
References: <20261223080148.1076766-1-jiangtianfeng@linux.alibaba.com>
 <20261223080148.1076766-3-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261223080148.1076766-3-jiangtianfeng@linux.alibaba.com>

On Wed, Dec 23, 2026 at 04:01:48PM +0800, Jiangtian Feng wrote:
> The direct_msg_data and direct_msg_data2 fields hold the FF-A direct
> request and response registers for each instance. tpm_crb_ffa_start() and
> probe-time interface version queries use these buffers while a command is
> in flight or being retried. If tpm_crb_ffa_remove() frees that instance,
> these paths can access freed memory. Later tpm_crb_ffa_init() and
> tpm_crb_ffa_start() callers can also dereference the freed global
> tpm_crb_ffa pointer.
> 
> Replace the per-instance msg_data_lock with tpm_crb_ffa_lock and take it in
> tpm_crb_ffa_init(), tpm_crb_ffa_start(), tpm_crb_ffa_probe() and
> tpm_crb_ffa_remove(). Pass the locked instance through the send, receive
> and version helpers instead of dereferencing the global pointer there.
> 
> Remove now waits for in-flight commands and busy retries before clearing
> the global pointer and ffa drvdata and freeing the instance. Later
> init/start calls get -ENOENT instead of a stale pointer.
> 
> Fixes: eb93f0734ef1 ("tpm_crb: ffa_tpm: Implement driver compliant to CRB over FF-A")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Yet another prompted gibberish.

You are doing quite an intrusive change without probably understanding
what you are doing other than being a mediator for LLM.

Please stop spamming these, go to the drawing board, and be sure that
this is *exactly the right change*.

Did not read the code.

Br, Jarkko
