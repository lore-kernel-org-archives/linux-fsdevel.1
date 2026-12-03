Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264558;
	b=EHWLDdgwPpwsFuzOPeq5KscPNSeLpy+JcI+3UgYHD9FLbTUMaQSPG18xzWAjK9th60JM
	 j0doYBfq57TjVCbm6OqiU429VlUTE3iKqsOgPBX1X/crmTnJxZpFFF1XKPn/vWMeSVmoT
	 +ZHvk6Sj6rZfnBSK/LCenLWQ+pkLjPAVpsCWRLf/BFaAnWSkOghgdwul323XNeIokU2fU
	 ox2gbDYCV/SKveagw7bQSQhnFJDoog0uXXQ0UJ+SpeuGevyC4mqKcSmH5Z+BeffKniSOo
	 SyKECz4KAXsOWlADf2Au2LmbW2RX/tO/ndHg5/JjK8oVABT3oQ41CPGZdv3kSqs1Qaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zlxLGmmgfjnBrB8qiBuHH19JevLlYNfXOuRGomVc6M8=;
	b=HGejTBme8ubuUKp9rR0siOCXcK9aTfhxvf3Rfp1ldy+fvPT3Vlh9i4HZlwLq13C5hHT0
	 WosaK5/u7QEZ1fCODqp3FIUPYAI7N0LZjkoHlBUqpOIB/rFTwADFRad1BUkfh9EC5meBL
	 GhAb8fY7gbrd42UzF+ffu46kP3v5lnbTnVkmEfkjPxqTnaYZ4ePOEud9VcJ3yPOxyFqVz
	 PVOnwBnRt+zut0RsW2OGoJ22xHzKyl3mnqkGYWR8x39hNbI0gQf90OuvxZ+vGqUgYzFXU
	 yzQ72i+ZLQWsBA2iny6G2h/JlFckrWeFzPH0NQs9yEhSb6UkOyYH8MufDV3KX0QMxwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=d9wjbb43;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620DD606A339
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 02:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 620DD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=d9wjbb43
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55d360ca878so116344311cf.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 18:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796264557; x=1796869357; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zlxLGmmgfjnBrB8qiBuHH19JevLlYNfXOuRGomVc6M8=;
        b=d9wjbb43N6teo3gbsIaYAXRyErypcLQrS+8DxBIimWyfYLbOs3Kbh4VoRJfezIxkg1
         OUcHP82oteykf7rP2/lK9ZXKFDT3oktLqya5oEdoZmsfW0Y18T8l/8kDASRUsyhM6kmh
         1bEhmlZmEHf425/fkTKr2qGiwnbZxd4HNXysL13Ju+PXYK3YRel7uOg5BEeCgDgTsHLO
         whX1JRrL5NCYbneydkrlpIfi2+zv4+CMfidXMJmszGAfNIbIiKy3J8BieYpD6gzXKb+6
         Hx3UchQmD1+uTOA40J1ET+vp5p+T3ocvX6qzo75CcX/8VYcHdIMakvBU4r8mnhK5ffbg
         Yp7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264557; x=1796869357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zlxLGmmgfjnBrB8qiBuHH19JevLlYNfXOuRGomVc6M8=;
        b=YtRamg6kqEyJjj/rMYhIAwYNsjdKKpZ2gGI6oQNtR9h18zJz0yvDZ5U+ncePB1sLK1
         zu3cSJl7ZEuo2uZt0bgP+VuNQblunbpUo4GldZsPE7FV9Ml5TpkmF+QoDk2IfhJ/XLsk
         I8is6Bq8nv3N8hoc6Fxd9v5f7dc1NsitcuimUFnycBwPLh0EaBZuWPoo1VLpTXhc6Exq
         eU/8DfgyU1gZDDNS57eeoBySqQVz0BpiQ/WqChSXYd3U3A+X18lQ0KpeVtOLVyuzaRW9
         BhdxSoeZaaRoAyu8tMDCdesCTxa3OWhSKLKHa5R24Od/sE1R5hINraI4FkF/0QBPDX2p
         FbDA==
X-Forwarded-Encrypted: i=1; AL+hErF4lEx5GvEs4GeZ/HDTZGYJslfCdvwCgMBizL4yww4M9vQpqpixGmGpnw3Vjz5LtYv8pV/zIVFesubOIiBi@vger.kernel.org
X-Gm-Message-State: APuU4Z/GtVOeATnQkaSFWGZpPhAz4+ln2wsqRZmZMZbBtiI6ZaozRnxi
	KOw+aVsWvmCQbwckb596SAf/KGyxhFOLVdGmLVHSKlRHPIsZKxq6ckfZviZmbdeCxCE=
X-Gm-Gg: AZFdTZd1eRAHHGftM7zGWdD50/fqwrU4eg3uRSVkA2+/ak/Jme/aFqaBhiRHK/c/lrM
	W1Vl5ADEDNah4OQRQBnUUORcRJp96WogJdXh53aObkAOMLSZyZ348P3HMf4HINUoVF8qRib1jYp
	wvV/lt8pwnmjjJd70paeWJuoGf9cCH1MkRgkADls422zE0QyjYTiuxb32efLQH9Efyn03cbdN6Y
	5dJwkdugc/fsZNgNTub6+oBF+rud2lN3SWuUf/CK4yuuyxZyBjArUuaE7zCPZbkCuplKx10xBfZ
	HwW3eNSMCwzALBGEU3ZmAPUhsiZFRFFAn6rXCMA9f3bbKPt81gYuLOIg0FVkbJpmbNiG0GR3rh/
	r++DeIouwVlaHKctrQwch/aR1ak6nkWcxw8jK/R7Sk51sIhFRT3r7E0hWYpjsGM5rNpn9xIfLqY
	56iZxlWj9PIlpIAXlM2ZXQurTJUnbQOEfHlDlGtKbK/3m9u8dv0cS03Bqk2M8viDfYb5QuXAYh3
	RqB2nknrVAPrWss38cY7+Rzt48MG4ttTmke9z1GqhTmZ6NNUYIKfvblWGSTx4Fyjf04XkA6toIN
	Zt6e5wepckkwKcMGqD0UI0jKZMzHTYkDWCIu4BmyTHf/BY23EUcNieUe0Kxf0DQ6+PKPLB+bsoy
	BJHvCLXNAWsL4q+JrgQ==
X-Received: by 2002:a05:6214:3f93:b0:921:7e67:bab8 with SMTP id 6a1803df08f44-9217e67dd01mr492182846d6.37.1796264557121;
        Wed, 02 Dec 2026 18:22:37 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fd18b2asm211195766d6.21.2026.12.02.18.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:22:36 -0800 (PST)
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
	Amit Prasad <amit@modal.com>
Subject: [PATCH v2 2/2] fsdax: iterate over short dax_direct_access() ranges
Date: Thu,  3 Dec 2026 02:21:39 +0000
Message-ID: <20261203022139.1022927-3-amit@modal.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203022139.1022927-1-amit@modal.com>
References: <20261203022139.1022927-1-amit@modal.com>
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

After the previous patch, unshare, copy-on-write writes and dedupe fail
with an error when their range crosses a point where the device ends a
mapped range. Handle such ranges iteratively in pieces instead.

Add dax_iomap_kaddr(), which maps a byte range of an iomap and returns
the number of bytes mapped. Use it in a new helper,
dax_iomap_copy_from(), which copies the copy-on-write source for
dax_iomap_copy_around() one mapped range at a time. In each step,
unshare and compare now handle only as many bytes as both the source and
the destination map; the iomap iterator continues with the rest.

Acked-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Amit Prasad <amit@modal.com>
---
 fs/dax.c | 101 +++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 75 insertions(+), 26 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 0bb029e6a1eb..6da37f952e6a 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1303,6 +1303,57 @@ static int dax_iomap_direct_access(const struct iomap *iomap, loff_t pos,
 	return rc;
 }
 
+/*
+ * Map @size bytes at @pos of @iomap at *@kaddr, under dax_read_lock().  Return
+ * how many of those bytes are mapped, which may be fewer than @size.
+ */
+static long dax_iomap_kaddr(const struct iomap *iomap, loff_t pos, size_t size,
+		void **kaddr)
+{
+	size_t off = offset_in_page(pos);
+	long nr = dax_direct_access(iomap->dax_dev, dax_iomap_pgoff(iomap, pos),
+			PHYS_PFN(ALIGN(off + size, PAGE_SIZE)), DAX_ACCESS,
+			kaddr, NULL);
+
+	if (nr < 0)
+		return nr;
+	*kaddr += off;
+	return min_t(size_t, PFN_PHYS(nr) - off, size);
+}
+
+/*
+ * Copy @len bytes at @pos of @srcmap to @dst.
+ *
+ * One dax_direct_access() call can map fewer bytes than asked for, because
+ * the device may end the range early.  So copy in as many steps as it takes to
+ * cover @len.
+ */
+static int dax_iomap_copy_from(const struct iomap *srcmap, loff_t pos,
+		void *dst, size_t len)
+{
+	int id = dax_read_lock();
+	int ret = 0;
+
+	while (len) {
+		void *saddr;
+		long n = dax_iomap_kaddr(srcmap, pos, len, &saddr);
+
+		if (n < 0) {
+			ret = dax_mem2blk_err(n);
+			break;
+		}
+		if (copy_mc_to_kernel(dst, saddr, n)) {
+			ret = -EIO;
+			break;
+		}
+		pos += n;
+		dst += n;
+		len -= n;
+	}
+	dax_read_unlock(id);
+	return ret;
+}
+
 /**
  * dax_iomap_copy_around - Prepare for an unaligned write to a shared/cow page
  * by copying the data before and after the range to be written.
@@ -1332,20 +1383,13 @@ static int dax_iomap_copy_around(loff_t pos, uint64_t length, size_t align_size,
 	/* zero the edges if srcmap is a HOLE or IOMAP_UNWRITTEN */
 	bool zero_edge = srcmap->flags & IOMAP_F_SHARED ||
 			 srcmap->type == IOMAP_UNWRITTEN;
-	void *saddr = NULL;
 	int ret = 0;
 
-	if (!zero_edge) {
-		ret = dax_iomap_direct_access(srcmap, pos, size, &saddr, NULL);
-		if (ret)
-			return dax_mem2blk_err(ret);
-	}
-
 	if (copy_all) {
 		if (zero_edge)
 			memset(daddr, 0, size);
 		else
-			ret = copy_mc_to_kernel(daddr, saddr, length);
+			ret = dax_iomap_copy_from(srcmap, pos, daddr, length);
 		goto out;
 	}
 
@@ -1354,9 +1398,10 @@ static int dax_iomap_copy_around(loff_t pos, uint64_t length, size_t align_size,
 		if (zero_edge)
 			memset(daddr, 0, head_off);
 		else {
-			ret = copy_mc_to_kernel(daddr, saddr, head_off);
+			ret = dax_iomap_copy_from(srcmap, pos - head_off, daddr,
+						  head_off);
 			if (ret)
-				return -EIO;
+				return ret;
 		}
 	}
 
@@ -1368,16 +1413,16 @@ static int dax_iomap_copy_around(loff_t pos, uint64_t length, size_t align_size,
 		if (zero_edge)
 			memset(daddr + tail_off, 0, tail_len);
 		else {
-			ret = copy_mc_to_kernel(daddr + tail_off,
-						saddr + tail_off, tail_len);
+			ret = dax_iomap_copy_from(srcmap, end, daddr + tail_off,
+						  tail_len);
 			if (ret)
-				return -EIO;
+				return ret;
 		}
 	}
 out:
 	if (zero_edge)
 		dax_flush(srcmap->dax_dev, daddr, size);
-	return ret ? -EIO : 0;
+	return ret;
 }
 
 /*
@@ -1443,6 +1488,7 @@ static int dax_unshare_iter(struct iomap_iter *iter)
 	u32 mod;
 	int id = 0;
 	s64 ret;
+	u64 len;
 	void *daddr = NULL, *saddr = NULL;
 
 	if (!iomap_want_unshare_iter(iter))
@@ -1468,21 +1514,25 @@ static int dax_unshare_iter(struct iomap_iter *iter)
 				      (copy_pos + copy_len - 1) >> PAGE_SHIFT);
 
 	id = dax_read_lock();
-	ret = dax_iomap_direct_access(iomap, copy_pos, copy_len, &daddr, NULL);
+	ret = dax_iomap_kaddr(iomap, copy_pos, copy_len, &daddr);
 	if (ret < 0)
 		goto out_unlock;
 
-	ret = dax_iomap_direct_access(srcmap, copy_pos, copy_len, &saddr, NULL);
+	/* Copy what both devices map; the iterator maps the rest. */
+	ret = dax_iomap_kaddr(srcmap, copy_pos, ret, &saddr);
 	if (ret < 0)
 		goto out_unlock;
 
-	if (copy_mc_to_kernel(daddr, saddr, copy_len) != 0)
+	len = ret;
+	if (copy_mc_to_kernel(daddr, saddr, len) != 0)
 		ret = -EIO;
 
 out_unlock:
 	dax_read_unlock(id);
 	if (ret < 0)
 		return dax_mem2blk_err(ret);
+	if (len < copy_len)
+		return iomap_iter_advance(iter, copy_pos + len - iter->pos);
 	return iomap_iter_advance_full(iter);
 }
 
@@ -2194,7 +2244,7 @@ static int dax_range_compare_iter(struct iomap_iter *it_src,
 	const struct iomap *dmap = &it_dest->iomap;
 	loff_t pos1 = it_src->pos, pos2 = it_dest->pos;
 	void *saddr, *daddr;
-	size_t size1, size2;
+	long n;
 	int id, ret;
 
 	len = min(len, min(smap->length, dmap->length));
@@ -2210,18 +2260,17 @@ static int dax_range_compare_iter(struct iomap_iter *it_src,
 	}
 
 	id = dax_read_lock();
-	size1 = ALIGN(len + offset_in_page(pos1), PAGE_SIZE);
-	ret = dax_iomap_direct_access(smap, pos1, size1, &saddr, NULL);
-	if (ret < 0)
+	n = dax_iomap_kaddr(smap, pos1, len, &saddr);
+	if (n < 0)
 		goto out_unlock;
 
-	size2 = ALIGN(len + offset_in_page(pos2), PAGE_SIZE);
-	ret = dax_iomap_direct_access(dmap, pos2, size2, &daddr, NULL);
-	if (ret < 0)
+	/* Compare what both devices map; the iterators map the rest. */
+	n = dax_iomap_kaddr(dmap, pos2, n, &daddr);
+	if (n < 0)
 		goto out_unlock;
 
-	*same = !memcmp(saddr + offset_in_page(pos1),
-			daddr + offset_in_page(pos2), len);
+	len = n;
+	*same = !memcmp(saddr, daddr, len);
 	if (!*same)
 		len = 0;
 	dax_read_unlock(id);
-- 
2.54.0

