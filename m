Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264557;
	b=j0R393BV/mhYPHinr888+siPIZ+8Lvuuw+ozpFx7bwKnESCqqvVep78BkQKKFz2qJ2UU
	 CxsHq5LeoA4d/If5ISITaZvgOHuKY8f0y02wpkiXwzN/PlG7hMRXqkovZlZ0rDerD1oGe
	 ZyQ3ZLzCGNL5cJngNteCop8ZsDFGJhEO0jn3eIpPGdXMTTghi4ws/Pc6nqLCyDblROuGL
	 8Sv2UirTUuKTakEV2dGIbe4TxioqPbEvUshHAyYjA+AftyRLwYW/Jojr9uZJYuvwibonJ
	 VlTazXpQPMkNpIjkhJp2JrotpmRSwyy6+ZwJ6FVRjWzMrxWESh25j5E8lioBanC6klw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nf9B5rCzKwz3WUSOD7YGwv5Qsox3KwOQb7Qhe6YzPNs=;
	b=V+x1uks9/LxzTzINBsgrZCjVkYwQ9KqwVN4e7KbEIdi9jqTb5DgeiXywuoFZNdzaBVsD
	 Q54JMh9uSgYUaO9Br1I6wlCQJmlni7Simmb9p0/H6KJL8oOvM0M7dssFHGGAwmDJ0/K+t
	 +82GIncvw14VUjcx/Gtwr/VSD1Vcj1K1Gcf5M5Ey+vADOgtTfGx0XcHLsI1cwe/mSAAUO
	 iYobfJFyGxEzBRjSa1kjnpTWYpVHaIwzq8z+0FXb51mWGdmbkMZAFApDFHfkezzq2zrRL
	 dap6zkE50gsQEsrCLbZVDn8OEp+KzRzQixcvlb9SPv3rnXlDu9JC8v+puMYepZwFqeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=LXhqHQvu;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C364606A335
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 02:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C364606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=LXhqHQvu
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921d44e2d41so1222096d6.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 02 Dec 2026 18:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796264556; x=1796869356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nf9B5rCzKwz3WUSOD7YGwv5Qsox3KwOQb7Qhe6YzPNs=;
        b=LXhqHQvuIev0kt1OKhZbKGIbrhgq+5+wzaWwrXvhx3vPGV9o4yqWz84Y/qE939agGN
         ZRlk/+2kSmlHixcmtwxMyhvnpLvUPktOV77c0RZVlBViWl7lBvh133C5OLCfGOba3Yy7
         5NqPJBjd4yTI5WUWk4wdtQbfc8nbEB+0SJ8lKo6+RF+eYS3XPwrQOvNamNQlv3EpFPBp
         gOFjJADQx1TA8iFyarGfNsUrVb4hLwBHO54URpc/EPVZoEkaNYdh4i8N0blVma7aMWgi
         eep1OE+BeLey6KVk9oOw2yBoynpyjpnSKbDOMnh2SztUpM15qT67xVZrH96QO/B4L9u+
         g+XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264556; x=1796869356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nf9B5rCzKwz3WUSOD7YGwv5Qsox3KwOQb7Qhe6YzPNs=;
        b=0IveGJBAri9zQO89GEscKfosH5Oy1pqKc9aV7fcBK2Z8gFJ6fGCEz9y3qzuNi/4BdY
         vNGmFU9kOYpHPkqSSVyVHpbk4+s2TYZr28DgZ66A+IG6nkaaXdc7JqqZoetcT0aR40vJ
         gKcwXjJleakNCfmKWycE4FeMf6UIu9zX9I77o0HeAGZ1ScL9sM0yDfIEO+Ou9TX+Z6G7
         +nlJRIf2gi3VwQt/6SynZgevXy9+jeXJBkGx23OsR5PBTZpzREzMFxPjrej0Hvz1J0eV
         HToQFLX2abAy8ck+qIVd8BFmaLGgEMcc8cxqvJwYqweI1vDqvH1/n/4bQ71P0XtvT576
         k8Eg==
X-Forwarded-Encrypted: i=1; AL+hErH1Feq5FgGKWT28wTQaxEzvRm51ZqdDLTeRWcNEIWfLyfce9SIgYQZANrUrS200UaUpX7UULtJyNj/yQXvc@vger.kernel.org
X-Gm-Message-State: APuU4Z88vAk6Hfjlu+5141pYcFQosn8NRyzKTCyk4Ti3uCvNWZcWQYnz
	trfj8xKnOqQsC02Vix69AmO/8Lz0KZmqiZHy8uT/BF2Z6iu9e1TFp4APvG4n/mQP2qI=
X-Gm-Gg: AZFdTZfTpv29IugNNUNfD0Ja2x/+8gS8LnDh2XfSJw40R0ByfpX3OEKyGEb1xayE+Oh
	m1+u2ArZz5KKo3Cp4bBeu0SzBKr0l4MJY1pEKgOq1d4SYzK83tMXtiqHXrHQxnFKXYj9xh9Htxn
	YHCj1PFGYyYMeqQT9C81sww+FvexzN3Q8vayC1vhnroSNl+7GGXknTN4LSKPSwrGyiBoP7Z0Nhf
	BpmPbgzQQMEUZoMP9+AjQviTxaWgpyp0YHbnGX6xw7iXwS9ti9hu7e4wH40XCbjG4/plTeMvDAr
	7sZMXWeIyNE3m6XOQ4eXbEK70wUU1a1qgTnL7uGrjYptLoYpn/kQKri4qnSM93uH9VOWg3qPjg0
	G7Fg0bi0KtEJM/8MrtbQHHVUa/tobAsvu1EnKDx3HiZGmji3zB30gDjyUEzu/OGstM4dmC30FVM
	19+sv6OdwIIDvjXpYgqcxVwae5sN06aJosEQ0/xMvbR/jKk/lR82Pr2EgrjC36Go9hT1JLZG+Ml
	3eA8CPkf0kSNpD9yl5hhHUEN9QSNd5Hta76fgvSAKYKlw4Fp7qz48CuAwHas0zmBWFqZ8UsG0qD
	EiBzhG7MWaa3a0iQu8eRH5DZ3M2swn+rKA5QVlcIk+vRiRtT7jn0Ln1bT+ImCWKy5nns4TFdtSO
	tlD5eRGTPTsOit4yTtA==
X-Received: by 2002:a05:6214:41a0:b0:921:b98f:7b7e with SMTP id 6a1803df08f44-921b98f7ba6mr162115816d6.36.1796264556259;
        Wed, 02 Dec 2026 18:22:36 -0800 (PST)
Received: from devbox-amit-63ec.ec2.internal (ec2-44-214-141-241.compute-1.amazonaws.com. [44.214.141.241])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fd18b2asm211195766d6.21.2026.12.02.18.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:22:35 -0800 (PST)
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
Subject: [PATCH v2 1/2] fsdax: check the mapped length for all dax_iomap_direct_access() callers
Date: Thu,  3 Dec 2026 02:21:38 +0000
Message-ID: <20261203022139.1022927-2-amit@modal.com>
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

A PMD-sized copy-on-write fault with a short source now fails with
SIGBUS instead of silently copying out-of-range data.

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

