Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041419;
	b=xjTJdrRkrzrv0Tmu57sby06KDTEFFKkVZgBwsRAtVa3/w02iwIbfn4/WWVf+vJQRF2RA
	 QSQfKCE5jnYVZ2/8I+A2w1RiQIgqN+mK1aGaAY23zjqFeGSsMwxLtpVeNDnH2LoGP4Aiu
	 989vhBaYfmADN5MdzJHgN+ra/7AszvTkTn7y8t83SzSLef/ncRLVbc2pDZiVqy8k1JhFo
	 46H3uLCeLOfAOfFEPjCWU3C9PkD1Uyxqbq5+ODH4CbuFQCM5VzUwAnGqNy3O0NpsQjqAu
	 mwUTmi/yy/yjpYYh/tytYl8cadHHPEKkoXwxlYTEAIj9bKEnPSwz+EYBeLvzN+D2nyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uhTkP8Y0xwEDf9aWFIQ6RHiQRvp4I+XwgzD10ZIg1bs=;
	b=QiGIr/SBVWWUFvb584ShY0eGP/KGdOxBwzXZaDumLcSPUY48dzJC/UyfODk3y12BHLuT
	 7Nx5DMjrPGd11fN/+LYIrxt7se89dA/BWhz9Uc3LQUacKGZ1HZyRDhbwsQaj4Whi2Xoku
	 s0azWWNlqHO1kygUvzSYNmleCOpCWaeOc62K6iFWPBVE0CuxXEzV/uU5wjTxx3IzSmZ2a
	 2BgtDg3bQcPo18UeUiyI8EHLGgcSOH8Tuq2bjYvQtWRgqng6hGcvGmXYCIjSo0+RZEYW+
	 4k6AtBsNXtyJhZWPbx+C9u8NwqnTEvQIj9SSjpfNvVt0SsT1NTF5l1tFV2E4r17PRbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgA4lbo4;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507A0606A320
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 12:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 507A0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgA4lbo4
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso95750815e9.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 04:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796041417; x=1796646217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uhTkP8Y0xwEDf9aWFIQ6RHiQRvp4I+XwgzD10ZIg1bs=;
        b=zgA4lbo4ONYbaV69FNP24L9+PMPCmo2Uadz9cfK5/dhRDMXIlxGVqYZduV2UFQw+xl
         5b0AkS6Hq2gAHPpOS9sdUAVbSEd2rq+Qv7sJVAEAut1l6B99+SRnUawGwWdnSuVvIYhL
         ILPpVu3wql6O19eB07V/ut/YjRLbH8xISku7e6Q4c0Cbf2DUwugMzRLTjPFyCZ9rOOQB
         GbxLJgi2RajuZ4SHwk/HqXY9qduyP3JK7naSx7xpP1Tm5X2euu+9IxeMgw9pSCnnLaek
         b5m6vm94ZqH+7Q1g4z7QzwNqq6PETrik9XwfrC9WkV0f8rpNKIWWnEALgSdkANmlHwhc
         UhOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041417; x=1796646217;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uhTkP8Y0xwEDf9aWFIQ6RHiQRvp4I+XwgzD10ZIg1bs=;
        b=2N0zWl3nBZjY5nQeBMT3PtAxJQ7OaBapb8Eg51rTFksEG0cLCLd465R5G/Lzqo+GrE
         UO5wMi3G8l0vaZgT4hmxK1N5vw5mnZKrApuPJ//22932OQkte60cU2txg6ItTyPXvU4y
         QZuIMjMZqORLLgLjbdAJmOhvZAeRXlMdeyf9u6U4vhjWpmVDkDHhsq2hjBIGpNlB0bUT
         05k6yIfDJzNsYkAkptsnzvQ4tT3CVESihVgNYsxTcytJsrvuTv/C0gsLGudRUKDxDLJF
         xpY2PgvI5gVyEy7AjvtRQohuaMvnYKutaykmbbCS3jc78wi8WtuA60e4x79jUIAXHwaJ
         biWQ==
X-Forwarded-Encrypted: i=1; AL+hErEmZmvBlfar3zApstkONn4Bs69zvrRaS1GnGnSYBtZHX9+AiU9hrUB4+WtG+Oa1c9UB6DJ8BpMvXE319i7O@vger.kernel.org
X-Gm-Message-State: APuU4Z8hna+2NJsekcXYMPSfrLdIoao+ihhey2ay2/FUbgmxxlH+24Px
	S69S1LV4WeRBPwa9S3hxUUV/rG95Cg4uSpok7EL4d/yvwTvhgRvGO0Dq
X-Gm-Gg: AZFdTZdbbO6AMskun3iFEZ/F3/OtA0f+dzeqH1ulbK++g6OsrFjuiTGvf1mQ/DQj2Pj
	hMlTk1eRJGsmkbjNSN6bUQhVfxpA1bj+ssW4EEd7dRG7msImM+NufgvjtvDXVHuIttzkqa3GQtM
	khya8Tt2P6X0UdhTLCHKQfDCSaZ++pu9cIbLQezlNXP+EkDBPcITQM61twmhA5O5Ix0qvqb9Pwm
	SDMBRcangumgBx4FYaT7TABBAEHsE5U0YTn8MjMPSKGPn4ys93V8cyMcDGvMCaUz2ogAMQJeiYY
	07Rz5EGF+7wNlBiexiXuDsIcD+FNIzxHL5Th7F5XdUsv1JeW2UWrNFx9uJOEoayUtPYNZh6IPc6
	swyrMnvOrP3KdgiD5mC/04nntUfOHQKAIR9+aRQLq81jH4hhH0PmlftGfBYgu3EpsFbAofMsNan
	4n2IYdfxOTFLJazRz5ub5GWMK7aCd6ZisIwwUAM9MwoqtXc6qVJV0lRVbMsR42DntU1wL0hRbWA
	zG4hoax73chVSSp1zaCHwxVaajqR+MCqosM8zggRP84WV0DIZFQXxaWCBKFsuOtDJUlhGLd40n7
	yWwmwj4JORFy3LYfnp8Szk6rtgyRDYGZWHOlt7mldHM+fmAmEYreaVku0MF2DWql9SACKM7JzMy
	TyzXeCLo=
X-Received: by 2002:a05:600c:848a:b0:4bb:6626:5a25 with SMTP id 5b1f17b1804b1-4bb88813462mr563480835e9.20.1796041416278;
        Mon, 30 Nov 2026 04:23:36 -0800 (PST)
Received: from localhost (bl20-90-91.dsl.telepac.pt. [2.81.90.91])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm968877905e9.3.2026.11.30.04.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:23:35 -0800 (PST)
From: =?UTF-8?q?V=C3=ADtor=20Hugo=20Silva?= <vitorhg20080@gmail.com>
To: linux-riscv@lists.infradead.org
Cc: linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	kees@kernel.org,
	david@kernel.org,
	sashiko-reviews@lists.linux.dev,
	=?UTF-8?q?V=C3=ADtor=20Hugo=20Silva?= <vitorhg20080@gmail.com>
Subject: [PATCH RFC v3] riscv: Synchronize instructions written to ESP32-P4 PSRAM
Date: Mon, 30 Nov 2026 12:23:28 +0000
Message-ID: <20261130122328.280061-1-vitorhg20080@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127221346.197911-1-vitorhg20080@gmail.com>
References: <20261127221346.197911-1-vitorhg20080@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On ESP32-P4, loads can observe updated instruction bytes in the data
cache while instruction fetch still sees stale bytes. During boot,
runtime constant patching can then use an invalid address.

Write back L1D and L2 for the affected PSRAM range, invalidate L1I
and issue fence.i. Use 32 KiB chunks so interrupts can run between
chunks. Bound polling per command and stop issuing commands after a
timeout. Treat failure to synchronize patched kernel text as fatal
and exclude the synchronization helpers from kprobes.

Use checked synchronization for executable loading, signal return
trampolines, the first executable NOMMU mapping of a region and
growth of the NOMMU program break. A failed mmap synchronization
discards the new mapping. A failed brk synchronization returns the
current break.

On ESP32-P4, honor nonempty intervals in riscv_flush_icache(). Check
that the requested interval is covered by the calling process's
mappings under mmap_lock. Return -EINVAL for reversed intervals and
-EFAULT for gaps. Propagate cache synchronization errors. Keep the
existing whole-cache flush for empty intervals.

An earlier board test reproduced stale instructions after fence.i
alone. On the Waveshare ESP32-P4-Module-DEV-KIT, a userspace probe
received SIGILL at the first instruction written to an executable
mapping with the published v1 patch. With v2, the same probe executes
modified instructions after riscv_flush_icache() with flags 0 and
LOCAL. It also checks return values for unmapped, reversed and empty
ranges and invalid flags. The board boots to a shell, runs bFLT
programs and delivers SIGUSR1 to the shell.

The syscall also builds with ESP32-P4 support disabled in an RV32
NOMMU configuration.

Detect the ESP32-P4 from the root Device Tree compatible before jump
label initialization. Use that result to gate access to the cache
controller and ESP32-P4 range handling in riscv_flush_icache().

Perform PSRAM synchronization in flush_icache_range() so callers such
as KGDB and the module loader get the required cache maintenance.
Synchronize the two instructions of an RV32 runtime constant together.
Keep checked error handling for userspace.

AI assisted with the cache paths and the test preparation.

Link: https://docs.espressif.com/projects/esp-idf/en/stable/esp32p4/api-reference/system/mm_sync.html
Signed-off-by: Vítor Hugo Silva <vitorhg20080@gmail.com>
---
Changes in v3:
- Detect the running SoC before enabling ESP32-P4 cache synchronization
  and syscall range handling.
- Synchronize PSRAM from flush_icache_range() and batch the RV32
  runtime constant instruction pair.
- Boot-tested v3 on the Waveshare ESP32-P4-Module-DEV-KIT. The shell
  handled SIGUSR1 and the same userspace icache probe passed.

v2: https://lore.kernel.org/r/20261127221346.197911-1-vitorhg20080@gmail.com

 arch/riscv/include/asm/cacheflush.h    |  13 ++-
 arch/riscv/include/asm/runtime-const.h |  17 ++-
 arch/riscv/kernel/patch.c              |  22 +++-
 arch/riscv/kernel/setup.c              |   5 +
 arch/riscv/kernel/signal.c             |   6 +-
 arch/riscv/kernel/sys_riscv.c          |  43 +++++++-
 arch/riscv/mm/cacheflush.c             | 137 +++++++++++++++++++++++++
 fs/binfmt_flat.c                       |   6 +-
 fs/exec.c                              |  10 +-
 include/linux/cacheflush.h             |   7 ++
 mm/nommu.c                             |  31 +++---
 11 files changed, 265 insertions(+), 32 deletions(-)

diff --git a/arch/riscv/include/asm/cacheflush.h b/arch/riscv/include/asm/cacheflush.h
index c2b0a2928f06..b87b06292606 100644
--- a/arch/riscv/include/asm/cacheflush.h
+++ b/arch/riscv/include/asm/cacheflush.h
@@ -75,15 +75,26 @@ void flush_icache_mm(struct mm_struct *mm, bool local);
 
 #endif /* CONFIG_SMP */
 
+#define flush_icache_range flush_icache_range
+#ifdef CONFIG_RISCV_ESP32P4_CLIC
+extern bool riscv_esp32p4_cache_enabled;
+
+void flush_icache_range(unsigned long start, unsigned long end);
+int esp32p4_sync_user_text(unsigned long start, unsigned long end);
+
+#define flush_icache_user_range_checked esp32p4_sync_user_text
+#else
+#define riscv_esp32p4_cache_enabled false
+
 /*
  * RISC-V doesn't have an instruction to flush parts of the instruction cache,
  * so instead we just flush the whole thing.
  */
-#define flush_icache_range flush_icache_range
 static inline void flush_icache_range(unsigned long start, unsigned long end)
 {
 	flush_icache_all();
 }
+#endif
 
 extern unsigned int riscv_cbom_block_size;
 extern unsigned int riscv_cboz_block_size;
diff --git a/arch/riscv/include/asm/runtime-const.h b/arch/riscv/include/asm/runtime-const.h
index ce2008bb5227..7000ced5d758 100644
--- a/arch/riscv/include/asm/runtime-const.h
+++ b/arch/riscv/include/asm/runtime-const.h
@@ -190,8 +190,7 @@
 
 static inline void __runtime_fixup_caches(void *where, unsigned int insns)
 {
-	/* On riscv there are currently only cache-wide flushes so va is ignored. */
-	__always_unused uintptr_t va = (uintptr_t)where;
+	uintptr_t va = (uintptr_t)where;
 
 	flush_icache_range(va, va + 4 * insns);
 }
@@ -243,8 +242,15 @@ static inline void __runtime_fixup_32(__le16 *lui_parcel, __le16 *addi_parcel, u
 	addi_res = cpu_to_le32(addi_insn);
 	lui_res = cpu_to_le32(lui_insn);
 	mutex_lock(&text_mutex);
-	patch_insn_write(addi_parcel, &addi_res, sizeof(addi_res));
-	patch_insn_write(lui_parcel, &lui_res, sizeof(lui_res));
+	if (IS_ENABLED(CONFIG_32BIT) && riscv_esp32p4_cache_enabled) {
+		/* The RV32 pair is contiguous and can share one cache sync. */
+		__le32 insns[] = { lui_res, addi_res };
+
+		patch_text_nosync(lui_parcel, insns, sizeof(insns));
+	} else {
+		patch_insn_write(addi_parcel, &addi_res, sizeof(addi_res));
+		patch_insn_write(lui_parcel, &lui_res, sizeof(lui_res));
+	}
 	mutex_unlock(&text_mutex);
 }
 
@@ -252,7 +258,8 @@ static inline void __runtime_fixup_ptr(void *where, unsigned long val)
 {
 #ifdef CONFIG_32BIT
 		__runtime_fixup_32(where, where + 4, val);
-		__runtime_fixup_caches(where, 2);
+			if (!riscv_esp32p4_cache_enabled)
+				__runtime_fixup_caches(where, 2);
 #else
 		__runtime_fixup_32(where, where + 8, val);
 		__runtime_fixup_32(where + 4, where + 12, val >> 32);
diff --git a/arch/riscv/kernel/patch.c b/arch/riscv/kernel/patch.c
index 2b5adf01c550..a10b91a445c9 100644
--- a/arch/riscv/kernel/patch.c
+++ b/arch/riscv/kernel/patch.c
@@ -208,14 +208,15 @@ int patch_text_set_nosync(void *addr, u8 c, size_t len)
 	int ret;
 
 	ret = patch_insn_set(addr, c, len);
-	if (!ret)
-		flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
+	if (ret)
+		return ret;
 
-	return ret;
+	flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
+	return 0;
 }
 NOKPROBE_SYMBOL(patch_text_set_nosync);
 
-int patch_insn_write(void *addr, const void *insn, size_t len)
+static int patch_insn_copy(void *addr, const void *insn, size_t len)
 {
 	size_t size;
 	int ret;
@@ -237,13 +238,24 @@ int patch_insn_write(void *addr, const void *insn, size_t len)
 
 	return 0;
 }
+NOKPROBE_SYMBOL(patch_insn_copy);
+
+int patch_insn_write(void *addr, const void *insn, size_t len)
+{
+	int ret = patch_insn_copy(addr, insn, len);
+
+	if (!ret && riscv_esp32p4_cache_enabled)
+		flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
+
+	return ret;
+}
 NOKPROBE_SYMBOL(patch_insn_write);
 
 int patch_text_nosync(void *addr, const void *insns, size_t len)
 {
 	int ret;
 
-	ret = patch_insn_write(addr, insns, len);
+	ret = patch_insn_copy(addr, insns, len);
 	if (!ret)
 		flush_icache_range((uintptr_t)addr, (uintptr_t)addr + len);
 
diff --git a/arch/riscv/kernel/setup.c b/arch/riscv/kernel/setup.c
index d79f99b86033..f99c8dc33601 100644
--- a/arch/riscv/kernel/setup.c
+++ b/arch/riscv/kernel/setup.c
@@ -258,6 +258,11 @@ static void __init parse_dtb(void)
 	if (early_init_dt_scan(dtb_early_va, dtb_early_pa)) {
 		const char *name = of_flat_dt_get_machine_name();
 
+#ifdef CONFIG_RISCV_ESP32P4_CLIC
+		/* Identify the cache hardware before jump label patching. */
+		riscv_esp32p4_cache_enabled =
+			of_flat_dt_is_compatible(of_get_flat_dt_root(), "esp,esp32p4");
+#endif
 		if (name) {
 			pr_info("Machine model: %s\n", name);
 			dump_stack_set_arch_desc("%s (DT)", name);
diff --git a/arch/riscv/kernel/signal.c b/arch/riscv/kernel/signal.c
index 59784dc117e4..05266d7c1466 100644
--- a/arch/riscv/kernel/signal.c
+++ b/arch/riscv/kernel/signal.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/compat.h>
+#include <linux/cacheflush.h>
 #include <linux/signal.h>
 #include <linux/uaccess.h>
 #include <linux/syscalls.h>
@@ -21,7 +22,6 @@
 #include <asm/switch_to.h>
 #include <asm/vector.h>
 #include <asm/csr.h>
-#include <asm/cacheflush.h>
 #include <asm/usercfi.h>
 
 unsigned long signal_minsigstksz __ro_after_init;
@@ -453,7 +453,9 @@ static int setup_rt_frame(struct ksignal *ksig, sigset_t *set,
 
 	addr = (unsigned long)&frame->sigreturn_code;
 	/* Make sure the two instructions are pushed to icache. */
-	flush_icache_range(addr, addr + sizeof(frame->sigreturn_code));
+	err = flush_icache_user_range_checked(addr, addr + sizeof(frame->sigreturn_code));
+	if (err)
+		return err;
 
 	regs->ra = addr;
 #endif /* CONFIG_MMU */
diff --git a/arch/riscv/kernel/sys_riscv.c b/arch/riscv/kernel/sys_riscv.c
index 22fc9b3268be..36bdfdedf116 100644
--- a/arch/riscv/kernel/sys_riscv.c
+++ b/arch/riscv/kernel/sys_riscv.c
@@ -5,8 +5,9 @@
  * Copyright (C) 2017 SiFive
  */
 
+#include <linux/cacheflush.h>
+#include <linux/mm.h>
 #include <linux/syscalls.h>
-#include <asm/cacheflush.h>
 #include <asm-generic/mman-common.h>
 
 static long riscv_sys_mmap(unsigned long addr, unsigned long len,
@@ -52,6 +53,33 @@ SYSCALL_DEFINE6(mmap2, unsigned long, addr, unsigned long, len,
 }
 #endif
 
+#ifdef CONFIG_RISCV_ESP32P4_CLIC
+static int esp32p4_flush_icache_mapped_range(unsigned long start,
+					   unsigned long end)
+{
+	struct mm_struct *mm = current->mm;
+	struct vm_area_struct *vma;
+	unsigned long covered = start;
+	int ret = -EFAULT;
+
+	VMA_ITERATOR(vmi, mm, start);
+
+	mmap_read_lock(mm);
+	for_each_vma_range(vmi, vma, end) {
+		if (vma->vm_start > covered)
+			break;
+		covered = vma->vm_end;
+		if (covered >= end) {
+			ret = flush_icache_user_range_checked(start, end);
+			break;
+		}
+	}
+	mmap_read_unlock(mm);
+
+	return ret;
+}
+#endif
+
 /*
  * Allows the instruction cache to be flushed from userspace.  Despite RISC-V
  * having a direct 'fence.i' instruction available to userspace (which we
@@ -63,8 +91,8 @@ SYSCALL_DEFINE6(mmap2, unsigned long, addr, unsigned long, len,
  *
  * sys_riscv_flush_icache() is defined to flush the instruction cache over an
  * address range, with the flush applying to either all threads or just the
- * caller.  We don't currently do anything with the address range, that's just
- * in there for forwards compatibility.
+ * caller. The generic implementation uses a whole-cache flush. ESP32-P4
+ * also synchronizes mapped PSRAM in the requested range.
  */
 SYSCALL_DEFINE3(riscv_flush_icache, uintptr_t, start, uintptr_t, end,
 	uintptr_t, flags)
@@ -73,6 +101,15 @@ SYSCALL_DEFINE3(riscv_flush_icache, uintptr_t, start, uintptr_t, end,
 	if (unlikely(flags & ~SYS_RISCV_FLUSH_ICACHE_ALL))
 		return -EINVAL;
 
+#ifdef CONFIG_RISCV_ESP32P4_CLIC
+	if (riscv_esp32p4_cache_enabled) {
+		if (end < start)
+			return -EINVAL;
+		if (end > start)
+			return esp32p4_flush_icache_mapped_range(start, end);
+	}
+#endif
+
 	flush_icache_mm(current->mm, flags & SYS_RISCV_FLUSH_ICACHE_LOCAL);
 
 	return 0;
diff --git a/arch/riscv/mm/cacheflush.c b/arch/riscv/mm/cacheflush.c
index f8ead7cb7c7d..b8cebf188210 100644
--- a/arch/riscv/mm/cacheflush.c
+++ b/arch/riscv/mm/cacheflush.c
@@ -4,10 +4,147 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/align.h>
+#include <linux/export.h>
+#include <linux/io.h>
+#include <linux/irqflags.h>
 #include <linux/of.h>
+#include <linux/panic.h>
 #include <linux/prctl.h>
+#include <linux/sizes.h>
 #include <asm/acpi.h>
 #include <asm/cacheflush.h>
+#include <asm/kprobes.h>
+
+#ifdef CONFIG_RISCV_ESP32P4_CLIC
+bool riscv_esp32p4_cache_enabled __ro_after_init;
+
+#define ESP32P4_CACHE_BASE		0x3ff10000
+#define ESP32P4_CACHE_SYNC_CTRL		0x98
+#define ESP32P4_CACHE_SYNC_MAP		0x9c
+#define ESP32P4_CACHE_SYNC_ADDR		0xa0
+#define ESP32P4_CACHE_SYNC_SIZE		0xa4
+
+#define ESP32P4_CACHE_INVALIDATE	BIT(0)
+#define ESP32P4_CACHE_WRITEBACK		BIT(2)
+#define ESP32P4_CACHE_SYNC_DONE		BIT(4)
+#define ESP32P4_CACHE_SYNC_MAX_POLLS	1000000
+
+#define ESP32P4_CACHE_L1_I0		BIT(0)
+#define ESP32P4_CACHE_L1_D		BIT(4)
+#define ESP32P4_CACHE_L2		BIT(5)
+
+#define ESP32P4_PSRAM_START		0x48000000UL
+#define ESP32P4_PSRAM_END		0x4c000000UL
+#define ESP32P4_CACHE_MAX_LINE		128
+
+static int esp32p4_cache_sync(u32 map, u32 start, u32 size, u32 op,
+			       unsigned int count)
+{
+	/* The caller holds local IRQs disabled on the single supported hart. */
+	static bool sync_failed;
+	void __iomem *base = (void __iomem *)ESP32P4_CACHE_BASE;
+	unsigned int polls;
+
+	if (sync_failed)
+		return -EIO;
+
+	writel(map, base + ESP32P4_CACHE_SYNC_MAP);
+	writel(start, base + ESP32P4_CACHE_SYNC_ADDR);
+	writel(size, base + ESP32P4_CACHE_SYNC_SIZE);
+
+	while (count--) {
+		writel(op, base + ESP32P4_CACHE_SYNC_CTRL);
+		/* Order the sync command before reading its completion status. */
+		mb();
+		for (polls = 0; polls < ESP32P4_CACHE_SYNC_MAX_POLLS; polls++) {
+			if (readl(base + ESP32P4_CACHE_SYNC_CTRL) & ESP32P4_CACHE_SYNC_DONE)
+				break;
+			cpu_relax();
+		}
+		if (polls == ESP32P4_CACHE_SYNC_MAX_POLLS) {
+			sync_failed = true;
+			return -ETIMEDOUT;
+		}
+	}
+
+	return 0;
+}
+NOKPROBE_SYMBOL(esp32p4_cache_sync);
+
+static int esp32p4_cache_writeback(u32 start, u32 size)
+{
+	int ret;
+
+	/* Repeat writeback to avoid losing a sync with conflicting writes. */
+	ret = esp32p4_cache_sync(ESP32P4_CACHE_L1_D, start, size, ESP32P4_CACHE_WRITEBACK, 2);
+	if (ret)
+		return ret;
+
+	return esp32p4_cache_sync(ESP32P4_CACHE_L2, start, size, ESP32P4_CACHE_WRITEBACK, 2);
+}
+NOKPROBE_SYMBOL(esp32p4_cache_writeback);
+
+static int esp32p4_sync_text(unsigned long start, unsigned long end, bool fatal)
+{
+	unsigned long flags;
+
+	if (!riscv_esp32p4_cache_enabled)
+		return 0;
+
+	start = max(start, ESP32P4_PSRAM_START);
+	end = min(end, ESP32P4_PSRAM_END);
+	if (start >= end)
+		return 0;
+
+	start = ALIGN_DOWN(start, ESP32P4_CACHE_MAX_LINE);
+	end = ALIGN(end, ESP32P4_CACHE_MAX_LINE);
+
+	/* Allow interrupts between chunks if they were enabled on entry. */
+	while (start < end) {
+		u32 size = min_t(u32, end - start, SZ_32K);
+		int ret;
+
+		local_irq_save(flags);
+		ret = esp32p4_cache_writeback(start, size);
+		if (!ret)
+			ret = esp32p4_cache_sync(ESP32P4_CACHE_L1_I0, start, size,
+						 ESP32P4_CACHE_INVALIDATE, 1);
+		if (ret) {
+			if (fatal)
+				panic("ESP32-P4 text cache sync failed: %d\n", ret);
+			local_irq_restore(flags);
+			return ret;
+		}
+
+		local_flush_icache_all();
+		local_irq_restore(flags);
+		start += size;
+	}
+
+	return 0;
+}
+NOKPROBE_SYMBOL(esp32p4_sync_text);
+
+void flush_icache_range(unsigned long start, unsigned long end)
+{
+	esp32p4_sync_text(start, end, true);
+	flush_icache_all();
+}
+EXPORT_SYMBOL(flush_icache_range);
+NOKPROBE_SYMBOL(flush_icache_range);
+
+int esp32p4_sync_user_text(unsigned long start, unsigned long end)
+{
+	int ret = esp32p4_sync_text(start, end, false);
+
+	if (!ret)
+		flush_icache_all();
+
+	return ret;
+}
+NOKPROBE_SYMBOL(esp32p4_sync_user_text);
+#endif
 
 #ifdef CONFIG_SMP
 
diff --git a/fs/binfmt_flat.c b/fs/binfmt_flat.c
index b5b5ca1a44f7..890a81d805dc 100644
--- a/fs/binfmt_flat.c
+++ b/fs/binfmt_flat.c
@@ -32,6 +32,7 @@
 #include <linux/user.h>
 #include <linux/slab.h>
 #include <linux/binfmts.h>
+#include <linux/cacheflush.h>
 #include <linux/personality.h>
 #include <linux/init.h>
 #include <linux/flat.h>
@@ -40,7 +41,6 @@
 
 #include <asm/byteorder.h>
 #include <linux/unaligned.h>
-#include <asm/cacheflush.h>
 #include <asm/page.h>
 #include <asm/flat.h>
 
@@ -830,7 +830,9 @@ static int load_flat_file(struct linux_binprm *bprm,
 #endif /* CONFIG_BINFMT_FLAT_OLD */
 	}
 
-	flush_icache_user_range(start_code, end_code);
+	ret = flush_icache_user_range_checked(start_code, end_code);
+	if (ret)
+		return ret;
 
 	/* zero the BSS,  BRK and stack areas */
 	if (clear_user((void __user *)(datapos + data_len), bss_len +
diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..9066d2bebd1a 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -23,6 +23,7 @@
  * formats.
  */
 
+#include <linux/cacheflush.h>
 #include <linux/kernel_read_file.h>
 #include <linux/slab.h>
 #include <linux/file.h>
@@ -827,8 +828,13 @@ EXPORT_SYMBOL(open_exec);
 ssize_t read_code(struct file *file, unsigned long addr, loff_t pos, size_t len)
 {
 	ssize_t res = vfs_read(file, (void __user *)addr, len, &pos);
-	if (res > 0)
-		flush_icache_user_range(addr, addr + len);
+
+	if (res > 0) {
+		int ret = flush_icache_user_range_checked(addr, addr + len);
+
+		if (ret)
+			return ret;
+	}
 	return res;
 }
 EXPORT_SYMBOL(read_code);
diff --git a/include/linux/cacheflush.h b/include/linux/cacheflush.h
index 55f297b2c23f..6a7d6f425737 100644
--- a/include/linux/cacheflush.h
+++ b/include/linux/cacheflush.h
@@ -26,4 +26,11 @@ static inline void flush_icache_pages(struct vm_area_struct *vma,
 
 #define flush_icache_page(vma, page)	flush_icache_pages(vma, page, 1)
 
+#ifndef flush_icache_user_range_checked
+#define flush_icache_user_range_checked(start, end) ({	\
+	flush_icache_user_range((start), (end));		\
+	0;						\
+})
+#endif
+
 #endif /* _LINUX_CACHEFLUSH_H */
diff --git a/mm/nommu.c b/mm/nommu.c
index 6c6f95329674..f310d1e29f09 100644
--- a/mm/nommu.c
+++ b/mm/nommu.c
@@ -16,6 +16,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/cacheflush.h>
 #include <linux/export.h>
 #include <linux/mm.h>
 #include <linux/sched/mm.h>
@@ -395,10 +396,9 @@ SYSCALL_DEFINE1(brk, unsigned long, brk)
 		return brk;
 	}
 
-	/*
-	 * Ok, looks good - let it rip.
-	 */
-	flush_icache_user_range(mm->brk, brk);
+	if (flush_icache_user_range_checked(mm->brk, brk))
+		return mm->brk;
+
 	return mm->brk = brk;
 }
 
@@ -1193,7 +1193,7 @@ unsigned long do_mmap(struct file *file,
 	/* okay... we have a mapping; now we have to register it */
 	result = vma->vm_start;
 
-	current->mm->total_vm += len >> PAGE_SHIFT;
+
 
 share:
 	BUG_ON(!vma->vm_region);
@@ -1201,6 +1201,19 @@ unsigned long do_mmap(struct file *file,
 	if (vma_iter_prealloc(&vmi, vma))
 		goto error_vma_iter_prealloc;
 
+	/* Flush the region before publishing its first executable mapping. */
+	if (vma->vm_flags & VM_EXEC && !region->vm_icache_flushed) {
+		ret = flush_icache_user_range_checked(region->vm_start,
+						      region->vm_end);
+		if (ret)
+			goto error_free_mapped;
+
+		region->vm_icache_flushed = true;
+	}
+
+	if (region->vm_usage == 1)
+		current->mm->total_vm += len >> PAGE_SHIFT;
+
 	add_nommu_region(region);
 
 	setup_vma_to_mm(vma, current->mm);
@@ -1208,13 +1221,6 @@ unsigned long do_mmap(struct file *file,
 	/* add the VMA to the tree */
 	vma_iter_store_new(&vmi, vma);
 
-	/* we flush the region from the icache only when the first executable
-	 * mapping of it is made  */
-	if (vma->vm_flags & VM_EXEC && !region->vm_icache_flushed) {
-		flush_icache_user_range(region->vm_start, region->vm_end);
-		region->vm_icache_flushed = true;
-	}
-
 	up_write(&nommu_region_sem);
 
 	return result;
@@ -1250,6 +1256,7 @@ unsigned long do_mmap(struct file *file,
 	show_mem();
 	ret = -ENOMEM;
 
+error_free_mapped:
 	/* in case that the region is allocated via do_mmap_private() */
 	if ((region->vm_usage == 1) && (region->vm_flags & VM_MAPPED_COPY))
 		free_page_series(region->vm_start, region->vm_top);
-- 
2.56.1

