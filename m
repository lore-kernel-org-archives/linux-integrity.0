Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885031;
	b=Xgi72vo+s1Lv1ucagoGLcP+ZgDOl4R2x+e7PvQtQQvrAz16VaX/5eiguzxbQqHv4IYwh
	 7TLfh0WqSoAy6S1Jf3JqwhnEjXGocaNkiilp4TofTbcxhP9bqjIZSOpfQiJqnNcdSxPT6
	 p0JGRxcpwTCBVPdjockLEMF88ABPWRthoPzrgWsQjqmcfO6DCLkrg0MtcLEYXaY92y89I
	 kIw2Oz1xgnL3p76hIU5o+Dhp/WoBHBo1qlCPjnTUIr3GEh+tieqcNLeNMRo0GLZMloUli
	 Dx1/ZEXGQCuz4uhUnG6lJK8jw+qiBizbKtFMal9Me7hsXZY/N7FFTdJUpEybSEaFDCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DOGuqc1DDWt73xRa3VdbyDAf8tlUS4jOpr8MFmgc6Ek=;
	b=F6lGIDqk5yXBrakvEtiEq2sZNulppX8qzFTV2JR4EGqH2NM/5y5MxWcLzZHXLBByLXaW
	 uXD3kqJXmVoB/JlZ4vp1d3N5Lg3/PKz6h4ne5QItDuZ9E4gvcGR6r35Zi2yfr547gnLbD
	 bSABJAuPYYUtTIoz7c7c9ujrBIp+6uDC0QyVSGwLQf/cyFY0N5FNH7SLWa7Lkv1nnEvYY
	 zQHxCieVr/SgjoelxGHbcNiukgT7wvnYUKf4aMryzjoBO58Pp5tKXYAbwOizOv4vn2zpm
	 U1ghNQsyH8ulvb+llMewALmEYR7jKrZ4K7TqPrlcy+CcWN7yM255c7aeAl9xPBl4nEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hj31cX2T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 5BB8B606A686;
	Sat,  2 Jan 2027 10:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hj31cX2T
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AAF681F000CA;
	Sat,  2 Jan 2027 10:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885031;
	bh=DOGuqc1DDWt73xRa3VdbyDAf8tlUS4jOpr8MFmgc6Ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hj31cX2T2FpfJjVVjf2lgVtQ2sG+AmVe0kA6q4swo5ywKEFnhc/UMFTNXRBjQca4O
	 5K6xU1/x/MHOjnpezZoSHC7XRRv8J6WYoCsFu5FDJEPKgT3rQTPYFv08tve9HQ7WcR
	 l1LJPMV3FUOdGGiBTY5HkfEj06GhStKvI/MRKnXVl4CnByHUbrxKa2kgcuMqJx4WsF
	 1iVQCIlP87zsfIwneptO7Xg/ae+Gtm1hS7nit1c3qzW3ntDPJ4R4lNOXEu+6+ZBhwT
	 bhO5xaGS47bPZKgeq4Hc/tYns4wzwc67A0q0/7Ibl9PawhmkSYc4z2kJfEVe+6qdPy
	 i1+YhBrzYu5Mw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-efi@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	x86@kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Paul Moore <paul@paul-moore.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH RFC v5 09/10] x86/efi: Reserve the pages allocated by efi_vtpm_proxy_load()
Date: Sat,  2 Jan 2027 12:16:26 +0200
Message-ID: <20270102101627.2103016-10-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102101627.2103016-1-jarkko@kernel.org>
References: <20270102101627.2103016-1-jarkko@kernel.org>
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

The kernel can reuse EFI_LOADER_DATA pages before vtpm_module_init()
runs. These pages hold the TPM 2.0 emulator, a statically linked 64-bit
ELF executable.

Call memblock_reserve_kern() in reserve_vtpm_proxy() to reserve the pages
containing struct linux_efi_vtpm_proxy and its data.

Refuse the table when SME is active. The EFI stub writes it before memory
encryption is enabled, so the kernel would read garbage through its
encrypted mappings.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 arch/x86/platform/efi/efi.c | 75 +++++++++++++++++++++++++++++++++++++
 include/linux/efi.h         |  7 ++++
 2 files changed, 82 insertions(+)

diff --git a/arch/x86/platform/efi/efi.c b/arch/x86/platform/efi/efi.c
index fd4a5b35d249..8ba19573a0bf 100644
--- a/arch/x86/platform/efi/efi.c
+++ b/arch/x86/platform/efi/efi.c
@@ -32,6 +32,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/kernel.h>
+#include <linux/cc_platform.h>
 #include <linux/init.h>
 #include <linux/efi.h>
 #include <linux/efi-bgrt.h>
@@ -58,7 +59,68 @@ static unsigned long efi_runtime, efi_nr_tables;
 
 unsigned long efi_fw_vendor, efi_config_table;
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+static unsigned long vtpm_proxy_phys __initdata = EFI_INVALID_TABLE_ADDR;
+static bool vtpm_proxy_requested __initdata;
+struct efi_vtpm_proxy_image efi_vtpm_proxy __initdata;
+
+static int __init parse_vtpm_proxy(char *arg)
+{
+	vtpm_proxy_requested = arg && *arg;
+	return 0;
+}
+early_param("vtpm_proxy_elf", parse_vtpm_proxy);
+
+static int __init reserve_vtpm_proxy(void)
+{
+	struct linux_efi_vtpm_proxy *table;
+	efi_memory_desc_t md;
+	size_t size, len;
+	int rc;
+
+	/*
+	 * The EFI stub runs before SME is enabled. The kernel would read the
+	 * table through encrypted mappings and see garbage.
+	 */
+	if (cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT))
+		return -EOPNOTSUPP;
+
+	if (boot_params.secure_boot != efi_secureboot_mode_disabled ||
+	    !PAGE_ALIGNED(vtpm_proxy_phys) ||
+	    efi_mem_desc_lookup(vtpm_proxy_phys, &md) ||
+	    md.type != EFI_LOADER_DATA)
+		return -EINVAL;
+
+	table = early_memremap(vtpm_proxy_phys, sizeof(*table));
+	if (!table)
+		return -ENOMEM;
+	size = table->size;
+	early_memunmap(table, sizeof(*table));
+	if (!size || size > EFI_VTPM_PROXY_MAX_SIZE)
+		return -EINVAL;
+
+	len = PAGE_ALIGN(struct_size_t(struct linux_efi_vtpm_proxy, data,
+				       size));
+	if (len > efi_mem_desc_end(&md) - vtpm_proxy_phys ||
+	    !e820__mapped_all(vtpm_proxy_phys, vtpm_proxy_phys + len,
+			      E820_TYPE_RAM) ||
+	    memblock_is_region_reserved(vtpm_proxy_phys, len))
+		return -EINVAL;
+
+	rc = memblock_reserve_kern(vtpm_proxy_phys, len);
+	if (rc)
+		return rc;
+
+	efi_vtpm_proxy.base = vtpm_proxy_phys;
+	efi_vtpm_proxy.size = size;
+	return 0;
+}
+#endif
+
 static const efi_config_table_type_t arch_tables[] __initconst = {
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+	{LINUX_EFI_VTPM_PROXY_GUID,	&vtpm_proxy_phys,	"vTPMProxy"	},
+#endif
 #ifdef CONFIG_X86_UV
 	{UV_SYSTEM_TABLE_GUID,		&uv_systab_phys,	"UVsystab"	},
 #endif
@@ -448,6 +510,9 @@ static int __init efi_systab_init(unsigned long phys)
  *   data, which is released to the page allocator once the kernel is up and
  *   running, and so the table is stale by the time kexec boots the next kernel.
  *
+ * - The vTPM proxy table holds the executable itself. The driver frees the
+ *   pages after copying it to ramfs.
+ *
  * - The TPM event log table is installed by the EFI stub too. It is allocated
  *   from EFI loader data rather than ACPI reclaim memory, as the latter would
  *   create an E820 entry that may move around between boots, which breaks
@@ -469,6 +534,7 @@ bool __init x86_efi_config_table_is_usable(const efi_guid_t *guid,
 
 	return efi_guidcmp(*guid, LINUX_EFI_INITRD_MEDIA_GUID) &&
 	       efi_guidcmp(*guid, LINUX_EFI_TPM_EVENT_LOG_GUID) &&
+	       efi_guidcmp(*guid, LINUX_EFI_VTPM_PROXY_GUID) &&
 	       efi_guidcmp(*guid, EFI_MEMORY_ATTRIBUTES_TABLE_GUID);
 }
 
@@ -522,6 +588,15 @@ void __init efi_init(void)
 	if (efi_config_init(arch_tables))
 		return;
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+	if (vtpm_proxy_requested) {
+		int rc = reserve_vtpm_proxy();
+
+		if (rc)
+			pr_err("Cannot reserve vTPM proxy emulator: %d\n", rc);
+	}
+#endif
+
 	/*
 	 * Note: We currently don't support runtime services on an EFI
 	 * that doesn't match the kernel 32/64-bit mode.
diff --git a/include/linux/efi.h b/include/linux/efi.h
index 01617830f0e3..81aa2416c922 100644
--- a/include/linux/efi.h
+++ b/include/linux/efi.h
@@ -1368,6 +1368,13 @@ struct linux_efi_vtpm_proxy {
 	u64 size;
 	u8 data[] __counted_by(size);
 };
+
+struct efi_vtpm_proxy_image {
+	phys_addr_t base;
+	size_t size;
+};
+
+extern struct efi_vtpm_proxy_image efi_vtpm_proxy;
 #endif
 
 /* Header of a populated EFI secret area */
-- 
2.47.3

