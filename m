Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056838;
	b=UGfJ/w3vLnfPT6KoGM10d1B690x/mvrq6w3FyzALNtWLQKMSzwlVrkHlSyikbSwIFkD5
	 9vxLItoW9CekIfTafQhbhWI7SKEOh+Fh67dqtEiJwkdevDoGQrNgbYe2FmPG9EmcUAT+F
	 afm4inn5AMajkYZwGZQOea/wnlb+ZwzVyPm9fvi5SPLtcktxtGowBaevbeg2WwpQLeTBt
	 pRjqT/NSk6bOc+y96xFaiUyScNoNrikTVlTFb2ui5haf/MhtwCdWiQlyNXcWzf7aWeOz7
	 fFrxkoAoPCzvZr4rXs+zPpfWt8MKjFx7bR+FWm17bxGbFftCVWEYvs1bngUBPGZ7ixg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056838;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bqcurmT7Njpn4NqvCCJeYvuhQBN4DPxP59qEulScvzU=;
	b=Wb6+P25YjH9OLaAYsgFGAQ+6gGSpc6Rkeg+jdfR9RrxNPypBAgmi0jouVUQc9sZvf2MO
	 PpNsrYyGenIbdT0uqhko4MBAmWLhv8k0HAQGRzAfuzzdKMmyI/Zxg6ImWLbjR1XE8Ite5
	 XXpbU27Kix7ZKdzAlmbIceJCtrshoeVZBVqF/yFK61LVMvso+1YD0N9v7j8bZmZyA8uDX
	 MWEbCw9p3Mx50XQyltzaGuSToU9dx76OJh9wQ8bsu3C6Ufd71JlUUq4BXcP1hTETXwLeB
	 SGbgdGEnx71UT7EfGqVV7/SN0cwKFElX0sGhkEQYPIGgINXFsxuPiLwoObiBEzWLrwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Jc/SVbPi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id AD20B606A330;
	Mon, 30 Nov 2026 16:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jc/SVbPi
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BC9221F00896;
	Mon, 30 Nov 2026 16:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056838;
	bh=bqcurmT7Njpn4NqvCCJeYvuhQBN4DPxP59qEulScvzU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Jc/SVbPi7PGtDbMbvI+M5+R8lez5J/lVAmWALSGBAzKRPkoo7VBauDew08kt/WykK
	 5y6AW/ZfLR8m5JaQ28u9oFMXSgwO2r5Fnkkk5+bgxUG20K8p7W+US5rNH6NuSaY5/d
	 1hLEgGPIG7QX2HkQ6+kUJFrBbdiIdVAqXtuEetRc8la1ZQH5fz0oZRrF7HmBw+YEC9
	 WU6Az97SHBuRxXkB0Fo1pxCmg1/1IHV4w1VDsfxUQIsjQbnm165jpBhqUuJWpI3CuG
	 pDRSRvRf0+n4PnIcGRFwDTBkY4qgb0dif1paQJ3Ws8lxk9Qab+X4mdnMG7uIj/y7Sn
	 z+JlLOHBj98QA==
Date: Mon, 30 Nov 2026 18:40:34 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: Jens Wiklander <jenswi@kernel.org>, linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
	linux-integrity@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>,
	Sumit Garg <sumit.garg@kernel.org>, Peter Huewe <peterhuewe@gmx.de>,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/3] Add TPM support via Qualcomm TEE TPM TA
Message-ID: <aw2nAsAvYvMolv3X@kernel.org>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>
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
In-Reply-To: <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>

On Mon, Nov 30, 2026 at 12:32:14PM +0530, Kuldeep Singh wrote:
> On 20-11-2026 16:23, Kuldeep Singh wrote:
> > Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
> > a non-secure SPI channel from the kernel. Arm's Base Boot Security
> > Requirements (BBSR) v1.4 require that access to go through TrustZone
> > instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
> > fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
> > Execution Environment (QTEE), which talks to the dTPM (or implements an
> > fTPM) on the kernel's behalf.
> > 
> > This series adds a kernel driver for that TA, built on the QCOMTEE
> > object-IPC transport (drivers/tee/qcomtee/) already used to reach other
> > QTEE services.
> > 
> > This patch series functionally depends on below(first 5 changes specially)
> > for qtee service discovery.
> > - https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
> > 
> > Tested on Glymur-crd target with tpm2-tools utility.
> > 
> > Validations:
> > - Get capabilities
> > - Random number generator
> > - RSA key creation, encryption and decryption.
> > 
> > Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> 
> Hi Jens,
> FYI, The dependent series[1] and this series both are now in ready to
> pick state.
> 
> [1]
> https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
> 
> -- 
> Regards
> Kuldeep
> 

I thought that I ack these and they get pulled through tee tree? Not
sure what is expected but this looks TEE patch dominated.


Anyway for those that don't have my R-by:

	Acked-by: Jarkko Sakkinen <jarkko@kernel.org>

Br, Jarkko
