Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217493;
	b=eHTkAQyJUmjt+XXK7KsXGPms/WQRug9Q89NT+JgetAeTqskQRI5ymY6jikUan/tQdOED
	 G43VyxowdGAl1u5m3m+TTWQCtCfFcodwpwnZy8QwVD0Hwm4M3ijAFWIKJ643GO5G3nPmi
	 h2tqvkJkToi7lyaVPUrppk4dKkOlzT8nxbpsxYVd0BmyXkx4iuRhtybdCb79OWeWodedl
	 zZUlT6/yXYji9C4JdtijsKwmYHBsV/km6ca98sidzbFxq/EvD16YUUZ5rF/fX5xDtcIgP
	 GalSz9UFxcXJwD1IpYqjsTIziVhx6rzCLpZbMasQSQVEgRB5xudSjRYLstM/mIM3kzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cFZX/eiiSAhfoN840ahsJu0h8lzyFiThTx1ofl4LDvI=;
	b=cBta3S6ahqrkeiZx2Iiosr9NxKSuz2uW7ZPfci+OUjF2cssSYZPSaENyfI19NWGuGmN5
	 3Xwr5s+fC7MxH2gOHT/8tTsCOk0IKPynNvr+FSZ0olE+2SzPakQMV4p8GODssvcsX6wfR
	 jIQv+oZCMjtV3IoNp47fxPUpJ4tzCkfCbJJm5/4W9iyOFrZIxjikmw6oaf75L3OeWG7ho
	 aP0XVzZVVz8EGKRK1fwWjQ/owXM/DjjsFN994nEfO3vS7Ncw4aIh5RrLLbkGM+Bmi+dGB
	 LML5BU8JUaEfEGDnsrOzEwZbL/2pPOlq8TRnIhjVYJIW2DIxTmuYfWyH7i7oOSd5l6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="c9Tq/Wmb";
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EEAF606A688
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 03:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EEAF606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c9Tq/Wmb
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-466d41a1d9aso2482104fac.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 19:04:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217492; x=1797822292; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cFZX/eiiSAhfoN840ahsJu0h8lzyFiThTx1ofl4LDvI=;
        b=c9Tq/WmbEUG8/3Gt3dJ+7ChP3ve+Rlxsu9Ievoo/I9I6AwBaAdUyFvwGdEnlPlhXz3
         jptCRgR3R8D8a0Z4++maaGYpKzXsH7XbHCFG4PEz2+2G0QX8+dndb818e8qL3gZ+D8UF
         wx/JFhJkFkaPVru/eXWIFTjDGqePfeeNvS2TvKZgUtG4iOngCfP83G3humhys2TBD509
         fiC1vu51X7Wm3kryLb2dvA3qvf5xIQkB2mujG9yOgGLnyaX3U89mf5yEQye2Ufz9Ycs5
         Jhwc65/YBSFV0KJT52+2Tsa011XxcRlfWceN0TSbPzGFY26csQFqJIjb+gFU9urIbYzm
         BAxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217492; x=1797822292;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cFZX/eiiSAhfoN840ahsJu0h8lzyFiThTx1ofl4LDvI=;
        b=n4kqOOm4qlkWKlOAGr27qwFWj6CObV0XZEhI3IlIR9qgMMUo0SVLz6dKDLp1Hj+SLC
         utLmwC4hhuQTidhac6y6EAotHjNsbgawdmyCSUw/G9r4qMoMnmcuIHNYuwHJbVdyByge
         lU650zqEfrA0AxUTx4Wr3AAisqf2UOGMW2y/jrO6RsdnTvjuHZPmjilm34jJRQHGG6wh
         /l2f945nnBAWzP7nl0v2yauMTbiSMDgs0Lwgr8RzMQATwuOgAP+JJ7b2TrgJkmUTaxdF
         MyvIN3fyBlz7xH4cKVwVUJfVU4lAimHH2h18Zx82bWIcxBcymjnDKn09RD3tenobPCUi
         Fvsg==
X-Forwarded-Encrypted: i=1; AL+hErGT7b9SybyQUCIpyG8/nXcIV5V6vXmvDSDdmSXV3e7mQ5Bwk5Xzz+lg26XWtS/eTu9N5kMJXMvCMWUqbGfa@vger.kernel.org
X-Gm-Message-State: APuU4Z/gnWUOtUXUsM+uvMZ88kWzj6WmPuiC8gxE/oMRoCqYArZE61IH
	Cewm8PkAqb+EMKfoQGpVKTyTFqpc8u/XM/EaLcq9Vsl2RBrTK3ZTIGUByCS13nyS5G4AhkTknQ3
	ApnhZSYPEnGm4o2U8vlpXziH4tw==
X-Received: from jabgn16.prod.google.com ([2002:a05:6638:2c10:b0:620:1b60:b872])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1c84:b0:70b:af3d:2b4d with SMTP id 006d021491bc7-71c5fc15ff8mr5665179eaf.22.1797217491846;
 Sun, 13 Dec 2026 19:04:51 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:42 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-2-souravpanda@google.com>
Subject: [PATCH 1/7] dax/device: validate mmap offset alignment against dev_dax->align
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

__check_vma() requires the start and end of a device-dax mapping to be
aligned to dev_dax->align, but it never looks at the file offset.  A
caller that supplies an aligned address, either as a hint that happens
to be honoured or with MAP_FIXED, together with an offset that is only
page aligned gets a mapping.  Its PMD and PUD faults then resolve to a
physical address that is not aligned to the fault size.

Reject offsets that are not a multiple of dev_dax->align at mmap() time.
Also make the PMD and PUD fault handlers refuse to install an entry for
an unaligned physical address, as a backstop in case an aligned offset
still translates to one.

Fixes: dee410792419 ("/dev/dax, core: file operations and dax-mmap")
Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/dax/device.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/dax/device.c b/drivers/dax/device.c
index e52f4886fbaa4..9c956085d9122 100644
--- a/drivers/dax/device.c
+++ b/drivers/dax/device.c
@@ -14,8 +14,8 @@
 #include "bus.h"
 
 static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
-		       unsigned long start, unsigned long end, struct file *file,
-		       const char *func)
+		       unsigned long start, unsigned long end, pgoff_t pgoff,
+		       struct file *file, const char *func)
 {
 	struct device *dev = &dev_dax->dev;
 	unsigned long mask;
@@ -39,6 +39,12 @@ static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
 				mask);
 		return -EINVAL;
 	}
+	if (pgoff & (mask >> PAGE_SHIFT)) {
+		dev_info_ratelimited(dev,
+				     "%s: %s: fail, unaligned offset (%#lx, %#lx)\n",
+				     current->comm, func, pgoff, mask >> PAGE_SHIFT);
+		return -EINVAL;
+	}
 
 	if (!file_is_dax(file)) {
 		dev_info_ratelimited(dev,
@@ -54,7 +60,7 @@ static int check_vma(struct dev_dax *dev_dax, struct vm_area_struct *vma,
 		     const char *func)
 {
 	return __check_vma(dev_dax, vma->flags, vma->vm_start, vma->vm_end,
-			   vma->vm_file, func);
+			   vma->vm_pgoff, vma->vm_file, func);
 }
 
 static void dax_set_mapping(struct vm_fault *vmf, unsigned long pfn,
@@ -148,7 +154,7 @@ static vm_fault_t __dev_dax_pmd_fault(struct dev_dax *dev_dax,
 
 	pgoff = linear_page_index(vmf->vma, pmd_addr);
 	phys = dax_pgoff_to_phys(dev_dax, pgoff, PMD_SIZE);
-	if (phys == -1) {
+	if (phys == -1 || !IS_ALIGNED(phys, fault_size)) {
 		dev_dbg(dev, "pgoff_to_phys(%#lx) failed\n", pgoff);
 		return VM_FAULT_SIGBUS;
 	}
@@ -194,7 +200,7 @@ static vm_fault_t __dev_dax_pud_fault(struct dev_dax *dev_dax,
 
 	pgoff = linear_page_index(vmf->vma, pud_addr);
 	phys = dax_pgoff_to_phys(dev_dax, pgoff, PUD_SIZE);
-	if (phys == -1) {
+	if (phys == -1 || !IS_ALIGNED(phys, fault_size)) {
 		dev_dbg(dev, "pgoff_to_phys(%#lx) failed\n", pgoff);
 		return VM_FAULT_SIGBUS;
 	}
@@ -283,8 +289,8 @@ static int dax_mmap_prepare(struct vm_area_desc *desc)
 	 * fault time.
 	 */
 	id = dax_read_lock();
-	rc = __check_vma(dev_dax, desc->vma_flags, desc->start, desc->end, filp,
-			 __func__);
+	rc = __check_vma(dev_dax, desc->vma_flags, desc->start, desc->end,
+			 desc->pgoff, filp, __func__);
 	dax_read_unlock(id);
 	if (rc)
 		return rc;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

