Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235378;
	b=JtrzLNZbP4XeC2fm5HG2LEjlMszlmrATi7y9kcrYkX4R4BP8+12UUH1ChfzN0or5xCYG
	 1/QTGFavCi8uS7zbGlk4KLyRCHJ3o52R2IDaWOYKiZF5jwcgzke6P/f7IYvRoXvsQm5Dh
	 /REr8vmHw2LXE6gXsGvg4Z2K1rGogYhSFanE5i6OuLOQ1jxX2vO1SlOGhwQDiVeaSo9DU
	 DZGGtIec/gEGtBoWVrJV2s2Ca+PQ/FkptM4sTxx1RLaRB63pkOEcAKckXtZkmaGJ0U8ew
	 TfIiKBMBlWu6VxWdoA5isHuwo4du+PjGcxjW/n0DVDk0gmWGA+otmBq7692r65SfE+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qMeQDqfLN1FyWwIPokMTZC1op8178GaWgJJRh2Vf8Yw=;
	b=041sC3W9In4FTIvsYWI64vVIAM6v/tFN+0l+Uq4fL7k1ysKjonJPA2x4Dw6jkosCyiPt
	 AIEI6r55XU/szhP+9WD/ed5TUwAQqRM8PX/pgkPl6xG+5nFY68Ow3+smaUZhqhuU6Ul8e
	 IAq9gy1zxM3ehyBWNrSuccTD7KKs4x64X5o9gmQNRT2fBSSZNMdtXfwueHanwxO6DxnJy
	 w2Xyvj0igRjIxQ/9YxjaxeY9xn87JGp37ucxeOOYhjvZFkfrcRhV62zU3e6GYpW7pjgXE
	 uxkSksWOZIvDrTuNBohGP0gRbAq2W/tvRMC53KB7iMp7C8Kx4cmcFaQ8Wp8s33OVYWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=ZIeq7guy;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F81606A324
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 21:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F81606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=ZIeq7guy
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5607935b21cso49479321cf.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 13:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1798235377; x=1798840177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qMeQDqfLN1FyWwIPokMTZC1op8178GaWgJJRh2Vf8Yw=;
        b=ZIeq7guyDZvshUlW7x5ytgCn/z8GW9YCHdE6z+gMXO9rn01pg4QPBhLyqztuLFr66R
         uJH0zKpubmom1X4mVYdRkmsUH//UbVuIRqMRmEdLpJYSrqWnW4W8VPKSeB57l7jgVhkQ
         MGFaRhEnayiY8NGe221haABaNP8uBdDDE0olPp4AMMiz4WFtlZZYNjyVfRAsG/JpsKh5
         NPjVtW5Kbfg/8nCZMPSZ9T+SYM8aqh2m2OyuNSEwE/dNgx2wBaky54qAU2owVCOOZx1v
         20pCHeUPc4NIp990kgFwT041LT8Dy6wTJUhUqVeFSaHZWfLcMzYLrOt/hjZZtzl1+C9Z
         WxmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235377; x=1798840177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qMeQDqfLN1FyWwIPokMTZC1op8178GaWgJJRh2Vf8Yw=;
        b=csEXp0BLoqLbiOYDNMLCUV8rNAQpVCk7P+c57bD9YBjSYtvFiFJaamSBw83RVRD7XE
         ibvSASpggSIlUPTyaRNfdG4XdIkLiYPBfdZdpVjqISRUcLwd5nmavBHBsNz+3hUS7Tva
         er/giyvO626xV8cU13AaQmoyoTjpiXaVRU3p100CO3lHZIK2XcvFcrePkV8+bHjgWLIP
         G1dEZpwcBzfOZFIul74femCZArkTdaRMWS+C5Tf3NXHau9Jmx3jcHm//3ZhyY3w8to2L
         6MmAMrPAsHWgCsUGz6jYNJVDUELHjdIOQUdWs86ORB8Q+Lfkb2Jx+FaXs9YVw78SmG1t
         8VBw==
X-Forwarded-Encrypted: i=1; AL+hErFLJPO4WkMvnhPDwY40I/rahXShhHDVVHnAduy2CqwYE9gpXyDZ+Rty4OS6e788qraxbmF2POjZAFCxOz6Y@vger.kernel.org
X-Gm-Message-State: AB4q+uE3apH/rh5x1Nns9XjbOfIpXCc6O9Hh6ImR3MDiFqffRxIFLxEA
	i5lqRXEaNCm8ykRTsSL5CnG97A6b5sgAdRgzLJk0sKt7b45cz1VOcuqLYQOxVed3ygo=
X-Gm-Gg: AZFdTZf/U7OznE2dPesaDAzAOLqC2ePWK2Uc8O7Q6w1d8TKPfeZNvg5TlHozA0VVTCI
	Vuf6vupaPFIafIRJzaBF6cTDgbKJRMwhnxF+ffRxjOJr2yWdNYpOC+pgoEvFwTqLJaY2IkAF0mj
	wZ7elVMrVtmn3cHOEhtTXn6FWSJU9A5tETdTGm/Fqg0trBhPkt0UKuvgvON+J2bbv0/+kYsUONh
	nfuBl2Gxsl9pmkl9w8RV78oFqjc3ZR5XCLTpbcJdz9yynSma8qdXeE8gNnhfSggfdDt0OlNyecw
	BG2A5P0HkYaXzn8pjflkD8qGCk5WpSgzxsPHy0mhXGN32e07DSPfKVDahLkw8AaiiqY9M3rn7Cn
	W85dTKwFS7uBzuXBYKaPjuAH7VD6C3kJqPl4FQ5fY4jF9AIYGmpgO5w1al65iPsRe45HBewYo3i
	rQ5dQ1pcOoKJ794rB6Dd6u9mcmZtXwCjvuEsqp3pPcThyVOGnydceVR7+EikBGCQSrCVdbwnoqC
	xCXhJliIjRcqknajBZrCbOSQ3+zul2qn0TwTj057cTkUSq9BH0HBpIDpR18Pq7At2oMmnG6MJBo
	foAjt8VytJ+nTij5dsBO6x5SDrlZgAO5WCRgujMzczwsiZ/hbMjg50H4Oqa9Uu+2bB5IUMNZomS
	tlnF1Ma0IoIIntb9vDFf/PAAyJSOIM7sh0bUExHw=
X-Received: by 2002:ac8:5987:0:b0:560:3be7:b4ff with SMTP id d75a77b69052e-5608f4a0c16mr192818211cf.61.1798235376993;
        Fri, 25 Dec 2026 13:49:36 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264d17a024sm92901536d6.34.2026.12.25.13.49.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:49:36 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: apopple@nvidia.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk
Cc: jack@suse.cz,
	willy@infradead.org,
	djwong@kernel.org,
	alison.schofield@intel.com,
	nvdimm@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	Amit Prasad <amit@modal.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] fsdax: check the mapped length for all dax_iomap_direct_access() callers
Date: Fri, 25 Dec 2026 21:49:05 +0000
Message-ID: <20261225214906.860966-2-amit@modal.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225214906.860966-1-amit@modal.com>
References: <20261225214906.860966-1-amit@modal.com>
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

dax_direct_access() may map fewer pages than asked for, e.g. when a
device-mapper target ends the range early. dax_iomap_direct_access()
checks the length only for callers that also ask for a pfn, so the
dax_iomap_copy_around(), dax_unshare_iter(), and
dax_range_compare_iter() methods may use memory outside the device's
returned range. Additionally, dax_iomap_iter() passes
dax_iomap_copy_around() the remaining length of the write instead of the
length the device mapped.

Thus, unshare, dedupe, and copy-on-write writes which cross these
boundaries can read/write to out-of-range data and corrupt it.

Check the length in dax_iomap_direct_access() for every caller, and
limit the length that dax_iomap_iter() passes to dax_iomap_copy_around()
to the mapped range, so that these out-of-range operations fail with an
error instead.

Also, if dax_iomap_copy_around() fails in a CoW fault,
dax_fault_iter() has already inserted the new entry, and a PMD fault
still reports the range as written. This results in XFS remapping file
ranges to unfilled blocks.

Copy before inserting the entry, and fall back to PTEs if a PMD copy
fails. Unmap the range before the copy, as dax_insert_entry() did, so
that stores through other mappings are not lost.

Fixes: e28cd3e50f30 ("fsdax: output address in dax_iomap_pfn() and rename it")
Fixes: ff17b8df224b ("fsdax: introduce dax_iomap_cow_copy()")
Cc: stable@vger.kernel.org
Suggested-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Amit Prasad <amit@modal.com>
---
 fs/dax.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef..cd8c2969d9db 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1281,11 +1281,13 @@ static int dax_iomap_direct_access(const struct iomap *iomap, loff_t pos,
 		rc = length;
 		goto out;
 	}
-	if (!pfnp)
-		goto out_check_addr;
 	rc = -EINVAL;
 	if (PFN_PHYS(length) < size)
 		goto out;
+	if (!pfnp) {
+		rc = 0;
+		goto out_check_addr;
+	}
 	if (*pfnp & (PHYS_PFN(size)-1))
 		goto out;
 
@@ -1688,18 +1690,19 @@ static int dax_iomap_iter(struct iomap_iter *iomi, struct iov_iter *iter)
 			break;
 		}
 
+		map_len = PFN_PHYS(map_len);
+		map_len -= offset;
+		if (map_len > end - pos)
+			map_len = end - pos;
+
 		if (cow) {
-			ret = dax_iomap_copy_around(pos, length, PAGE_SIZE,
+			ret = dax_iomap_copy_around(pos, map_len, PAGE_SIZE,
 						    srcmap, kaddr);
 			if (ret)
 				break;
 		}
 
-		map_len = PFN_PHYS(map_len);
 		kaddr += offset;
-		map_len -= offset;
-		if (map_len > end - pos)
-			map_len = end - pos;
 
 		if (recovery)
 			xfer = dax_recovery_write(dax_dev, pgoff, kaddr,
@@ -1868,14 +1871,17 @@ static vm_fault_t dax_fault_iter(struct vm_fault *vmf,
 	if (err)
 		return pmd ? VM_FAULT_FALLBACK : dax_fault_return(err);
 
-	*entry = dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);
-
 	if (write && iomap->flags & IOMAP_F_SHARED) {
+		/* Stop stores to the source through other mappings. */
+		unmap_mapping_pages(vmf->vma->vm_file->f_mapping, xas->xa_index,
+				    size >> PAGE_SHIFT, false);
 		err = dax_iomap_copy_around(pos, size, size, srcmap, kaddr);
 		if (err)
-			return dax_fault_return(err);
+			return pmd ? VM_FAULT_FALLBACK : dax_fault_return(err);
 	}
 
+	*entry = dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);
+
 	folio = dax_to_folio(*entry);
 	if (dax_fault_is_synchronous(iter, vmf->vma))
 		return dax_fault_synchronous_pfnp(pfnp, pfn);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

