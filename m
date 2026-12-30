Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798592844;
	b=cB9Vf+ddUYFu2UJA0R18PQoNc0fRTYCcRHzhitaBvqr6rxYUqYv0UYwJVKEDHi597kit
	 LQb3tA7fzMcgDovnTv8WivYELMpu48bFwPSkcuiEcmzFlwWm7b4tsYlth3j+cF2wbFfwD
	 WTe/ZtxPbDJFzI8rr2MTbkeimjo3Xvo0Bu7CXFy3OlrvWXdKdOHU++hE7FmlhWU1hL69H
	 nM5DMtm6LDR8yI1YG+JoeNPtZk3ZwClD1wAOroVe+R5YzUr2ufqCIegJtOcApKP+tsw0i
	 ATmtM9RIePXGmuTnkiBi8hLep657XbdvVM613lHEqr3GjTNaxmOrDBvg+/IzAk9ctpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798592844;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=AEANO2OfJ1Wed6MCG/GL7WY5Xv+1PfZJpIc0jXAVaaQ=;
	b=AqtkhDGjQ+kSeF5Okj0oBS8ZC4yPPdVBy0UYtgTENeN1Bvo5zss36YEgwtDZnLLQ5J/u
	 QLqB4rja7MEVn0GYYlvtL4DGnFe23TqSM/se+gOMNGlIljBFhMO1+JZCs+fCz3TOVckjy
	 wV3SmipEyIX507yxB0CD5dT7HYLjDdU67aOBYjTjGhePWlz0g45ZV7g6dUxeqISgpn0Hy
	 4Z54TpGDnshyoJdVASWO6mxfv2hfbCTXkot9/uXHTjPDi/uPcdEHCqY4y/IUW2E425lOJ
	 rKKdw38U1+Qk0GwmOiLcxoEi6WvAdKdvXF9DIdR3eQN/2cJStv+2Crrx4soyJCnYmWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dtVyFMaO;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D953606A31F;
	Wed, 30 Dec 2026 01:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D953606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dtVyFMaO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=AEANO2OfJ1Wed6MCG/GL7WY5Xv+1PfZJpI
	c0jXAVaaQ=; b=dtVyFMaOVNze+l3Cun4sqweK1lYOI2iYRCpOFlX/F3Cjk132H+
	H9fnApmrYu21JYfvjfWtKfryhGZ7jRbHz5G08R2QthLrBrO/s55ZTVjU00SYcWd3
	kkjBOqVcMZKKv31XOXCMmxUOLi15u65HxsU0dNO7Kh6XKzJAoX6cPUDAw=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.188.54])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAHei44WTRrMaasAQ--.3471S4;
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
Subject: [PATCH v2 2/2] pstore/ram: skip zones overlapping the initrd
Date: Wed, 30 Dec 2026 09:07:04 +0800
Message-ID: <20261230010704.522760-3-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgAHei44WTRrMaasAQ--.3471S4
X-Coremail-Antispam: 1UD129KBjvJXoWxKF4kXF13KFWUGw13JrW5ZFb_yoWxJw4Upr
	ZrAas5J395tFW5JF43CrnrWayYy3WrAw1DtryUG34v9w1q9r1fZ342y343Cay8trZ5G3W3
	tFZ8J34fCF13JrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUXwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280
	aVCY1x0267AKxVWxJr0_GcWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4
	CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvj
	eVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCY02
	Avz4vE14v_KwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02
	F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GF
	ylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r
	1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07br
	wZxUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREQB2sy8SiE4wAxsR

The areas described in the device tree only exist in the kernel, so the
firmware placing the initrd cannot avoid them and the initrd may end up
inside one of them.  When that happens, registering the overlapping zone
silently corrupts the initrd: the console zone in particular is written
continuously once it is registered as a printk console, so the initrd is
destroyed within milliseconds of the zone being set up, and the boot
fails with "Initramfs unpacking failed: invalid magic at start of
compressed archive".

Refuse to register any zone that overlaps the initrd and log which one
was dropped.  The dropped zone is not used for this boot only; the initrd
is freed later, and nothing stops the memory from being used afterwards.
This can only detect the overlap while the initrd still exists: the
built-in driver probes at postcore_initcall(), well before the initramfs
is unpacked, so the check covers the normal case; a module loaded later
cannot see the initrd and gets no protection.

Report the zone sizes from the effective context, not from the parsed
data, so /sys/module/ramoops/parameters/ describes what was registered.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.
---
 fs/pstore/ram.c | 103 +++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 79 insertions(+), 24 deletions(-)

diff --git a/fs/pstore/ram.c b/fs/pstore/ram.c
index aa056d039..3e3eb5ca8 100644
--- a/fs/pstore/ram.c
+++ b/fs/pstore/ram.c
@@ -21,6 +21,8 @@
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/mm.h>
+#include <linux/initrd.h>
+#include <linux/range.h>
 
 #include "internal.h"
 #include "ram_internal.h"
@@ -720,6 +722,29 @@ static int ramoops_parse_dt(struct platform_device *pdev,
 	return 0;
 }
 
+/* Skip a zone whose physical range overlaps the still-live initrd. */
+static bool ramoops_skip_zone(struct device *dev, const char *name,
+			      phys_addr_t start, size_t size)
+{
+	struct range initrd;
+	struct range zone;
+
+	if (!size || !initrd_phys_range(&initrd))
+		return false;
+
+	zone.start = start;
+	zone.end = start + size - 1;
+	if (!range_overlaps(&zone, &initrd))
+		return false;
+
+	dev_warn(dev, "ignoring %s zone 0x%llx-0x%llx: it overlaps the initrd (0x%llx-0x%llx)\n",
+		 name, (unsigned long long)zone.start,
+		 (unsigned long long)zone.end,
+		 (unsigned long long)initrd.start,
+		 (unsigned long long)initrd.end);
+	return true;
+}
+
 static int ramoops_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -786,32 +811,60 @@ static int ramoops_probe(struct platform_device *pdev)
 
 	dump_mem_sz = cxt->size - cxt->console_size - cxt->ftrace_size
 			- cxt->pmsg_size;
-	err = ramoops_init_przs("dmesg", dev, cxt, &cxt->dprzs, &paddr,
-				dump_mem_sz, cxt->record_size,
-				&cxt->max_dump_cnt, 0, 0);
-	if (err)
-		goto fail_init;
+	if (ramoops_skip_zone(dev, "dmesg", paddr, dump_mem_sz)) {
+		cxt->record_size = 0;
+		paddr += dump_mem_sz;
+	} else {
+		err = ramoops_init_przs("dmesg", dev, cxt, &cxt->dprzs, &paddr,
+					dump_mem_sz, cxt->record_size,
+					&cxt->max_dump_cnt, 0, 0);
+		if (err)
+			goto fail_init;
+	}
 
-	err = ramoops_init_prz("console", dev, cxt, &cxt->cprz, &paddr,
-			       cxt->console_size, 0);
-	if (err)
-		goto fail_init;
+	if (ramoops_skip_zone(dev, "console", paddr, cxt->console_size)) {
+		paddr += cxt->console_size;
+		cxt->console_size = 0;
+	} else {
+		err = ramoops_init_prz("console", dev, cxt, &cxt->cprz, &paddr,
+				       cxt->console_size, 0);
+		if (err)
+			goto fail_init;
+	}
 
-	err = ramoops_init_prz("pmsg", dev, cxt, &cxt->mprz, &paddr,
-				cxt->pmsg_size, 0);
-	if (err)
-		goto fail_init;
+	if (ramoops_skip_zone(dev, "pmsg", paddr, cxt->pmsg_size)) {
+		paddr += cxt->pmsg_size;
+		cxt->pmsg_size = 0;
+	} else {
+		err = ramoops_init_prz("pmsg", dev, cxt, &cxt->mprz, &paddr,
+					cxt->pmsg_size, 0);
+		if (err)
+			goto fail_init;
+	}
 
 	cxt->max_ftrace_cnt = (cxt->flags & RAMOOPS_FLAG_FTRACE_PER_CPU)
 				? nr_cpu_ids
 				: 1;
-	err = ramoops_init_przs("ftrace", dev, cxt, &cxt->fprzs, &paddr,
-				cxt->ftrace_size, -1,
-				&cxt->max_ftrace_cnt, LINUX_VERSION_CODE,
-				(cxt->flags & RAMOOPS_FLAG_FTRACE_PER_CPU)
-					? PRZ_FLAG_NO_LOCK : 0);
-	if (err)
+	if (ramoops_skip_zone(dev, "ftrace", paddr, cxt->ftrace_size)) {
+		paddr += cxt->ftrace_size;
+		cxt->ftrace_size = 0;
+		cxt->max_ftrace_cnt = 0;
+	} else {
+		err = ramoops_init_przs("ftrace", dev, cxt, &cxt->fprzs, &paddr,
+					cxt->ftrace_size, -1,
+					&cxt->max_ftrace_cnt, LINUX_VERSION_CODE,
+					(cxt->flags & RAMOOPS_FLAG_FTRACE_PER_CPU)
+						? PRZ_FLAG_NO_LOCK : 0);
+		if (err)
+			goto fail_init;
+	}
+
+	if (!cxt->record_size && !cxt->console_size &&
+	    !cxt->pmsg_size && !cxt->ftrace_size) {
+		dev_err(dev, "every zone overlaps the initrd; ramoops disabled for this boot\n");
+		err = -ENODEV;
 		goto fail_init;
+	}
 
 	cxt->pstore.data = cxt;
 	/*
@@ -855,15 +908,17 @@ static int ramoops_probe(struct platform_device *pdev)
 
 	/*
 	 * Update the module parameter variables as well so they are visible
-	 * through /sys/module/ramoops/parameters/
+	 * through /sys/module/ramoops/parameters/.  The zone sizes come from
+	 * cxt, not pdata: a zone that was dropped above is reported as 0, so
+	 * the parameters describe what is actually registered.
 	 */
 	mem_size = pdata->mem_size;
 	mem_address = pdata->mem_address;
-	record_size = pdata->record_size;
+	record_size = cxt->record_size;
 	ramoops_max_reason = pdata->max_reason;
-	ramoops_console_size = pdata->console_size;
-	ramoops_pmsg_size = pdata->pmsg_size;
-	ramoops_ftrace_size = pdata->ftrace_size;
+	ramoops_console_size = cxt->console_size;
+	ramoops_pmsg_size = cxt->pmsg_size;
+	ramoops_ftrace_size = cxt->ftrace_size;
 	mem_type = pdata->mem_type;
 	ramoops_ecc = pdata->ecc_info.ecc_size;
 
-- 
2.53.0

