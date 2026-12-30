Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592844;
	b=IWH9+pWThI/zzwjaJTI2j8QicMmQyvTe8jAsE8Ryx06dQ6StdVBHJFqwsKVLRalR3FCv
	 0G5vf5dmtOV+9ZK6890YqdzWy4bkBuxBO1p73xWa1NI+D4hDmjT64honBBayoR1OxY+e6
	 rdWUX5uqG69fWDZ2esWUZHaFUd9p9DUQXdGWc9fb1OUQkr1PAy17yxSjC5e06YFi99O2o
	 Mete7WKPw152jZetpnSbX2l/U7TdkIUy0Q7HtJNhD5wtt0mjXThyOjb83s4C59vTUpzDM
	 l2pNYBcsmdrOEGEfqLDyC0PfWN1A6iw1UQJ9axDXGwycAjsPT8kdagwQOf5KtgzN0Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592844;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=oPuIPU+x3CfwTmNRaQn5+GfKoeZb78SvS4KmQihTYzE=;
	b=iMmBCXxKfSvHg+nLh8Vq1LbtAHVPz1sHUE5DF8g3jnIHRGI3iRw6oKURCja6s729dXFp
	 higDfgAblodnSwJf31uc+u4CXaB2Z1zz83HQzpWLYotnFyam2jd03YXqj2QXLPmUJ7oGp
	 bsqswm9KnGWE+EP0Nc8ObwjVxvLcB8GPKrWHJJdRMHLgB7g74clzu5lH0CNzW00D6iScJ
	 OUyoBkFFvHmUu71XuSp9PY8VykIW2yFjFs4F2CL2xPR+jmPI+sNl35UM3aB8OcawO96rO
	 uBwkWmr8EmDYH2HXZ5lO4/UIMOZ443F8seUtY3Btlw1yqfHLfWYDt5Q5WZAIDeZX5sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dftkJNoI;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DAB0606A682;
	Wed, 30 Dec 2026 01:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DAB0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dftkJNoI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=oPuIPU+x3CfwTmNRaQn5+GfKoeZb78SvS4
	KmQihTYzE=; b=dftkJNoIaywdVnunW2ZyugTGoWuKvd/5m+J2oqu5YJJJGtqv5x
	C7QYgiR9kyP9CJbXEXJOJngBrNhsnLYme/JifQ55+yhpXFwBl5wdd8DoMEfUFqv0
	/6zBA4KRYs+DldPeoBBmEfjbSUas8QNdFW8vJ6cXR1fvcpD5VXIHxpHb8=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.188.54])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAHei44WTRrMaasAQ--.3471S3;
	Wed, 30 Dec 2026 09:07:06 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: kees@kernel.org,
	tony.luck@intel.com,
	gpiccoli@igalia.com
Cc: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] init: initrd: add initrd_phys_range()
Date: Wed, 30 Dec 2026 09:07:03 +0800
Message-ID: <20261230010704.522760-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230010704.522760-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261230010704.522760-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:3pYKCgAHei44WTRrMaasAQ--.3471S3
X-Coremail-Antispam: 1UD129KBjvJXoWxury3tryrWryUZr4DWFyxAFb_yoW5GF43pF
	Z7tw45Gr4vva97t39rG3W8u343Zrn3Ga4xXFyUG34kCw15Krn7Xw15Jr1jkrWDJrZ5WF1Y
	qFWjva45ua47AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPIb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280
	aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4
	CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvj
	eVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCY02
	Avz4vE14v_KwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02
	F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GF
	ylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
	1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07j5
	F4_UUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREQB2sy8SiE4wAwsQ

Memory handed to the kernel by the device tree (or by module parameters)
is invisible to the firmware that placed the initrd, so nothing prevents
the two from overlapping.  Add a helper that reports the physical range
the initrd occupies, so that a driver owning such an area can refuse to
use memory that currently holds it.

The range is only reported while the initrd exists; after it is freed the
helper returns false, which matches the fact that the memory is free to
reuse at that point.  It must not be marked __init, since a modular
caller may ask long after initmem has been discarded.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 include/linux/initrd.h |  7 +++++++
 init/initramfs.c       | 12 ++++++++++++
 2 files changed, 19 insertions(+)

diff --git a/include/linux/initrd.h b/include/linux/initrd.h
index 3086a462d..f0b780da4 100644
--- a/include/linux/initrd.h
+++ b/include/linux/initrd.h
@@ -3,6 +3,8 @@
 #ifndef __LINUX_INITRD_H
 #define __LINUX_INITRD_H
 
+#include <linux/range.h>
+
 /* starting block # of image */
 extern int rd_image_start;
 
@@ -21,9 +23,14 @@ extern void free_initrd_mem(unsigned long, unsigned long);
 extern unsigned long initrd_mem_end;
 extern void __init reserve_initrd_mem(void);
 extern void wait_for_initramfs(void);
+extern bool initrd_phys_range(struct range *range);
 #else
 static inline void __init reserve_initrd_mem(void) {}
 static inline void wait_for_initramfs(void) {}
+static inline bool initrd_phys_range(struct range *range)
+{
+	return false;
+}
 #endif
 
 extern phys_addr_t phys_initrd_start;
diff --git a/init/initramfs.c b/init/initramfs.c
index 11030cc1f..668602279 100644
--- a/init/initramfs.c
+++ b/init/initramfs.c
@@ -778,6 +778,18 @@ static void __init do_populate_rootfs(void *unused, async_cookie_t cookie)
 	init_flush_fput();
 }
 
+/* Report the initrd physical range; false once it is freed. */
+bool initrd_phys_range(struct range *range)
+{
+	if (!initrd_start || initrd_end <= initrd_start)
+		return false;
+
+	range->start = __pa(initrd_start);
+	range->end = __pa(initrd_end) - 1;
+	return true;
+}
+EXPORT_SYMBOL_GPL(initrd_phys_range);
+
 static ASYNC_DOMAIN_EXCLUSIVE(initramfs_domain);
 static async_cookie_t initramfs_cookie;
 
-- 
2.53.0

