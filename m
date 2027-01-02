Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894278;
	b=gNvE02Ky/wqAzP6ZOttioZ/grqBkQ/8V6A2HaSXzeS/3shMTP1WluVtrUeKuYm2nRAy8
	 Qf0Zgt7spahvBQKp4hLxwN/8GG6fWHA+5VJ0aTyxTbYLOiLH0uhf7AI3Dldpxozb5GvCJ
	 vTDvne52ZVpkjRAFqVKweOSh+Lpb8eYaq9lkAJquEY3dzQoOK4AvDoolrUEawqZ/1Xv+D
	 pXTC8oziY6Zlxtm9UqjhI87KCIAFhYEI8oxSBbe/Q86lvmMaiQDvfHOFrAOgvYQ5kmnTC
	 nz17BFYW5Swusb4lRWWc4qQVGI8eVlGz0GTmQ52pJjPpVLLMWCSmZlMjW9GPsHf/JIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894278;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uzcKbLoz+V299EHMTAEdv0Hj++Jn/jghesCnM9Y2r2w=;
	b=fgRDyprDKn6wEM8uAXLqisG+Sq0J2aND48VZXTc/b19AYH9tPdrmnGxIn+QZosWEKgDs
	 dEXrXktoYqcqXW0OcCmEDjhblHn7GZf+stQ1ZxS+9h2yydNyo9Uv3DLaDSDhmvamk28E2
	 UOklm5XqmYK/KSZ+BouRyzzQpkXmh9P2WWWDYogcBtR3MULKreUS51AabFiod4plB+TIQ
	 S0XkkNFZ3Qwc1Ym4hVsLmAkYaNl/XGqe3vq5CjNe2kvumQjjXZOidh4V0ctstwyuIqXV6
	 QfLNUEc+aLrfI5o1jubqOAup3ZXTkzgsQr2hz+jzYIMuJFZUYIsKZZPIZ3/du8dhpXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RK+LbIMf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EB554606A31F;
	Sat,  2 Jan 2027 12:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RK+LbIMf
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E7E391F000CA;
	Sat,  2 Jan 2027 12:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798894277;
	bh=uzcKbLoz+V299EHMTAEdv0Hj++Jn/jghesCnM9Y2r2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RK+LbIMf+fm9t3fnsDn0vSoDVk6LHasKl8Xhh5kPm0eZafprQEDs86cYdcgR0QJnM
	 0Xi5CFsIqvWcvI02XFtYtsKLMvGPwL8yD4KMy6NFGOQ7Q+iqyrRuSijElkRrnQ+1/P
	 LdUJiU2eKt8FupzdrcQmrgDu6uL8WMjMj0xRjyTcHkJqwXjcW++jVd3eZfvsXpm/KM
	 0vqF9ni4dbJBpOYd0mt5E4cNbZY2GYdwReVzSIPFNf6BFXf8Xw7sMaXKavFj1KDkWR
	 2lOX18M8pIp+X7+obZuAS9/EC0XwsqZ094m0vTafcQyakfIBmMxnoKUk5txRJUTDnk
	 TPPzbjbQNx1Aw==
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
Subject: [PATCH RFC v6 10/10] tpm: vtpm_proxy: Register tpm0 synchronously in vtpm_module_init()
Date: Sat,  2 Jan 2027 14:50:27 +0200
Message-ID: <20270102125027.2306243-11-jarkko@kernel.org>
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

Queuing proxy_dev->work from vtpm_module_init() would allow ima_init()
to call tpm_default_chip() before tpm_chip_register() finishes.

Copy the statically linked 64-bit ELF executable from table->data to
/vtpm_proxy on ramfs. Start the TPM 2.0 emulator with the file descriptor
from vtpm_proxy_create_device() as fd 0. Call tpm_chip_register()
synchronously.

Release the server file with __fput_sync(). If the emulator has already
exited, fput() would keep a dead tpm0 registered until PID 1 returns to
user mode, after init_ima().

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 Documentation/admin-guide/efi-stub.rst        |  31 +++-
 .../admin-guide/kernel-parameters.txt         |   9 +
 drivers/char/tpm/Kconfig                      |  14 ++
 drivers/char/tpm/tpm_vtpm_proxy.c             | 162 +++++++++++++++++-
 4 files changed, 212 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/efi-stub.rst b/Documentation/admin-guide/efi-stub.rst
index f8e7407698bd..6722c88d3817 100644
--- a/Documentation/admin-guide/efi-stub.rst
+++ b/Documentation/admin-guide/efi-stub.rst
@@ -51,9 +51,7 @@ The "initrd=" option
 --------------------
 
 Like most boot loaders, the EFI stub allows the user to specify
-multiple initrd files using the "initrd=" option. This is the only EFI
-stub-specific command line parameter, everything else is passed to the
-kernel when it boots.
+multiple initrd files using the "initrd=" option.
 
 The path to the initrd file must be an absolute path from the
 beginning of the ESP, relative path names do not work. Also, the path
@@ -83,6 +81,33 @@ is passed to bzImage.efi.
    It is also possible to provide an initrd using a Linux-specific UEFI
    protocol at boot time. See :ref:`pe-coff-entry-point` for details.
 
+The "vtpm_proxy_elf=" option
+----------------------------
+
+On x86-64, a test kernel built with ``CONFIG_TCG_VTPM_PROXY_EFI=y`` can
+start a TPM 2.0 emulator before IMA looks up the default TPM. Boot the
+kernel through its EFI PE entry point with Secure Boot disabled and no
+other TPM. For example::
+
+    fs0:\> bzImage.efi vtpm_proxy_elf=\EFI\Linux\vtpm_proxy
+
+Supply an absolute ASCII path on the same volume as the kernel. If the
+option is repeated, the last path is used. The emulator must be a
+statically linked 64-bit ELF executable for x86-64 no larger than 16 MiB.
+It runs as UID 0 without capabilities, has a private ramfs root and
+receives the read/write vTPM proxy server file descriptor as fd 0. It must
+handle SetLocality and TPM 2.0 commands without opening ``/dev/vtpmx``. No
+initramfs is required.
+
+Use a trusted emulator and boot volume. IMA cannot measure the emulator
+before it starts. Its PCRs do not reflect firmware measurements. Check
+that the emulator registered as ``tpm0`` before using the IMA results.
+
+The EFI stub stops the boot if it cannot load the file. Boot continues
+without the emulator if AMD Secure Memory Encryption (SME) is active, or
+if the kernel cannot execute the emulator or register the TPM within ten
+seconds.
+
 The "dtb=" option
 -----------------
 
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 5a93e125b70e..e02714202a7a 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8612,6 +8612,15 @@ Kernel parameters
 	vt.underline=	[VT] Default color for underlined text; 0-15.
 			Default: 3 = cyan.
 
+	vtpm_proxy_elf=	[X86-64,EFI,TPM,EARLY]
+			Format: <path>
+			Absolute path to a TPM 2.0 emulator on the EFI volume
+			holding the kernel. The EFI stub loads it, and the
+			kernel registers it as tpm0 before IMA initializes.
+			For testing only. Requires Secure Boot to be disabled
+			and CONFIG_TCG_VTPM_PROXY_EFI=y.
+			See Documentation/admin-guide/efi-stub.rst.
+
 	watchdog timers	[HW,WDT] For information on watchdog timers,
 			see Documentation/watchdog/watchdog-parameters.rst
 			or other driver-specific files in the
diff --git a/drivers/char/tpm/Kconfig b/drivers/char/tpm/Kconfig
index 35aff3003a32..9ee6e5bffa4e 100644
--- a/drivers/char/tpm/Kconfig
+++ b/drivers/char/tpm/Kconfig
@@ -237,6 +237,20 @@ config TCG_VTPM_PROXY
 	  /dev/vtpmX and a server-side file descriptor on which the vTPM
 	  can receive commands.
 
+config TCG_VTPM_PROXY_EFI
+	bool "Start a vTPM proxy emulator from the EFI System Partition for testing"
+	depends on TCG_VTPM_PROXY=y && X86_64 && EFI_STUB && DEBUG_KERNEL
+	depends on BINFMT_ELF && !STATIC_USERMODEHELPER
+	help
+	  Use vtpm_proxy_elf= to specify the path to a TPM 2.0 emulator on
+	  the kernel's EFI volume. Supply a statically linked 64-bit ELF
+	  executable for x86-64. The emulator inherits the server file
+	  descriptor as fd 0 and starts before IMA initializes.
+
+	  Use only on test systems with a trusted boot volume and Secure
+	  Boot disabled. The emulator controls the TPM responses and is
+	  not measured by IMA. If unsure, say N.
+
 config TCG_FTPM_TEE
 	tristate "TEE based fTPM Interface"
 	depends on TEE && OPTEE
diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtpm_proxy.c
index fddc79e917fb..79b70a85599a 100644
--- a/drivers/char/tpm/tpm_vtpm_proxy.c
+++ b/drivers/char/tpm/tpm_vtpm_proxy.c
@@ -21,6 +21,12 @@
 #include <linux/anon_inodes.h>
 #include <linux/poll.h>
 #include <linux/compat.h>
+#include <linux/efi.h>
+#include <linux/fs_struct.h>
+#include <linux/init_syscalls.h>
+#include <linux/major.h>
+#include <linux/mount.h>
+#include <linux/umh.h>
 
 #include "tpm.h"
 
@@ -612,6 +618,136 @@ static struct miscdevice vtpmx_miscdev = {
 	.fops = &vtpmx_fops,
 };
 
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+struct vtpm_proxy_helper {
+	struct file *server;
+	struct pid *pid;
+	struct delayed_work timeout;
+};
+
+static int __init vtpm_proxy_prepare_root(const char *path)
+{
+	const struct linux_efi_vtpm_proxy *table = __va(efi_vtpm_proxy.base);
+	struct file_system_type *type;
+	struct path root;
+	struct file *file;
+	loff_t pos = 0;
+	ssize_t len;
+	int rc;
+
+	type = get_fs_type("ramfs");
+	if (!type)
+		return -ENODEV;
+	root.mnt = vfs_kern_mount(type, 0, "ramfs", NULL);
+	put_filesystem(type);
+	if (IS_ERR(root.mnt))
+		return PTR_ERR(root.mnt);
+	root.dentry = root.mnt->mnt_root;
+	set_fs_root(current->fs, &root);
+	set_fs_pwd(current->fs, &root);
+	mntput(root.mnt);
+
+	rc = init_mkdir("/dev", 0755);
+	if (rc)
+		return rc;
+	rc = init_mknod("/dev/null", S_IFCHR | 0666,
+			new_encode_dev(MKDEV(MEM_MAJOR, 3)));
+	if (rc)
+		return rc;
+	/* init_mknod() applies the umask. */
+	rc = init_chmod("/dev/null", 0666);
+	if (rc)
+		return rc;
+
+	file = filp_open(path, O_WRONLY | O_CREAT | O_EXCL, 0500);
+	if (IS_ERR(file))
+		return PTR_ERR(file);
+	len = kernel_write(file, table->data, efi_vtpm_proxy.size, &pos);
+	/* Drop write access before kernel_execve() opens the executable. */
+	__fput_sync(file);
+	if (len < 0)
+		return len;
+	return len == efi_vtpm_proxy.size ? 0 : -EIO;
+}
+
+static int __init vtpm_proxy_init_helper(struct subprocess_info *info,
+					 struct cred *cred)
+{
+	struct vtpm_proxy_new_dev dev = { .flags = VTPM_PROXY_FLAG_TPM2 };
+	struct vtpm_proxy_helper *helper = info->data;
+	struct file *file;
+	int rc;
+
+	rc = vtpm_proxy_prepare_root(info->path);
+	if (rc)
+		return rc;
+
+	file = vtpm_proxy_create_device(&dev);
+	if (IS_ERR(file))
+		return PTR_ERR(file);
+	if (dev.fd || dev.tpm_num) {
+		put_unused_fd(dev.fd);
+		fput(file);
+		return -EBUSY;
+	}
+
+	/* Pin the proxy until registration finishes even if the helper exits. */
+	helper->server = get_file(file);
+	fd_install(dev.fd, file);
+	cred->cap_bset = CAP_EMPTY_SET;
+	cred->cap_inheritable = CAP_EMPTY_SET;
+	helper->pid = get_task_pid(current, PIDTYPE_PID);
+	return 0;
+}
+
+static void __init vtpm_proxy_timeout(struct work_struct *work)
+{
+	struct vtpm_proxy_helper *helper = container_of(to_delayed_work(work),
+						       struct vtpm_proxy_helper, timeout);
+
+	vtpm_proxy_fops_undo_open(helper->server->private_data);
+}
+
+static int __init vtpm_proxy_register_efi_chip(struct vtpm_proxy_helper *helper)
+{
+	struct proxy_dev *proxy_dev = helper->server->private_data;
+	struct tpm_chip *chip = proxy_dev->chip;
+	bool timed_out;
+	int rc;
+
+	INIT_DELAYED_WORK_ONSTACK(&helper->timeout, vtpm_proxy_timeout);
+	schedule_delayed_work(&helper->timeout, 10 * HZ);
+	rc = tpm_chip_register(chip);
+	timed_out = !cancel_delayed_work_sync(&helper->timeout);
+	destroy_delayed_work_on_stack(&helper->timeout);
+	if (!rc && !timed_out && chip->nr_allocated_banks) {
+		set_bit(STATE_REGISTERED_FLAG, &proxy_dev->state);
+		dev_info(&chip->dev, "Registered EFI vTPM proxy emulator\n");
+		return 0;
+	}
+
+	vtpm_proxy_fops_undo_open(proxy_dev);
+	if (!rc)
+		tpm_chip_unregister(chip);
+	kill_pid(helper->pid, SIGKILL, 1);
+	if (timed_out)
+		return -ETIMEDOUT;
+	return rc ?: -ENODEV;
+}
+
+static int __init vtpm_proxy_start_helper(struct vtpm_proxy_helper *helper)
+{
+	static char *argv[] __initdata = { "/vtpm_proxy", NULL };
+	struct subprocess_info *info;
+
+	info = call_usermodehelper_setup(argv[0], argv, NULL, GFP_KERNEL,
+					 vtpm_proxy_init_helper, NULL, helper);
+	if (!info)
+		return -ENOMEM;
+	return call_usermodehelper_exec(info, UMH_WAIT_EXEC);
+}
+#endif
+
 static int __init vtpm_module_init(void)
 {
 	int rc;
@@ -619,7 +755,8 @@ static int __init vtpm_module_init(void)
 	workqueue = create_workqueue("tpm-vtpm");
 	if (!workqueue) {
 		pr_err("couldn't create workqueue\n");
-		return -ENOMEM;
+		rc = -ENOMEM;
+		goto out;
 	}
 
 	rc = misc_register(&vtpmx_miscdev);
@@ -627,6 +764,29 @@ static int __init vtpm_module_init(void)
 		pr_err("couldn't create vtpmx device\n");
 		destroy_workqueue(workqueue);
 	}
+out:
+#ifdef CONFIG_TCG_VTPM_PROXY_EFI
+	if (efi_vtpm_proxy.size) {
+		struct linux_efi_vtpm_proxy *table = __va(efi_vtpm_proxy.base);
+		size_t len = PAGE_ALIGN(struct_size(table, data,
+						    efi_vtpm_proxy.size));
+		struct vtpm_proxy_helper helper = {};
+		int err = rc ?: vtpm_proxy_start_helper(&helper);
+
+		/* UMH_WAIT_EXEC has finished copying the executable to ramfs. */
+		free_reserved_area(table, (void *)table + len, -1,
+				   "vTPM proxy");
+		if (!err)
+			err = vtpm_proxy_register_efi_chip(&helper);
+		if (err)
+			pr_err("Cannot start EFI vTPM proxy emulator: %d\n",
+			       err);
+		/* fput() would defer the release until after init_ima(). */
+		if (helper.server)
+			__fput_sync(helper.server);
+		put_pid(helper.pid);
+	}
+#endif
 
 	return rc;
 }
-- 
2.47.3

