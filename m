Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148818;
	b=1s0Snq7WeSB2ALlYE9FD8U3vVkvV6b8krMvZPZ+1R52U3KHGsELxDesmkeVb9v/U6JJK
	 yT9Sk+AWczbDrWwwM9Lm5AWugCk1t+VAFEq7kF0Sm9GUX35WsJGLKqItxuBSNHdiqPzZU
	 7rcM8IzODT+gFJaDqFSgDg/o9O7ttVIfW8TMF5cqXJsP9GMxneUuvT1uORxCOCH95H73L
	 ii8KdanskvR21zg1W5B/Hto+6cGDBHgjX3EgXARltpwphuVYq2jQFrtSiDQRUwlxa5y9j
	 VNYcLAc/1maSBuSEYiHyPoXngPicPHpoauHmqm4B14cMa0OkL2+9ZwnPrN18lo9JspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148818;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BamQN0Ehqf+6AnxhkEeUne8fJ47Ez8kHC6lXRvcbLr0=;
	b=zhjvQ3TU2mnUtLR+m/ua0qPs3yn0yrCMvHgQ0OFFrKJylZVn6osMj2clMh6g563P8UQU
	 pRTF4+pqyWqouS54q2RNtVSMq25CiigRQh4f9yeJBbU0NobTu5qFRzWyiC1qlDBQbyXZU
	 r7FCfWfmqddRU0J/8olfnc3/OcWfkQKCf8DxoI939urO6gN5sOx4VO+mCDK2STBQb0kiH
	 cUsZLZUBbXF5Jc+1OERfZUkj0MQ9JHP7s+ir6oCnlQm+j8YxlQF8SK3U2MZgXSdnMMjGl
	 qu2GrCfrqHCjKzvxBibdqm5X+PGp3O7CuCJ4SbzIgrTB5sRWohZTfeAlK7FZ2EDrwWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="guo/3wCQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id E8CFE606A31A;
	Tue,  1 Dec 2026 18:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guo/3wCQ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DDD561F000C1;
	Tue,  1 Dec 2026 18:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148817;
	bh=BamQN0Ehqf+6AnxhkEeUne8fJ47Ez8kHC6lXRvcbLr0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=guo/3wCQ/BPk1tc852HvoPn7ollxau7pVKG9sKlYPHhWi067VFnRWQ5Rm2RhnJG8o
	 enONB9C/+AsG9jYjhXsULodBpdWp8tkiEHtsV8CzIMXrfpr635vTWxKI0kJDYa0xrE
	 7+ci6AlXQvsrzbkyC+SRpXH1DN3IIPZHwZKInM1zeGyySw+oobwyvGBs/wbgwhrsOq
	 LSMtNeq0Y6OOQWaIUts5TCIIAf6NvipGi8ro9ShBgoorLLwH/haTHGvX7+75M6w5PS
	 s9mHbmyGv/M18nz6wzbaZ0D0cXKl36YBhfmzdZ/JXwMx+OV2Y4t4+8QMSqrJrRp65R
	 YLQQFSQFUKiEQ==
Date: Tue, 1 Dec 2026 20:13:33 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: Jens Wiklander <jenswi@kernel.org>, linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
	linux-integrity@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>,
	Sumit Garg <sumit.garg@kernel.org>, Peter Huewe <peterhuewe@gmx.de>,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/3] Add TPM support via Qualcomm TEE TPM TA
Message-ID: <aw8OTXExfMRw3xPs@kernel.org>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>
 <aw2nAsAvYvMolv3X@kernel.org>
 <6a053fc8-d646-418c-b885-23876b617921@oss.qualcomm.com>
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
In-Reply-To: <6a053fc8-d646-418c-b885-23876b617921@oss.qualcomm.com>

On Tue, Dec 01, 2026 at 10:45:18AM +0530, Kuldeep Singh wrote:
> >> Hi Jens,
> >> FYI, The dependent series[1] and this series both are now in ready to
> >> pick state.
> >>
> >> [1]
> >> https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
> >>
> >> -- 
> >> Regards
> >> Kuldeep
> >>
> > 
> > I thought that I ack these and they get pulled through tee tree? Not
> > sure what is expected but this looks TEE patch dominated.
> 
> Hi Jarkko,
> Yes, you R-b'ed series[1] and this is expected to be picked from TEE
> tree due to the dependencies. Likewise you highlighted in older
> thread[2] too.
> 
> Jens will be able to collect your R-b tags while picking the series as
> b4 will auto populate it. If needed I can send next rev with tags added.
> 
> [1] https://lore.kernel.org/all/awBEwJf3CIjTvtid@kernel.org/
> [2] https://lore.kernel.org/all/athuhfkfGPZp_YXT@kernel.org/

OK, just sanity checking :-) Great.

> 
> -- 
> Regards
> Kuldeep
> 

Br, Jarkko
