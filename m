Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235379;
	b=J8C6vChSEg0X+/rHXH2nd1ZkV7JxIY7Nq4b9qmOANa8VmWZf8Pmvkeer/p/6Y7aWZ+tZ
	 8yadOpMOUbQ+7OD3WDsmP3ALLnzOeXHNHQsOSDJ3d/5pGeOikth2XWFXtlwSslJQ7FH+Y
	 kQHHzHPZyU0qpWJJM7FDHcH6oeZvmL0Ola2p0EN9sqYG6Oes9F5NXWtdfYKqQz3M08eMg
	 ibvGZnmSMLegBC83+aOkXpd24bxraRbDm5m8UgHIH1ekH3eP1kMEW86XqvmglgwzejmEy
	 QkZU7IdILAcnJXEfp/lPzQ/qeXcXSNv6BgMWNrUE6Yfm/uRT88KMHIvbWHyRACLNdhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ADXCB8bJMj7OprhpcTtyhMpP6fdydVlQNlDUu8J9/7w=;
	b=Mu7SCj0/RytOlMz3MWZp4DV0ox/7+dTlBUCBiGAgA1USMWksNubKziimncVig3/Dzlmn
	 uMkt90nDJXzKy57qU2wydXwcgUJljzn69wVERf5Hkbsi/OeYekSyZOcUCFw41jhf4Ahe6
	 XHUwW2ZgpuaFclTAUihGU4sibJ1La0e/xGuAhd158qYxsVlMiDI9CXeedt8TJZfDoRP7p
	 +902iPMpYbYtNla4l7R9krAgGtdNXcY5HDKehfch+tsiV44hRUhO44dVsxovkjgj17IWW
	 Fw1ro+uG7KzsjTaYd0dvOZJeeT+e/DIILeVpYlk62HEcd0WbSfAJ+tuCXE9eQSacVCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=P50zSzL3;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4094606A323
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 21:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4094606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=P50zSzL3
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9266fa1334fso796316d6.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 13:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1798235378; x=1798840178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ADXCB8bJMj7OprhpcTtyhMpP6fdydVlQNlDUu8J9/7w=;
        b=P50zSzL3Zsx+wjvs+jticpnApdeCxgurA9noLVEgDvg5yml7tvSaeeRf4FAK8ojH0/
         dDim4/eA1g4bMWGJimYqpyFN+fNuELO5+cuI+JZ3SoOlu94qoyXgLivrMwAcu9Doa4gX
         NjQ1pEX11RAFDybE9BYAvMf45/QysnQZh9Mt7xouML48esUtgciDnmae1Jn1N5gRFL8A
         vjnaEZUImWz9oLdkek00wmtKaJqYZtgrSyIU8m3H1stBFeN4K5UaDzolJ6+3Gbb2abT0
         ZotxX7KHH5Tny3Ony8wW0ho+x/qmKUfk0YwO8WG4ATFrP0HxZdd4xf1aNjEfBz8vpCvv
         x3yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235378; x=1798840178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ADXCB8bJMj7OprhpcTtyhMpP6fdydVlQNlDUu8J9/7w=;
        b=Gds+yYEDG5Y61uuYlz0IFp/7Ql1lh4Stx/zK3/GWagermY5NCqL0lq04QGRimJaDfj
         Dbrgd0YjV78lnW3GdUl1tmBhN+sLKvFrkoUOfaiHMNQ2Ke0nmHHePRZEfKa6uPUALJO0
         e+QzGeo8jPWw5c/tBXHex5b0HcM9ddM3l5owU5ApxvyhcyYpq+rivlfD2j/y6OYHE3PK
         dfzJEgjhzdBliYD50p5WaCSCX7YvibJ43Blw+dqPi+UM7B+kcSJFru8cPa/fsIeZKhm4
         IrUr4Ko/Vn2sxKBeueVTWvyLgbiXTbq8Bh2rNhA26Sar8W5VpgUDcpRSb+5YwJlUwdFP
         Ei0A==
X-Forwarded-Encrypted: i=1; AL+hErH5uOQaZm9Xa5Sug5ahQU5a2s4C66Gabmss1xk02qfMC+/ujiecfxAupWS0N056CIBNqPJpeB4jxACihSPS@vger.kernel.org
X-Gm-Message-State: AB4q+uGTKwYbWA8XNPpUDWZj1bMKI0i2xHDSaP83oGNH9VLR5vBFbhcz
	EPVYiIKnkHHrVuAyCpI9yJ7QbvYm3ocPewwjzfVSkvvEqkUyfbjK9sBnGIxZHkDFDFA=
X-Gm-Gg: AZFdTZfagjlDInfpq6NApWpJi1llN2vofSM1FiZxAIEl13GfmFTKlDqP4g0jPdnhZr3
	vZcdlceZfy+axR6ZXhjzXNhXuhzkCM16gFydQGYUGA9ImyDO8NipTlPBEWWpsz52uhhJHbeVQRY
	Z4ZLgcKLaJ/27gz5TmCubuynZbRsNILBAS8o+mky2rOHk1VjUe6WaKUUqWeE6NovVovIZgktftm
	UzDg2sd/VT8b+o93ilhM0WDxe6uwaUKMWgdXe0dRIMWfxcHkddWRFnPEMmy/1D+H5wU5+HGJoK0
	HqhhR8Ti26rbl9PsODq/zpawudVSG1H02kwf3aW2lhn0X7q4Eu2eRrB2EXicWZgwpWaHcVoD53T
	8GsD4IscS5ZBdrZ57c54x12CVCKbytWXzju6TGwOqmRTb4Oeu7PrLFX+nmjm5XiRGwLx3kf6vud
	yLWZcLCvEQv79UJsyl5X1OA+hksjjPBBvVFA25QLKQWQA/c5MEl/qFVFcjmWGbFwRvaAmPX2nbY
	R0ESo1Q/CMFXrcPUK00wX9B9xCwABoORQLXPRFstfZrqFRQqmbaj2jUW0AZAUazaQYsaX+vrAob
	RmhfXzz1/nya7kBHNP7ILAe7Pt5EdAiAcTdOZw+mYGDZ7vkW61ZRK2F/WJVPqzgrAfF3Gf66qrX
	6aL2M2UYi7QmhvsJkWKgJ8HpQdQPo5cNhnTXgEUk=
X-Received: by 2002:a05:6214:590f:b0:923:c864:7dce with SMTP id 6a1803df08f44-9249fc6840cmr231649526d6.17.1798235377750;
        Fri, 25 Dec 2026 13:49:37 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264d17a024sm92901536d6.34.2026.12.25.13.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:49:37 -0800 (PST)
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
Subject: [PATCH v3 2/2] fsdax: iterate over short dax_direct_access() ranges
Date: Fri, 25 Dec 2026 21:49:06 +0000
Message-ID: <20261225214906.860966-3-amit@modal.com>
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
index cd8c2969d9db..aaa7caa581d7 100644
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
 
@@ -2197,7 +2247,7 @@ static int dax_range_compare_iter(struct iomap_iter *it_src,
 	const struct iomap *dmap = &it_dest->iomap;
 	loff_t pos1 = it_src->pos, pos2 = it_dest->pos;
 	void *saddr, *daddr;
-	size_t size1, size2;
+	long n;
 	int id, ret;
 
 	len = min(len, min(smap->length, dmap->length));
@@ -2213,18 +2263,17 @@ static int dax_range_compare_iter(struct iomap_iter *it_src,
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

