Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894273;
	b=PanJ/aAWKnGCXtNSoWzxq0gkSgDL/CVWePwwZLpekUH+uHTHXHtWSERNy9+V3hD2Dqpc
	 qVCunRWACBBZUVRBplPF7F2uhlBtMbr9Ta46LFjsBPPT54Bp0LWjif2mipTpuBWh2jclz
	 pfQYCZjaW8jDWwbCh0dNLhM7K12YTpIfGpN52YBMLVyaOOIF+PkZF6ifOGcyf0znOgBRY
	 YESHcz15qlTU0acAB0xDGHE6wRqpPVpyYivEC+ITR7OlHmINFCoF28Pwvj/Ovkle6HfIl
	 8E9UsKPqO+FYjs1DtKpp93MnZcunRACXUdKhOVsa3I59Szag+gRAQP9VwZsvdkTiO1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kPNp9L+aXVouwIUZdv5JHum2x7l1M5dgvc/Dzk8/YfM=;
	b=PEHKtSFtaD9OG0UvQCX3Zw+AGrI+PLVLFez/HQR93YzlbbCdubCjWuXxN25H77n7WCwH
	 7Dxog/m/4h6gJFC2NBWXTKJUk8O1w9DlfY9XUSTlDRgl2VVfB1KVI8456hqnYKzHvhVOv
	 5W4FHyzjUVwvt6ITgKPkFFNtQcLzLEcTh8ZpLQ3C6O41I9ENMkgKe5E7PVjfQj5EEd2OQ
	 BjGgV80PGo6AEJR7NI59A//u0mlCOz54YJC+3OqnIaOghybocW1c2QcXbB9eBfPFr4SoN
	 UWQ1Bn5oDSZqdcrYWn5h38er7Ft+SGVzB70cuSVxn7rj2vKFt1aeeTXSsF5Rv0wtBsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kk1ZwWi7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 9E76A606A683;
	Sat,  2 Jan 2027 12:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kk1ZwWi7
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id F1C771F000D1;
	Sat,  2 Jan 2027 12:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894273;
	bh=kPNp9L+aXVouwIUZdv5JHum2x7l1M5dgvc/Dzk8/YfM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kk1ZwWi7s5pf/jB7s9X+tAqz6MkfTnKWYiwmV+GPfM3gpAaMm+JmmTenmikxv298G
	 ulInpemfCMRpJUqZB6P6JRwa0k5HWwBvRCtzams6asUmr838nngN/wBZ2PLlf93h46
	 R6chsKp+C/TZRu8rbkExSAz910bO0wqjCNjpMEkr0eeqz5AVcYUHtegrNy2Z6yAoLt
	 twYzaK99ypplZpE5ikUbq2cPXYv05dsTVA0rlsvxRzURRC0f/TqardZgoes1vkmW0s
	 wiVJQ/ouEwPi9fSS0yQJmrd8LRt3xrTfRxFKVO7Jq+Cth+2kUtKr8zuiHRfClMD8ia
	 BKcvbPgAsSFQA==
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
Subject: [PATCH RFC v6 09/10] x86/efi: Reserve the pages allocated by efi_vtpm_proxy_load()
Date: Sat,  2 Jan 2027 14:50:26 +0200
Message-ID: <20270102125027.2306243-10-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270102125027.2306243-1-jarkko@kernel.org>
References: <20270102125027.2306243-1-jarkko@kernel.org>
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

Reserve the pages containing struct linux_efi_vtpm_proxy and its data in
two steps:

1. validate_vtpm_proxy() checks the table in efi_init(), as efi_init()
   unmaps the EFI memory map when runtime services are disabled.
2. efi_vtpm_proxy_reserve() calls memblock_reserve_kern() right after
   e820__memblock_setup(). By then the E820 table has been trimmed, e.g.
   by mtrr_trim_uncached_memory(), and .brk has been reserved, so pages
   outside the direct map and overlaps with .brk are refused.

Refuse a table below 1 MiB. reserve_real_mode() reserves that range
permanently, but the driver would release the pages to the page allocator.

Refuse the table when SME is active. The EFI stub writes it before memory
encryption is enabled, so the kernel would read garbage through its
encrypted mappings.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 arch/x86/include/asm/efi.h  |  6 +++
 arch/x86/kernel/setup.c     |  1 +
 arch/x86/platform/efi/efi.c | 96 +++++++++++++++++++++++++++++++++++++
 include/linux/efi.h         |  7 +++
 4 files changed, 110 insertions(+)

diff --git a/arch/x86/include/asm/efi.h b/arch/x86/include/asm/efi.h
index be58b7f5c806..8d595050b51b 100644
--- a/arch/x86/include/asm/efi.h
+++ b/arch/x86/include/asm/efi.h
@@ -393,6 +393,12 @@ static inline void efi_reserve_boot_services(void)
 }
 #endif /* CONFIG_EFI */
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+void efi_vtpm_proxy_reserve(void);
+#else
+static inline void efi_vtpm_proxy_reserve(void) {}
+#endif
+
 extern int __init efi_memmap_alloc(unsigned int num_entries,
 				   struct efi_memory_map_data *data);
 
diff --git a/arch/x86/kernel/setup.c b/arch/x86/kernel/setup.c
index 268887ed06e6..099064cfa348 100644
--- a/arch/x86/kernel/setup.c
+++ b/arch/x86/kernel/setup.c
@@ -1079,6 +1079,7 @@ void __init setup_arch(char **cmdline_p)
 	cleanup_highmap();
 
 	e820__memblock_setup();
+	efi_vtpm_proxy_reserve();
 
 	/*
 	 * Needs to run after memblock setup because it needs the physical
diff --git a/arch/x86/platform/efi/efi.c b/arch/x86/platform/efi/efi.c
index fd4a5b35d249..d159697c4c03 100644
--- a/arch/x86/platform/efi/efi.c
+++ b/arch/x86/platform/efi/efi.c
@@ -32,6 +32,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/kernel.h>
+#include <linux/cc_platform.h>
 #include <linux/init.h>
 #include <linux/efi.h>
 #include <linux/efi-bgrt.h>
@@ -58,7 +59,89 @@ static unsigned long efi_runtime, efi_nr_tables;
 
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
+static size_t __init vtpm_proxy_table_len(size_t size)
+{
+	return PAGE_ALIGN(struct_size_t(struct linux_efi_vtpm_proxy, data,
+					size));
+}
+
+static int __init validate_vtpm_proxy(void)
+{
+	struct linux_efi_vtpm_proxy *table;
+	efi_memory_desc_t md;
+	size_t size;
+
+	/*
+	 * The EFI stub runs before SME is enabled. The kernel would read the
+	 * table through encrypted mappings and see garbage.
+	 */
+	if (cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT))
+		return -EOPNOTSUPP;
+
+	/* reserve_real_mode() keeps the first 1 MiB reserved for good. */
+	if (boot_params.secure_boot != efi_secureboot_mode_disabled ||
+	    vtpm_proxy_phys < SZ_1M || !PAGE_ALIGNED(vtpm_proxy_phys) ||
+	    efi_mem_desc_lookup(vtpm_proxy_phys, &md) ||
+	    md.type != EFI_LOADER_DATA)
+		return -EINVAL;
+
+	table = early_memremap(vtpm_proxy_phys, sizeof(*table));
+	if (!table)
+		return -ENOMEM;
+	size = table->size;
+	early_memunmap(table, sizeof(*table));
+	if (!size || size > EFI_VTPM_PROXY_MAX_SIZE ||
+	    vtpm_proxy_table_len(size) > efi_mem_desc_end(&md) - vtpm_proxy_phys)
+		return -EINVAL;
+
+	efi_vtpm_proxy.base = vtpm_proxy_phys;
+	efi_vtpm_proxy.size = size;
+	return 0;
+}
+
+/*
+ * Memblock has to reflect the trimmed E820 table and the .brk reservation by
+ * now. The pages are still intact, as memblock only allocates below 1 MiB
+ * until init_mem_mapping().
+ */
+void __init efi_vtpm_proxy_reserve(void)
+{
+	phys_addr_t base = efi_vtpm_proxy.base;
+	size_t len;
+	int rc;
+
+	if (!efi_vtpm_proxy.size)
+		return;
+
+	len = vtpm_proxy_table_len(efi_vtpm_proxy.size);
+	if (!memblock_is_region_memory(base, len) ||
+	    memblock_is_region_reserved(base, len))
+		rc = -EINVAL;
+	else
+		rc = memblock_reserve_kern(base, len);
+	if (rc) {
+		pr_err("Cannot reserve vTPM proxy emulator: %d\n", rc);
+		efi_vtpm_proxy.size = 0;
+	}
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
@@ -448,6 +531,9 @@ static int __init efi_systab_init(unsigned long phys)
  *   data, which is released to the page allocator once the kernel is up and
  *   running, and so the table is stale by the time kexec boots the next kernel.
  *
+ * - The vTPM proxy table holds the executable itself. The driver frees the
+ *   pages after copying it to ramfs.
+ *
  * - The TPM event log table is installed by the EFI stub too. It is allocated
  *   from EFI loader data rather than ACPI reclaim memory, as the latter would
  *   create an E820 entry that may move around between boots, which breaks
@@ -469,6 +555,7 @@ bool __init x86_efi_config_table_is_usable(const efi_guid_t *guid,
 
 	return efi_guidcmp(*guid, LINUX_EFI_INITRD_MEDIA_GUID) &&
 	       efi_guidcmp(*guid, LINUX_EFI_TPM_EVENT_LOG_GUID) &&
+	       efi_guidcmp(*guid, LINUX_EFI_VTPM_PROXY_GUID) &&
 	       efi_guidcmp(*guid, EFI_MEMORY_ATTRIBUTES_TABLE_GUID);
 }
 
@@ -522,6 +609,15 @@ void __init efi_init(void)
 	if (efi_config_init(arch_tables))
 		return;
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+	if (vtpm_proxy_requested) {
+		int rc = validate_vtpm_proxy();
+
+		if (rc)
+			pr_err("Invalid vTPM proxy emulator table: %d\n", rc);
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

