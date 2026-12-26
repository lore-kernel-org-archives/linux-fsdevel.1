Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310870;
	b=Ni49SN1bBuZd8z5vweMHGS2hUKvUyj5jIq4BHob9sjuLFCkWprDSNsdPgw8qIdG6JGwp
	 X0lIIzJ459UpLL/1sWAOTAkM+0tjbgDnDB3wzmjmnmznijVM9/E61qi+eiRxeYmI9/baU
	 Rccrezxuv8DPnlvbCLzcbepIoMBUGCZC13obiNeDd2TYXhS2H+QZa8huXD0az61FuSFjB
	 0Qa+dqpnPf+eSqNgLNZDuViJXWSmbI7tCgVruYA/qff6m8hmm9Y4PhxKsbSy+qcwQ6o7E
	 BSJS3bUS4njZoxWYnCYBv+1dhBbjjW+ZcV6toXkyhNBXsz23Maes2/KVEzcYABEByuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZrTeP8yHA6AZl5QVQgguURN5OM8dFDydkYWsjFhZgQs=;
	b=pVRZVzI/CdPSXouuBCPOW3q+RVYiT8PUu4PGCbi9F+G4PavaJ0TRkV3ezvKRGDS97UN/
	 1SSjqQ8PWX+CCPudAzQopPWztcF4boNt81Op020AkLjNyUeDAxQvkeevf05u44f3yYNN8
	 NqkImidrZsT70d/iocMMIaCXMzoyp4HSn5FSx7l82WkhFh6gfylfunp31F8Ubr6rx1jbZ
	 ik/o3oAW3DdPh28yBnASWAofA3OU7Cx+Ba5m4hV3enGBpmcezXLiVWzoddNntoqco2aLJ
	 zxZIljeGz43PpQHfx0wyMvPSVCJv2wxfUlOW9K7NIE2ltrQ239VSF5/7QEGXKgcsssw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irh4ATTh;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0EC606A31A
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 18:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B0EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irh4ATTh
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so29221335e9.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 10:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798310869; x=1798915669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrTeP8yHA6AZl5QVQgguURN5OM8dFDydkYWsjFhZgQs=;
        b=irh4ATThGej4DSh07UaOi5kGtvCucgC2L7BTlLummlRdNYdcGBssBpsoErrORKrNhV
         dye8SA+bMWkgxU3wxlvJyiHGVEB9d0+OIWBQhSNUI8IoNoyG7fuJhE1uAZo2FD9OM5uw
         kMArBMzPAIt3U09AeVn6Zxa5IXSgv8mUfa+gh+KPqQUTXyJWGmXMnpGbUMqc83YzxOFj
         ZW1iv1YBeRPW9ANlfS2lj3R/r94XUVXUUEnAAK8+iLVrkyC596HkcN2UW5q1RaPbCTsG
         L4fSktYvqtzmErP2k2S5m/W5F7YEuAbOl+76rNwstzIClFG42y/vq0e1FFM9/SHwwKyJ
         Gv1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798310869; x=1798915669;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZrTeP8yHA6AZl5QVQgguURN5OM8dFDydkYWsjFhZgQs=;
        b=T0QFnBjpuVIbUA97g8/6dB/n38b4vnfBTVl/oWuSsMrqvevCJ7NIh+Krkoo2Iqhka7
         8GnNYETeLJwrmFkoiC6Km6Y62VDF3elH8adzASJBWLmYus3QISwpKLFLqVFi9cS4THuk
         Cbv4ws7NhbczRQbcFbfkK5zHKjRNUinpCiBF7UUMt5RFKNRa+k+kU/K0PR0xlRjlZqm3
         oslvMGYKMCc1gp3kX8b45ZAw8Q7hYHstBoXbrYz1DRorDW93GXCP39CPjSZ+g3RZ82K3
         mWpuH0H598kS0BdTyyrXqGCi939lqq0KNMS9d+LCX6her6NTslGW59CDQBM6djU9Bbib
         u7ew==
X-Forwarded-Encrypted: i=1; AL+hErFhlVANNomKUEJdaRPaJuST4pgC5MPVOUrDiolF0k4c7y/5EOn8KS586L9egnK5gZtZIWHlJoixiLzRBqK6@vger.kernel.org
X-Gm-Message-State: AB4q+uFmJy27BZRbtPOKWv8Rptu1CevGmPqat7H0oMSt4ZB/8O8hxp1k
	fJf2TfQB4qEaJ3GLG2jHUCT+9j+noxuXkXKFZo80qHm38iSp8LZAgHa5trDg3yAUHxe+rw==
X-Gm-Gg: AZFdTZdtFWjDMA0aU7avaTIqn4d4S+p/Ki+UgirBlNJcpDbJ9FgE7SgzOsflWsqSXUO
	MC6ZIkGPa+4VcdHrMF/W+dad644gcqYenUf+E/JJYnrHSy5fT6UZwFBXjxB7EEX8b7eLqOUEvOI
	Izz4ZHp3ICYVvaODiFdlqtcAGsszv8chBWRdiU0LRv0ty1RRIVVN+ycxCPnmA3MYxOP5Hgmf282
	oemp/dAkiFt2cdc7iZbiHtNcXCY2q40wUhlvAZpqLZ8Ozgq5AaM07E06s1ClM7Kik2LVDjhU23W
	ixJS4Y11FM1/SacfFvS6Zt+9YsO2Bedrb/WjmkSHX10cWBIXL1Olf0hsyPrkyMs5vPGM68Ss7z9
	39WKM28FuDxfIcThkhDUtk4wAWN4yF54UdTotpddLYc/7FDCzwVadMnbfp2Z6bCxrDKhQHnvots
	Tm+cwftCxDSlmMd9l0hYrlQ/O75KA2CUmb2ZDOwctid+W85MIEqi1sdBz8DJNcE2v9xNWWeIlGW
	TwSimO/cKQdBl3evlNoT8luARQdeqhBAvUPpbVJ6ocFwLU2srrLo54vWdFtKaw/nEh0nsMcNDY+
	WIJCYvrra8qOCNOBWhAJyA/v5izBqV/w2IaWb+L1Iy29c6lFOIUbOXhPDobARR88+NGK9L28
X-Received: by 2002:a05:600c:4fd6:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdcf8b1971mr243326185e9.22.1798310868479;
        Sat, 26 Dec 2026 10:47:48 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm254291795e9.4.2026.12.26.10.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:47:48 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: kees@kernel.org
Cc: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH] binfmt_elf: Batch argv accesses on native x86-64
Date: Sat, 26 Dec 2026 19:46:13 +0100
Message-ID: <20261226184613.441731-1-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On exec, create_elf_tables() stores each argv pointer and walks the
corresponding string on the new stack. For long lists of short
arguments this repeatedly opens and closes user access.

On native x86-64 with at least 256 arguments, validate a range
covering up to 32 pointer slots and the string data through the end
of the current page. Write each pointer before scanning the string.
Reload the aligned first word of each string and mask the bytes
before its start. Close user access before calling strnlen_user()
for a string crossing a page, with the remaining MAX_ARG_STRLEN
budget.

If the range check fails, resume the existing loop at the first
unprocessed argument. Keep the store and scan error paths distinct.
Leave copy_strings(), envp and compat handling alone.

With 2048 short arguments in a one-vCPU KVM guest, median time
savings from exec to the entry marker were 22.7% for a raw ELF
binary and 22.4% for a static PIE. The median saving for a whole
basename invocation with 2048 paths was 4.6%.

I used OpenAI Codex to develop and review the bounded argv scan,
generate test cases, analyze the paired timings and draft this
message.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Tested this change alone against linux-next 1c7085b7b1c1 on a Ryzen
7 4800H under WSL2 with nested KVM. Both arms used the same config
and initramfs with SMAP exposed. QEMU ran on one WSL logical CPU.
The guest used jiffies/PIT and tsc_early_khz from KVM_GET_TSC_KHZ.
Host timestamps bracketed the guest TSC before and after each run.
All 144 boots passed the clock, 86 exec and 160 output checks.

There were 64 comparison pairs, 32 per order, and eight interleaved
baseline pairs. Positive percentages mean shorter elapsed time.
The columns give median savings, individual intervals and intervals
adjusted across 80 exec and six separate virtio-fs I/O endpoints.
The ranks are 24/41 and 18/47 of 64 pairs, using the timing bounds.
Wins count comparison pairs.

Workload               Saved %    Individual      Simultaneous  Wins
raw 64 KiB to marker   22.685  20.480  25.283  17.529  27.471  63
PIE 64 KiB to marker   22.369  19.900  24.869  19.511  26.324  63
dyn 64 KiB to marker   11.478   8.757  14.792   5.239  17.706  54
basename 2048 whole     4.570   1.861   6.627   0.672   9.918  47
ld.bfd whole            0.975  -1.056   6.471  -4.887  10.567  37
PIE argc 33            -1.426  -3.364  -0.474  -5.031   1.138  22
raw argc 255           -1.023  -2.434  -0.011  -3.245   2.493  23
raw argc 256           11.971   9.867  13.529   8.801  15.451  61
sha256sum 16 whole     -2.121  -6.496   4.332 -13.322  12.700  31

The 64 KiB cases add 2048 strings of 32 bytes including NUL. The
argc cases measure to the entry marker. The primary whole-command
test times fork through waitpid for GNU basename -a on 2048 paths
under include/. It takes the median of seven measured invocations
per boot after one warmup, with output checks outside the timer.

Two individual intervals indicated slower startup. Both tests were
below the helper threshold and had negative medians in both boot
orders. The cause remains open. Both adjusted intervals include
zero. The adjusted lower bounds leave a 2% loss possible for 59
of 80 endpoints. In baseline-only comparisons, 30 endpoints had
signed medians at least 2% from zero. All pairs are included.

In an earlier 16-pair KVM run the ld.bfd median was -2.71% and
raw argc 255 was -3.35%. Those samples are separate.

A QEMU TCG debug guest passed 418 native/i386 stack cases and
96 alignment checks with KASAN, UBSAN and lockdep. Compat
disassembly matched the baseline.

A separate focused KVM run used 32 pairs, balanced for order,
plus eight baseline pairs. Each boot used the median of 15
round medians of 31 launches per case after five warmups.
The two prespecified endpoints use order statistics 10/23
with clock bounds and a two-endpoint Bonferroni adjustment.
These observations are separate from the 64-pair study.

Case                 Saved %    Low %   High %   |A/A| %
pie2.argc33            1.459   -0.327    2.291    1.571
raw2.argc255           0.319   -0.360    0.895    0.840

The last column is the median absolute difference between
two baseline boots, as a percentage of the first boot.
Both intervals include zero and exclude a 2% slowdown for these
two cases under the focused protocol. This does not resolve the
remaining uncertainty in the broader study.

 fs/binfmt_elf.c | 84 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/fs/binfmt_elf.c b/fs/binfmt_elf.c
index 600c72decd36a1dc5064ebfc7ad8524ef3926bf2..75a76bd8b31b3d07049286fb6afd191578f1986a 100644
--- a/fs/binfmt_elf.c
+++ b/fs/binfmt_elf.c
@@ -50,6 +50,9 @@
 #include <linux/rseq.h>
 #include <asm/param.h>
 #include <asm/page.h>
+#ifdef CONFIG_X86_64
+#include <asm/word-at-a-time.h>
+#endif
 
 #ifndef ELF_COMPAT
 #define ELF_COMPAT 0
@@ -161,6 +164,77 @@ static int padzero(unsigned long address)
 #define ELF_BASE_PLATFORM NULL
 #endif
 
+#if defined(CONFIG_X86_64) && !ELF_COMPAT
+/*
+ * Write at most 32 pointers per access window. Keep the usual store
+ * before each scan and fetch the words again for every new string.
+ * Return the number of entries consumed, or an error.
+ */
+static noinline int put_elf_argv(elf_addr_t __user *sp, int argc,
+				 unsigned long *pos)
+{
+	const struct word_at_a_time constants = WORD_AT_A_TIME_CONSTANTS;
+	unsigned long p = *pos;
+	int i = 0;
+
+	while (i < argc) {
+		unsigned long addr = (unsigned long)&sp[i];
+		unsigned long end = (p & PAGE_MASK) + PAGE_SIZE;
+		unsigned long tail = 0;
+		int nr = min(argc - i, 32);
+
+		/* Check both the pointer slots and the aligned string loads. */
+		if (end <= p || addr > p || nr * sizeof(*sp) > p - addr)
+			break;
+		if (!user_access_begin(&sp[i], end - addr))
+			break;
+
+		while (nr-- && p < end) {
+			unsigned long word, data, start = p;
+			unsigned long offset = p % sizeof(word);
+
+			unsafe_put_user(p, &sp[i], fault);
+			i++;
+			p -= offset;
+			/* Only the first word can contain bytes before this string. */
+			unsafe_get_user(word, (unsigned long __user *)p, invalid);
+			word |= aligned_byte_mask(offset);
+			while (!has_zero(word, &data, &constants)) {
+				p += sizeof(word);
+				if (p == end) {
+					tail = MAX_ARG_STRLEN - (p - start);
+					break;
+				}
+				unsafe_get_user(word, (unsigned long __user *)p, invalid);
+			}
+			if (tail)
+				break;
+			data = prep_zero_mask(word, data, &constants);
+			p += find_zero(create_zero_mask(data)) + 1;
+		}
+		user_access_end();
+
+		/* A string spanning pages still has just one length budget. */
+		if (tail) {
+			size_t len = strnlen_user((void __user *)p, tail);
+
+			if (!len || len > tail)
+				return -EINVAL;
+			p += len;
+		}
+	}
+	*pos = p;
+	return i;
+
+invalid:
+	user_access_end();
+	return -EINVAL;
+fault:
+	user_access_end();
+	return -EFAULT;
+}
+#endif
+
 static int
 create_elf_tables(struct linux_binprm *bprm, const struct elfhdr *exec,
 		unsigned long interp_load_addr,
@@ -326,6 +400,16 @@ create_elf_tables(struct linux_binprm *bprm, const struct elfhdr *exec,
 
 	/* Populate list of argv pointers back to argv strings. */
 	p = mm->arg_end = mm->arg_start;
+#if defined(CONFIG_X86_64) && !ELF_COMPAT
+	if (unlikely(argc >= 256)) {
+		int done = put_elf_argv(sp, argc, &p);
+
+		if (done < 0)
+			return done;
+		sp += done;
+		argc -= done;
+	}
+#endif
 	while (argc-- > 0) {
 		size_t len;
 		if (put_user((elf_addr_t)p, sp++))
