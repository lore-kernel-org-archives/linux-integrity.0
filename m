Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044151;
	b=uxq9+I3sIuv20VsX2pUYbOTP4mdvuJcDPmq4pAL2RebQfsgUXHK8XwWqS6pSDcWkzNIf
	 QCYhLeurk/OW/tEnVKfPeNbTr4f+H6ixMvI5I7NT+TQNJo4I40DyZUWiahmMvFN58bIeM
	 g0ShTMipH924Td8TpyLLujSkAZLHJuVCNNoUtpRqIyoaX+hT5SFl23mYdzMxd32B6va4V
	 jWMZsaE34nLACBUbuVEzijqE2h98fchRE0KGwVScYkeSel0umi2R9Hjn/uPAfEpEaonUh
	 FzCTqqWBiqSltYozg8wJRdt/pi/BBqWrBKD5WAfc5iMbEnbRsdMoLiwNWqA9tq5GvCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044151;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QS5qZJsRdpbPxNlqj4KZ6Va+G04IFBt2squ1QQA44aA=;
	b=nx31GtCL9cAdg52Q7ABEyRzP3TFMsWgVWBU/9OkPEWQ3MfY82n0CGsnRJh1DDz+Px+fS
	 1uauXcUxIJ0ny5OqUd2XuMcCK9cCx2yDlqd3TK0q/Azh9sZOBRRum912wZufhIKQ5iAq7
	 +41UOgLouKHfRIndZhX3eMPtjxo6eCxK1tOmtxGN0T7cJAE4b89ROGtkleLeG7Ud+V3XG
	 i5LweSDZT/G1Eyiihk8ZkFtRH8K/jox97jGGXWJOmzsgzRjwoWZIbco1681XdXLvTesTE
	 YkdhZjavSxGhmPOmfn/437gO8GAaXwcjp0zGw5JKI6ii5WlJ+jdsnxTu3AfKpZCRZsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dta/2Qbp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 206D0606A31A
	for <linux-integrity@vger.kernel.org>; Wed, 23 Dec 2026 16:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dta/2Qbp
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 3E5571F000D9;
	Wed, 23 Dec 2026 16:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044151;
	bh=QS5qZJsRdpbPxNlqj4KZ6Va+G04IFBt2squ1QQA44aA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dta/2QbpMVbLTXlnpafo618JhpYrvf+O2iZc4EK0dZ9fZmk9S8W14OMI9eG8Eu5zP
	 gS+zgY3VdZf0frRmFHX8bDpQKag6VYCnbnAufZiobdjyaPSpNH7McYSVWR7DTT3vGw
	 BOsETLOrbq169b/HjPp3f9wc9a1w0jhBbz/BgkfyKo2L1VW4Nm4WsstiRMdjQE3QC7
	 e9W/vmcLcOle/tC+CfbBVVHjypObujahC3BTiMtrIxFnjj1wzVEdJiY7WDI2rOPOJW
	 1dipQhnmNwYtBlGx8EhYvZuWrNZkvIT2Q0/w0V/5jEqmtl2UoR3CY3j81jyjJ3BUnD
	 KV/uNxs/obrEg==
Date: Wed, 23 Dec 2026 18:42:26 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: linux-integrity@vger.kernel.org, Peter Huewe <peterhuewe@gmx.de>,
	Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH] tpm: free the command attribute table when the chip is
 released
Message-ID: <ayv58t3y5iys-vbf@kernel.org>
References: <20261223110354.587783-1-zhenwenliang@google.com>
 <ayv4qA7vRQc5bcUo@kernel.org>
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
In-Reply-To: <ayv4qA7vRQc5bcUo@kernel.org>

On Wed, Dec 23, 2026 at 06:37:04PM +0200, Jarkko Sakkinen wrote:
> On Wed, Dec 23, 2026 at 11:03:54AM +0000, Zhenwen Liang wrote:
> > tpm2_get_cc_attrs_tbl() allocates chip->cc_attrs_tbl with
> > devm_kcalloc() on chip->dev. Since
> > commit 699fb50d9903 ("drivers: base: Free devm resources when
> > unregistering a device") it is freed by device_del(), which
> > tpm_del_char_device() calls before it takes ops_sem for writing.
> > A /dev/tpmrmN command that already holds ops_sem for reading keeps
> > using the table in tpm2_prepare_space() and when its response is
> > mapped, both through tpm2_find_cc(), and reads freed memory.
> > 
> > Allocate the table with kcalloc() and free it in tpm_dev_release(),
> > like the other per-chip buffers.
> > 
> > Reproduced on next-20261210 in a QEMU guest with swtpm and KASAN: with
> > four processes sending TPM2_CreatePrimary on /dev/tpmrm0 while tpm_tis
> > is unbound, KASAN reported a slab-use-after-free in tpm2_find_cc()
> > called from tpm2_prepare_space() in 14 of 20 runs; with this patch
> > there were no reports in 20 of 20 runs.
> > 
> > This problem was found with AI-assisted search for siblings of recent
> > fixes; I have reviewed the analysis and the patch.
> > 
> > Fixes: 699fb50d9903 ("drivers: base: Free devm resources when unregistering a device")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> > ---
> >  drivers/char/tpm/tpm-chip.c | 1 +
> >  drivers/char/tpm/tpm2-cmd.c | 3 +--
> >  2 files changed, 2 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/char/tpm/tpm-chip.c b/drivers/char/tpm/tpm-chip.c
> > index 0be5dbfaa72e..db490659f935 100644
> > --- a/drivers/char/tpm/tpm-chip.c
> > +++ b/drivers/char/tpm/tpm-chip.c
> > @@ -222,6 +222,7 @@ static void tpm_dev_release(struct device *dev)
> >  
> >  	kfree(chip->work_space.context_buf);
> >  	kfree(chip->work_space.session_buf);
> > +	kfree(chip->cc_attrs_tbl);
> >  #ifdef CONFIG_TCG_TPM2_HMAC
> >  	kfree_sensitive(chip->auth);
> >  #endif
> > diff --git a/drivers/char/tpm/tpm2-cmd.c b/drivers/char/tpm/tpm2-cmd.c
> > index d58c306f7d93..f4ad7d4b75e4 100644
> > --- a/drivers/char/tpm/tpm2-cmd.c
> > +++ b/drivers/char/tpm/tpm2-cmd.c
> > @@ -627,8 +627,7 @@ int tpm2_get_cc_attrs_tbl(struct tpm_chip *chip)
> >  		goto out;
> >  	}
> >  
> > -	chip->cc_attrs_tbl = devm_kcalloc(&chip->dev, 4, nr_commands,
> > -					  GFP_KERNEL);
> > +	chip->cc_attrs_tbl = kcalloc(nr_commands, 4, GFP_KERNEL);
> >  	if (!chip->cc_attrs_tbl) {
> >  		rc = -ENOMEM;
> >  		goto out;
> > -- 
> > 2.98.0.rc2.307.g244b56dba8-goog
> > 
> 
> This looks solid.
> 
> Reviewed-by: Jarkko Sakkinen <jarkko.sakkinen@iki.fi>
> 
> When it comes to AI, I'm not anti-AI. I'm for 3X quantitative benefit
> aka 3X "some entities" check the code.
> 
> It's the only AI benchmark that objectively holds (by a fact).
> 
> And also as per AI policy, I'm 100% acceptance for AI with one
> condition: 0% decrease on quality what I'm used to see before LLMs came
> along. It should go other way around.
> 
> I don't think people actually "hate AI"; they hate more like "AI
> excuse".
> 
> It's good to state these out while all of this is still new, so
> excuse me :-)I.e. early encounter friction is better than slow
> cooked frustration.

And I believe that if everyone rised the bar a bit, it would make also
contributing an interesting challenge again. This is IMHO governance
from practical and non-political angle. We define "good enough", and
e.g., employers act accordingly.


Br, Jarkko
