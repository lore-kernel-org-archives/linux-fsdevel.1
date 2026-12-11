Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951223;
	b=fe4Yn8CQLq0L/mJB1Hk58y+SuR9rFymm+fzVZpU7jLwb1j6NF1kesLOI7Wk4Sr8jG4+3
	 q+CO2WtbG9RYy6TH98fHYPSOzo5ih+l1NVn0M1TSCW9lQm4ds2NKLvKSBUrgSnTHJIFem
	 LUBnplqVHp+mktNVmlHY9kS+MCzKS5lwxt1ZvUVAFlHxQR23k/BXZuSzEvK+4SfhtPe+O
	 y22KoFbYR2yWU6hSO0aLrF71zn3NvC+qEavYWg5IgBN3qmaU+oJl4F4f4DkVPwdYjYAW8
	 htLtq2Elq2L5XbgVz4SOSRNupaqhSFpHnn7kTHK1phoOqtMQ/MAxbuTSstH1q+TreOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FK2sruVdto8ESnPoAZs7Ilw+nw2gTYbX+SWE4MUcQhs=;
	b=0FmrQB1U1UuAUDzW/XQ7nlfi5ZwYK7XTbgV9zoXc8PcsLbsZHY22CiSOCxD0Bshxk0Jt
	 BJygS75igqR2LzT1elTmXADrfa7D9IOulTtUn7Ky2nJexoG3jcUBg60hKZAzx2cArdfpR
	 rg4JolyhNEusrptg6anbSPDrzldd6S1fbb0MGTOuLxZ5PLCIXzcd/0qRoqftRGUQ9rCYC
	 7Zeibg95zf4pph/OT7oUHK0U65a1xVEIRgSMkk3i/5EEXqYKvDWRwrDVr59QvVVVDTaAM
	 ZAVLHo63UCD25Np+x5oPf8MOPdeJJAIJ7J3ITg1TSlsM3XjfZSLPCTEjQiO4/u7MYKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C9ls7tfP;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998B8606A6A2
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 01:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998B8606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C9ls7tfP
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b10d24345dso3658857b3.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 17:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951222; x=1797556022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FK2sruVdto8ESnPoAZs7Ilw+nw2gTYbX+SWE4MUcQhs=;
        b=C9ls7tfPZeuIiJlji/rDm3+d0CHMaYtDlyNyoE1iG7Dz9m1Iu3WlaM98BYj72zi6Ei
         VZRNyHuKx2eZee3l/qjTRZhk/8EUkhwoQiYkwrSjMMUt3j/MRGybChda3S3pA0bmP0lT
         t90oO532Dj8XOlohmkmnCSCYnFdhzrbipbfNIvafpnrzFcwjTTzuR7VFGtsFMGLmO2/J
         pIhiF0cdqsr+ZWJzUvDuIdkFs4hYV/ylrlI6joKj1vU6FwkF8MIAOLm+wUyYyaTWsjlx
         /rlApOOgXmUOYsQkQ9igTKWWU8M9B5FrfWlJFma3Ln6KYMSIPEDqzUFEbwGKzuBwdx8S
         H5SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951222; x=1797556022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FK2sruVdto8ESnPoAZs7Ilw+nw2gTYbX+SWE4MUcQhs=;
        b=CHB1MDLtEbmwE6s/6HKpD2krV1jVGZPotPQDXv/+XGOHc2F/JQ1YCJoHZPFFacuvP4
         J084rJeEe6PRu46UBQrGQNDV8t6ZVY4yYS998bKokTU7eRRpMI9a0RcDYohmRHkKHW5J
         N876uc2QD8W8xvR3fiFxsF8F21Zr0CnERPtK1uh3ZisNFX2h2ix2lT7cVRm04dSBn7oE
         q4Qu2WQAvyjohGTPMz4/S5vnN9axXxKQo9iF6dpYFVA5Q8MaryBhH8vbRlCvrMx+KwOc
         di6meRBhsQ8WrF59UL+gJpncS/402yYnGJNMTwta5UvKLi52Tjrj9BgLxVhpE+GEfSYt
         3A5A==
X-Gm-Message-State: APuU4Z/P9zoEXPTQzT1mnDV2cSSfHYWza7dSwdbgxHHVGVruCrSCnLdL
	WCwnpfgtVdKMMcyo5iQgu/uu2bAZIaccL7J+QX4L3wkroX8rxnvCcBkxfuJV9kwpEK0=
X-Gm-Gg: AZFdTZe7I/LpZviapLv2u10ZYu618FYvdyqZFU0t8Ld8JcgdfoS5woqoTvIM8mNn2Dj
	IgD4A/ykXJUZItuM4+7jT4G/iMGR7F19Q1atO9AiN51hMGIyzyGsYRpX5b/BvN4IjUSn/fTm3Cr
	9PUNOfqidHP1P+G8SuVow76WdiM+lTWnUJjg/DXrtkQW3ioDy8WJzzYZNgbUPRffSDRy5c+PklW
	VQQmYBQNePaYABojF5qJs/HuiWXNHIuP6EdeN7IgqZVR1/ETbnJDQpe+l5v/64iEuTbEYJBIw+w
	ycG9GJqzkirbZ0QckZXtBhMB6oojfIHYkNiOM2pznJrkTLhR+MkdLd++jhUA+ml5maOlGpnxSww
	Wysf+APFcE2koRitFEExN3tOXxN1vCMOtYFEwkK07PcblCsiEr+xguxWn9Eiu58z8+5UtK2R7WB
	wwMQ9uT1HT5LK6gFuu0AiPpP3H37UOvj24Y/+38WOkfLKeC6+Zfzon3pQjw56RS9YLg1jmtihpR
	40hCBLdm3pPkYufOXr9jlLkaWNWxdwapg/724b5HttJP8HgE5eO69sO59/t+T8LfelT/1l0X2qy
	MGjEnjYjQey04xEtxXrPhB4Mh95+ayw6j4HR3W5FKs1K/Y8f7G9b57CvX5fARWN45Yz32l4Oro/
	474Jxy3wcPQriCkKAqW6L+mKmnlQ3e2Hw7H5gw7XHphxDHg4RADSoeJAUT9zwRGosC4zNXbs=
X-Received: by 2002:a05:690c:6e90:b0:8b3:73ae:f479 with SMTP id 00721157ae682-8b75eb581e1mr5837877b3.68.1796951221574;
        Thu, 10 Dec 2026 17:07:01 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.07.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:00 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH v6 10/11] hfs: return -EIO from hfs_map_extent() if no extent covers the block
Date: Thu, 10 Dec 2026 17:06:32 -0800
Message-ID: <20261211010633.502503-11-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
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

hfs_ext_find_block() walks one 3-entry extent record and returns
the number of contiguous allocation blocks starting at the requested
offset. If the offset lies beyond all entries of the record, it sets
*dblock to 0 and returns 0. hfs_map_extent() ignores this and
returns success, so the caller gets allocation block 0 as the mapping.

This can only happen on a corrupted volume, for example when the
extents overflow b-tree lacks a record for a range that is below
alloc_blocks, or when the found record does not cover the requested
block. hfs_get_block() then maps the file block to the first
allocation block of the volume. A read returns that data as file
data, and writeback of a dirty page of such a file overwrites it.

Return -EIO from hfs_map_extent() when hfs_ext_find_block() finds
no extent, for both the fork's first extents and the cached extent
record. The iomap conversion later in this series relies on this
too: __hfs_iomap_begin() derives the mapping length from max_blocks,
and a zero max_blocks would produce an invalid zero-length mapping
instead of an error.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfs/extent.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/hfs/extent.c b/fs/hfs/extent.c
index 6d8b9ac9a279..be99f4e27fde 100644
--- a/fs/hfs/extent.c
+++ b/fs/hfs/extent.c
@@ -86,7 +86,7 @@ u16 hfs_ext_find_block(struct hfs_extent *ext, u16 off, u16 *dblock)
 		}
 		off -= count;
 	}
-	/* panic? */
+	/* 'off' lies beyond this extent record; callers treat 0 as an error */
 	*dblock = 0;
 	return 0;
 }
@@ -378,6 +378,8 @@ int hfs_map_extent(struct inode *inode, u16 ablock, int create,
 	if (ablock < hip->first_blocks) {
 		*max_blocks = hfs_ext_find_block(hip->first_extents, ablock,
 						 dblock);
+		if (!*max_blocks)
+			return -EIO;
 		return 0;
 	}
 
@@ -392,6 +394,9 @@ int hfs_map_extent(struct inode *inode, u16 ablock, int create,
 					 dblock);
 	mutex_unlock(&hip->extents_lock);
 
+	if (!*max_blocks)
+		return -EIO;
+
 	return 0;
 }
 
-- 
2.53.0

