Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985743;
	b=0SBBgjS2mBG3CaHn0VdzwP4dsqxjYnejgMDe0yKWJi1CTziryG67aV0MHdS3eVkjpHOg
	 ShE8AvX/d7MzAuTEV/hRxpAciTZtUWakNiWdfWlZsxnYqJeW+2YzPbhDsc/9GE1yrKffA
	 DotetPl7NWip7SiYn9pIFsd5UtLvBfVDfBkE2TQRA9IOfM+Ns9aBVRBi4fTtk/VqioVxV
	 yUV6WWLsR8fHk5HXCrk7Imzor6XE3NjFkrgKnAgsDt9sO4AQEuB9fHGJI9Z8e5OetViDQ
	 A/qRJAyGrERTO5loT9EtYzxHsZuVX89nLdlluIh8pwnyXYBPwe3OZgOOnNE/Ueh9FmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding:Date:MIME-Version:User-Agent:
	 X-TM-AS-GCONF:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Uk9ab9ia0yq6WRzUXBcoaGI0mGewEVyVVVTw8LmRlKQ=;
	b=yAUAVLNfaoySgersX0hS8urx3p56utkfJFMbFUv6WouGqkmDO1xv1A+OYGvKnqpW4Tft
	 ocutytWc4Bjy5Tqanv39fkPaPJ9imGAG5vNW0ZqkW+Z/0A7tT/5L5AVo4DJVsrms8fmBg
	 asCHYt2NAoMKcR+vW08O+cm9jDoqoAuEeT+2UccCcKovIh6CkIwHaUQ2dZD9uJq//Be3J
	 SARtkXmTUwajQ4Js8y4weo4mvg7IVUVvDm06twXCwnVQxmkrdmx+ThNj8V6lwNIN6w337
	 kBHRrYTu7z/sHvxCeEIyIQDY2cID1gp6nM4POE0L2oQzuj0E25XWWbVizXGV8SXKA9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cRtyW1Tu;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AEE606A31A;
	Wed, 23 Dec 2026 00:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4AEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cRtyW1Tu
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BML0D7E1499078;
	Wed, 23 Dec 2026 00:28:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pp1; bh=Uk9ab9ia0yq6WRzUXBcoaGI0mGew
	EVyVVVTw8LmRlKQ=; b=cRtyW1Tu60V4Wr3TUVMZ4qt4NpPNXKKAJbs3pzGeism9
	vZWdoIQ1KkLPBEKGC+FMLcwF0uerPA16txICTVvyxCFA9TH4vTHPW7ICdywmv4Ed
	Xasmy8/7vfF3pggFQbaVGBrnUL1ySouZ346BT3Ox2rFSGOSm4gLJVwuCGvUTx/v8
	t44yKqxjmL5kqJpTPOddrQG2WBk8p40BAY1SKb0soWk1mG/ADqCDIxMvK5mrs6Io
	d/YOtZvMfYhRtUrefoyKoWuQtf8WyXnbnQ+2sWJAxX5VZwO+ggj/YqOsOSYsBJU+
	no5Vh0YrvfGWkOaSnEGk1DHHrI+BimdBpi0WC4F0SA==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefmg6a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 00:28:52 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaKS7165819;
	Wed, 23 Dec 2026 00:28:51 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6fg2erm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 00:28:51 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN0SpEU64880968
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 00:28:51 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F0C0D5804B;
	Wed, 23 Dec 2026 00:28:50 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 50DF858063;
	Wed, 23 Dec 2026 00:28:50 +0000 (GMT)
Received: from li-43857255-d5e6-4659-90f1-fc5cee4750ad.ibm.com (unknown [9.61.25.137])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 00:28:50 +0000 (GMT)
Message-ID: <01caf239c381cbf4c536949d3c205c6266670691.camel@linux.ibm.com>
Subject: [GIT PULL] integrity: subsystem updates for v7.5
From: Mimi Zohar <zohar@linux.ibm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-integrity <linux-integrity@vger.kernel.org>,
        linux-kernel	
 <linux-kernel@vger.kernel.org>,
        Roberto Sassu
 <roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 22 Dec 2026 19:28:49 -0500
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2b15c4 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=qNABUOcEAAAA:8 a=BQnds3YY0ppyBSQW7s4A:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=Ytm653ucTKQjCvbzLygB:22
X-Proofpoint-ORIG-GUID: yRBaWz6GB4GIOx1tB9jZ3r1WDT2fl_HM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA3OSBTYWx0ZWRfX/RQnrM6mVVKU
 vSY3f2oFbgzBmNbA1t39YEwDTHOqxkGyWe8AO5IsQLR+zn/2flbhQ8fUBhbAQDAn/m1JMQYmfSS
 Ic7703NC9GuJEUm/q+qdg2LeromtEn1lkNjfW4KIOehsgumrQdeOTwyToZXFgiL/o1bZx/0Mw46
 TBrLrxue/dxOjf5jPzDdBLXfeRK2d73yM/2UpapQ5Z3RMV5eHkL+hzVu2xXftS+V/Rk/t7tqweN
 NpJo30KTbW4EZCIr8TPsCn/ToYz+XLBmf8rI5V0VZAFMsKDncx5bjs3c4A/q+MtsB+kZLcvvj87
 X4rjT339cRQ8hbZVACyC8UL4JKwp6t1LSyXNFaVV6AyNVSSRaeAoDQ6qai8vNePBJCls9OVd3dT
 PXzSNz/vsnLGTYiKOuJogzukA4jV2n6ToyL/r7dj9B1/l0CHIc26cjITVJqqXTHcNZWAa7rpRDT
 2l6OiLzXt3dy/5xFltg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA3OSBTYWx0ZWRfX5b3Ymfb6nfBo
 jY7uyd3wbABcmbSDj/yInvm2mCY9ocWpjfQ0WoE7dAa56auo8eptndg7b6Fuxw8xGbNCEUBafYR
 x5xGmQo0oMMKECvWsDNi6X4NLm7y2TM=
X-Proofpoint-GUID: yRBaWz6GB4GIOx1tB9jZ3r1WDT2fl_HM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220079

Hi Linus,

There are 12 bug fixes, 1 prepatory patch, and 1 feature removal:          =
    =20
                                                                           =
    =20
Feature removal:                                                           =
    =20
- Replace the experimental IMA blacklist keyring, which allowed any validly
signed certificate to be added, with system blacklist "skid:" support.
                                                                           =
    =20
Bug fixes:                                                                 =
    =20
- (2) out-of-bounds accesses                                               =
    =20
- (4) memory leaks                                                         =
    =20
- (3) missing verification checks                                          =
    =20
- (1) missing field initialization                                         =
    =20
- (1) race deleting measurement records (CONFIG_IMA_STAGING)               =
    =20
- (1) failure to carry the measurement list across kexec (x86 with
CONFIG_OF_FLATTREE)
                                                                           =
    =20
Preparatory patch:                                                         =
    =20
- Use from_kuid()/from_kgid() when showing the IMA policy, in preparation f=
or
64-bit kuid_t/kgid_t. No functional change.
                                                                           =
    =20
Merge conflicts:                                                           =
    =20
linux-next reported two Kconfig conflicts (kexec and liveupdate trees) with
"kexec: Select ima_get/free_kexec_buffer() with CONFIG_HAVE_IMA_KEXEC(_OF)"=
.
Both have been resolved in linux-next:
                                                                           =
    =20
https://lore.kernel.org/r/awhMvDnzcpc5mv7G@sirena.org.uk                   =
    =20
https://lore.kernel.org/r/ayAg5CjfVGTRC7lg@sirena.org.uk

thanks,

Mimi

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/zohar/linux-integrity.git=
/ tags/integrity-v7.5

for you to fetch changes up to fc113587386e1db82c95d9cc8e638b4284c34d88:

  ima: discard modsig when detached data cannot be supplied (2026-12-21 15:=
36:39 -0500)

----------------------------------------------------------------
integrity-v7.5

----------------------------------------------------------------
Cai Xinchen (1):
      ima: initialize the real inode attributes of the iint cache

Cong Nguyen (3):
      ima: free the rule label list in ima_free_rule()
      ima: free the restored template entry on error in ima_restore_measure=
ment_list()
      ima: allocate the new hash table before detaching staged measurements

Daniel Hodges (1):
      evm: check return values of crypto_shash functions

Josef Bacik (1):
      ima: don't print the raw value of a kuid_t

J=C3=A9r=C3=A9my Jean (1):
      ima: discard modsig when detached data cannot be supplied

Mimi Zohar (4):
      certs: blacklist: define skid: entries and add is_key_blacklisted()
      integrity: use is_key_blacklisted() in asymmetric_verify()
      ima: remove the experimental IMA blacklist keyring
      Merge branch 'next-integrity.blacklist-skid' into next-integrity

Roberto Sassu (3):
      kexec: Select ima_get/free_kexec_buffer() with CONFIG_HAVE_IMA_KEXEC(=
_OF)
      evm: Bound writes in evm_read_protected_xattrs() to buffer_size
      ima: Fix out-of-bounds read in ima_read_policy()

Weibin Liu (1):
      ima: fix races when deleting measurement list records

Weidong Wang (1):
      ima: reject duplicate fsname=3D in a policy rule

ozgun kultekin (1):
      integrity: ignore non-volatile MokListRT and MokListXRT variables

 arch/arm64/Kconfig                            |  2 +-
 arch/loongarch/Kconfig                        |  2 +-
 arch/powerpc/Kconfig                          |  2 +-
 arch/riscv/Kconfig                            |  2 +-
 arch/x86/kernel/setup.c                       |  2 +-
 certs/blacklist.c                             | 83 ++++++++++++++++++-----=
---
 drivers/of/kexec.c                            |  4 +-
 include/keys/system_keyring.h                 | 26 ++++-----
 kernel/Kconfig.kexec                          |  4 ++
 security/integrity/digsig_asymmetric.c        | 25 ++++----
 security/integrity/evm/evm_crypto.c           | 69 +++++++++++++++++-----
 security/integrity/evm/evm_main.c             | 20 +++++++
 security/integrity/ima/Kconfig                | 13 +----
 security/integrity/ima/Makefile               |  1 -
 security/integrity/ima/ima.h                  |  7 ++-
 security/integrity/ima/ima_api.c              | 10 +++-
 security/integrity/ima/ima_fs.c               | 84 +++++++++++++++++++++++=
----
 security/integrity/ima/ima_iint.c             |  2 +-
 security/integrity/ima/ima_main.c             |  2 +-
 security/integrity/ima/ima_modsig.c           | 10 +++-
 security/integrity/ima/ima_mok.c              | 49 ----------------
 security/integrity/ima/ima_policy.c           | 24 ++++++--
 security/integrity/ima/ima_queue.c            | 23 ++++----
 security/integrity/ima/ima_template.c         |  5 +-
 security/integrity/platform_certs/load_uefi.c | 28 ++++++---
 25 files changed, 316 insertions(+), 183 deletions(-)
 delete mode 100644 security/integrity/ima/ima_mok.c
