Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=14.137.139.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209078;
	b=Sdldm3jbqC9bny7l/lWMZXUtMopkNI+eH1QX/9mHWHvqgpdPgvi+pbsC7Mg3j9OEbY4H
	 L0tPUQD9noC5gZ8oLLe3D6s6zSXaosryET4xkQ54EKEy+Y9ZVe1ERUEGFo2xHOO+ok+Nn
	 BmD2aab1CckZBCw+a7soGf/ycE7Deuh7wUtWoUm50HcHjR1HbKbOuMUnsPoCUVfo844bA
	 u6tTkHf780XaeGndLBRQo+EDL2S/9jZ1E8bAdk5KN7a43gcnUrcxADpdtRrrd0gU5kAmr
	 dEeWGv0vJZs4Ala9R5f6M17RuXq3uZzKLrwWGfLFQqYCzTxU5f0wJzVvPzYLOoyLzfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209078;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=tdHCn55i1xtua7yfYsTls+xHBkSL0VStloTfFd86U3w=;
	b=lxHxxpnsNg7oVOuCyuCQOgGCcuMImOkBD6ClMUniwqQrWMz4NIelrtimEzirrJtw6MgB
	 wIhjYBIHGitvhMG2RgcG+wMZ3mZZMh3wF8BY28KxorJPkdDj3KRKT6LTmdfUWxQTyxQDp
	 D3sFXUii+h1LraFMOMcwfsOWh3+vnWPGcHkCkkcUtkTCevw1Bth+xsjwtPwuuF1bxpbSn
	 bgZ86mmdQh6YbTpldYwmap3zSKJdWnTZmXx1kn2j4igZdbu/L7+se6oVcRBnmV6xaDzLh
	 VU+E8TilRM1IfAWXnMoH/hrbM/8paLbdCLUWYHgvkZ9xGEMAfxGTY5TBHh6sAmo8juQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=14.137.139.154
Received: from frasgout12.his.huawei.com (frasgout12.his.huawei.com [14.137.139.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACB3606A31A;
	Wed,  2 Dec 2026 10:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CACB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.18.224.235])
	by frasgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jfZT5303CztG5r;
	Wed,  2 Dec 2026 18:56:57 +0800 (CST)
Received: from mail02.huawei.com (unknown [7.182.16.218])
	by mail.maildlp.com (Postfix) with ESMTP id 9552E40559;
	Wed,  2 Dec 2026 18:57:46 +0800 (CST)
Received: from huaweicloud.com (unknown [10.204.63.22])
	by dep2_app2 (Coremail) with UTF8SMTPA id 2hC2B0AWIE6i+Q9rlCs+AA--.31202S2;
	Wed, 02 Dec 2026 11:57:46 +0100 (CET)
From: Roberto Sassu <roberto.sassu@huaweicloud.com>
To: zohar@linux.ibm.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	fabrice.derepas@canonical.com
Cc: linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Roberto Sassu <roberto.sassu@huawei.com>
Subject: [PATCH v2] ima: Fix out-of-bounds read in ima_read_policy()
Date: Wed,  2 Dec 2026 11:57:24 +0100
Message-ID: <20261202105724.3056284-1-roberto.sassu@huaweicloud.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:2hC2B0AWIE6i+Q9rlCs+AA--.31202S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ur15urWruF48KrW5Ary8Grg_yoW8Wryrpa
	n0gF1UGryDXryxCFs7A3Wa9FyFka9xXFWUWa95X3Wjv3Zxurn3uw18JryUWr1Fyr10yr1f
	trZ0gryYk3WDCrJanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvFb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAa
	w2AFwI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxV
	Aqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q
	6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6x
	kF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AK
	xVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvj
	xU4NB_UUUUU
X-CM-SenderInfo: purev21wro2thvvxqx5xdzvxpfor3voofrz/1tbiAQABDWsPjU5beQAAsI

From: Roberto Sassu <roberto.sassu@huawei.com>

ima_read_policy() reads the policy file with kernel_read_file_from_path()
and splits it into rules with strsep(). However, the buffer allocated by
kernel_read_file_from_path() is exactly the size of the file and is not
NUL-terminated. If the policy file does not end with a newline, strsep()
scans past the end of the buffer while looking for the next separator. If
the file size is a multiple of PAGE_SIZE, the scan reaches the vmalloc
guard page and the kernel oopses.

To avoid the problem, reject the read policy if does not end with a newline
or the NUL terminator.

Fixes: 7429b092811f ("ima: load policy using path")
Reported-by: Fabrice Derepas <fabrice.derepas@canonical.com>
Closes: https://lore.kernel.org/linux-integrity/20260814085443.1211989-1-fabrice.derepas@canonical.com/
Suggested-by: Mimi Zohar <zohar@linux.ibm.com>
Signed-off-by: Roberto Sassu <roberto.sassu@huawei.com>
---
 security/integrity/ima/ima_fs.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/security/integrity/ima/ima_fs.c b/security/integrity/ima/ima_fs.c
index 2a0bca554316..872b2c31ca02 100644
--- a/security/integrity/ima/ima_fs.c
+++ b/security/integrity/ima/ima_fs.c
@@ -548,6 +548,12 @@ static ssize_t ima_read_policy(char *path)
 	rc = 0;
 
 	datap = data;
+
+	if (size && datap[size - 1] != '\n' && datap[size - 1] != '\0') {
+		vfree(data);
+		return -EINVAL;
+	}
+
 	while (size > 0 && (p = strsep(&datap, "\n"))) {
 		pr_debug("rule: %s\n", p);
 		rc = ima_parse_add_rule(p);
-- 
2.43.0

