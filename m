Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147038;
	b=QxRpZ2UPRNo/FsVFovf7u0t+B3ly1cKW1TjrxO8v/8FBmpIf6T9beZX/G9NblShpoKUi
	 MlkIZYJ0MwA7fcJ4ZjZs5KSrJQ2hATrmsR+HcpTtlfmWSxD3IKnUuOYlYmOmJrSnXXyX+
	 EQA4BtBNKotr+FIXbKUhBmls/UxAZvSbZ1tJcZdS6d84tjSx4QGnrnyRFZtb3T6epjdLD
	 oXp8Zqo7dTr4T17aB/K1me04yjnt6TKflnOKqL3DrnNBj7YlnZOmiisyiY8sONqOoq1Zd
	 e8qnKhTZlpcWCoSE3CcmtTANL2mmZPoyMOSJQnni4T7uejReFO44sNuxM0xewRzmZWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q/2pQoeSXIThvDPDH+yH5+zdtb7GUfIhyna4xnXmd6Y=;
	b=rulB7ZrYqo1SSZ4vRZXaEB82Qgh+JIWYt/9BWmTvsnPJGO4IsmEeCm2in6H4BGCPzVf3
	 lclAWANfRzYjSWVQDPyC6zDvw9WBs0ErWRk+vqZS/EnUd1vD1j/zHlzBGMUopbHwWmb/j
	 ps5jOu2b5SBVkUuyixpn1ba2dIz4CEJPEi3i7bmmK9rVQDhfa+O0cV92tPJ/RD48dtICE
	 h0XUW+SoMPrXNwXeEqKWryIg7a49PlTT0m31MEOIYdq6hKn3Y52flh2YQcgCqW5h3YBYE
	 R9WXolWKEoG1zkJqV+blNd6OAI1PGsnLa8XBKlvaNyGN/sH86ynIgqJXX6eI8hVN81g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=HIAmZRba;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155A0606A688
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 17:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 155A0606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=HIAmZRba
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949dcf80821so842194585a.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 09:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796147037; x=1796751837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/2pQoeSXIThvDPDH+yH5+zdtb7GUfIhyna4xnXmd6Y=;
        b=HIAmZRbavCsRX7/bAiD+SGpgHK7tuCsbNEDkdBJKKwiB34/ftl1EfaC1z9Cb/zGmeb
         XcmvFUC2fGV9vEJ7WGhVFp9yM447gfqJBnT/pPJnKeMC1hgAMzuAyZf6d8h62wymjz3m
         HThe5YDNdOW7Ms+ntKu6U+Zp8cBrlS9LuqJJkwZg9RM5p+H94l+U44a+UlvlD5KKpEwa
         bArU5Rx3I6hIrLoG91kUItnlunjPAHG50kBzJkmsOb/bkbTik+oZYDFkhpKMVhbG9oj2
         SABKQD5tmX21XjwaCPW1yS5FhWp9jvCI1S+mudfEuqCWwLRJ/FUlH6eWkzXc+o1WNhS2
         EHTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147037; x=1796751837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/2pQoeSXIThvDPDH+yH5+zdtb7GUfIhyna4xnXmd6Y=;
        b=gDJubHYGgojNqvM9T3zDTX+tzO7UtAL5jXKTTZG1luCSa1PQ29XoUc2IXTSqFFECIZ
         O/zlGyRosgzj+Mlys3o58MawnySVxYd3Q7nL08wOjjit0hrVgIe6l4jpmEU25+n6IhKe
         irpdCjHpvqNup7SPOq29/zgDiTm7QRh/iL6aZdtME3Vt3vWp45oM++RzoCdvj4O9ReN9
         LgvJd4QrZTJvNCxiNMsGliGQPoe8AqO2lzYN4rrODpR1+8bFS61aGtJwbaA2+bBcIOiX
         mqwR1VaZ0+D2HUBpHDs/GKLNXYKHEELhDw0AYu5ghLYD1t/zBSOFA+tW5poTyZN4Elp7
         L9RA==
X-Forwarded-Encrypted: i=1; AL+hErGmYP4Zgv7VC6Es+/OD2DhdwdF+6Xx3GfI2Szo1eD8dEZ0n6wLCw+s2Mf6AgfrGbFg+1IwQYVxd9oHsA6ag@vger.kernel.org
X-Gm-Message-State: APuU4Z+ItZzPYmxKgXi3gUq6y8xKocFjGd9AEmd44oHz81KDUftG3jAd
	IJCbtFMzf1GJ0xx+iCu24HKTp2Qn7pTdFZ7a32g19HOWuOJtm11mY/PYVt7coNSgDLA=
X-Gm-Gg: AZFdTZevmyHFPBTIP9fzMUEvr0rgbMWqbAp0TJy7m8DCM8pQm0B8xab6+h3K+VJD905
	xah21tFfBlvz979OFPkB7DqTki2NwA1idnxFMLh/OgRdopp8yD11VEY3zaLASFFPpN5JIk3GSW1
	G9VHnmbIKVMEucjrbXjyIqFCNPNztOgVQz9wEz9OMLjc6wvp4tn0tQmfOF26wspvf8sYYgl8iUc
	FQTYKLY2O4JmYzTo7+s9S4VywrXajgImLKgLD5VN+qNEkBmDxSFPSJOB6/E7IVcAZsdz360KuIF
	rVgiCzcVETMDrEZldHgmTeHEw4KRJVovaUvgiP8oEgfVsV/68ay4YJiTdORV8SiPfdQ/0oTbKw4
	Rt4wi5ku/xBytVQEqDDd7iHyB9zTdjGKF/WoHWGYJ17wmepxqPlWqvBszKoTuAW22OssSbLEVCy
	aulV6+bs8o+sUFwyCbQWBf5ptoYCsqtYTafwA/gHkDqZb1KnnY4BxUGhimIWxroIoaibe/HDmj+
	KOmVNtdy8i+aXvPRCQ8pj/dQWe5BgE9mt3Np5x9Mh/HvQpAESpOTSuDw9+PVjYHotY69Lhv7OxE
	wsOPSKHYTZlDCfkKtJyS9/t2VEe90VxgPELmGSc7mI7o79UNvsviQ/ls3VdYGiqEiesUZ7kRa7g
	JOSOBem+bkDi73WdtLw==
X-Received: by 2002:a05:620a:460d:b0:93f:4d4e:ff6b with SMTP id af79cd13be357-949ba81a543mr6791660585a.12.1796147036948;
        Tue, 01 Dec 2026 09:43:56 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a017cfb46sm1840863585a.28.2026.12.01.09.43.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:43:56 -0800 (PST)
From: Amit Prasad <amit@modal.com>
To: djbw@kernel.org,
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
Subject: [PATCH 1/2] fsdax: check the mapped length for all dax_iomap_direct_access() callers
Date: Tue,  1 Dec 2026 17:43:23 +0000
Message-ID: <20261201174324.5991-2-amit@modal.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201174324.5991-1-amit@modal.com>
References: <20261201174324.5991-1-amit@modal.com>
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

Authored with the use of an AI coding assistant (Claude Opus 5.5).

Fixes: e28cd3e50f30 ("fsdax: output address in dax_iomap_pfn() and rename it")
Fixes: ff17b8df224b ("fsdax: introduce dax_iomap_cow_copy()")
Cc: stable@vger.kernel.org
Signed-off-by: Amit Prasad <amit@modal.com>
---
 fs/dax.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef..0bb029e6a1eb 100644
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
-- 
2.54.0

