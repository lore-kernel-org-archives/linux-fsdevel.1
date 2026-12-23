Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066312;
	b=FCdAw/1x6uEJ56mBUzZdVYSj5rXUKHz9yYEiR0XKbNVMCaaQqsr2zrd+56Kgp1imCrZ3
	 c1KwwwFkzZIEIsURGaX0KPL/v+e6LdXcQJ+vK2ccM1jqzU1pgIxlEjTEnecXJpYhzSoFM
	 GAgGOyoBupGETBJlU3ow+4oFTXPDvuR6IxzoSShEj51JMXWVbVWyLnvmUU6ahrH/mg3GX
	 cbofs70JhutdxHmXda5DLFWYvq/q1TkyVOAOBDhNWXLGwamdeKc7PbHjOBKFr5FMUODhI
	 DRKVqj5ovwVApuGw2C3wo8QYSdzZve85vMzpNXSVle3q8Nrtnk5eeGovm9dc6WlwgzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
	b=iwIa/4C8g+r1lv6ySm2dGTJloclEu/ftBbDbM8VM6W4hqIxrnvdhbG9mvVZ3iOBKsN6T
	 w6Rtz5Dije8VZVAxGxgT8uUwFWTroomvCxMWe7giryjSDN3AgvaWR9WuPYzVSrAbLmUQ1
	 0jRNfxYtfSC5XNG2YL+br+ErEawxeXV6RPVSdNoNiVTUhT3Ud4OH2pk5JmgSl3VHF+iKV
	 fMrRheyE5W7islwLA5jDfjEy0rpMfiBRfkdH5M/3EGFsM7Su6D1gMGsqjmKQFs6qtCbHo
	 gFUrvJJbiWdSbfpEfvHu4qbM+yMywMqtg7uu6Mg19bF51pYG5Bsxl+R36niU0fuiXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAPGEU8c;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B9C606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 22:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAPGEU8c
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94f7bb4890dso313143885a.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 14:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066311; x=1798671111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
        b=dAPGEU8cuXdNUnuJ41Wesv5T7+IvJegyAHAfwxKCdvWkZgL0rKvih3aR6jat6GdaQA
         wrBs6ZzTbBEm+OrZEBLPDe4c5AViio8/wuVxB+WNV2Y/S7AAbbSiQjf8U7kEaG8kQtVh
         vWyZL/fcP74s4RriX87AZiJXhsNnSvT1R/R8TVF0Bg2zMZz7/FfXQmV2e4XavUj4yWuk
         rT1gxuRtiigzrol4QzfK0MlOJl+Eot23mxap4Kr0+ytJ3apopIMhEJ8V7DdrK61ZB+KG
         i5GaJLveCLWxzV2AqQM1CY88iqwmE1MnEckIyVsyiN1cNYFd9G2tlM5ydtbSSJBHTAgc
         cUfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066311; x=1798671111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
        b=QLEGYYPL0ubhLCfSqEp7pLEvO/O5fkumdZG6zfuDS9rf5w9u6xjDth09IpC1UjFMb1
         4+890FWCehO36GH0J1VZwvzFKLf5+LCe6Sb0M7A4rS/aTwm2V/TIoGaugO3B4MPg80eK
         1xgbwZ9CB2mgAGfLrqMsrEnvf0iyzzv64Bi0hT+xCQlP37KwLEdsUtpHRf7iVBDQ/NM7
         myq9HRnpSdG1GZ8xIjveuu9m3zDSy9bw3ZNPSCUPisFKrSOIxnUK3AqAVunGenJSRAEh
         tkZ1M952LRx76ynjgTeL7y1xtIqDX6Z1ASWBgPVu+F5FI5LKLDHdlzr9xQnOVmzYRIo6
         suEA==
X-Forwarded-Encrypted: i=1; AL+hErHNnzEpb+kO1KGLttKkxBpI6DDCOS0jdsmNhHIIJrTQkGi4L7D0X9si5B1L/mbUCqkEFuTREEFNAnnEVP8M@vger.kernel.org
X-Gm-Message-State: AB4q+uFjKFLnlNqP3KKzgDy8s1nhsEmb9oXuOe1xq7EwbKxuX3+ZzTzU
	cVSSHrsOdXA0wpAXNL8pyE9lV7Z5yx9ZL/Y7n4is85QmCeWbKynTYc8w
X-Gm-Gg: AZFdTZdJYvjuDMCUNufMtVAw8Fpy/xj9L3yoq5Zu20i5/DzfEhsFNhsWs1Ja+RsFcWC
	b8ejDsYDpgnbeUFikyp2/hkDT03pUiNXFgTdtCIr1zGfEyWZYpPZ72+ZNCQTSZoZG2v3PTsDlwI
	/yiCxgIHvQbeqEon+OGbK6XNKXbiQaTjnZZkJTKDoF9gZVnsxxT6GaayVtyWy0OcZ3yKhwWNx76
	xzLdGpUZCGsfzcnw22iv2BsC7Yq2KqhqMv0uqOeLIzhbiFY4FQfSlhSUokLY1IGrnKT+kYVhzD8
	rIMaHa+SCu0h5vRS7sbvPj1jQEIEhzWlM0cU8C0E0VtvB6yI2AIskBeSfVZ66gMSLlWiYEIFTdA
	2DS4Nc07sYcnHAyl/jeLJpdyTWW25FCPDm+rV1oZ2kPGAKL5vC7ZWNeI81GCT1rdRneSSaJsQC4
	36tl5hxeWGBPWckvy6i2bMKt0/IGOWcefkCQbtK3kG2ApJ4urmIVWWdK6KId74SkvkM1MM3ZCqZ
	FQpSAAtjQi30Nabf8F2gjejbP4JL7Wt97/LSNFk/rj0yU7I7Df5xjIUS2hpQ9AcuOr0cnYcFYoU
	UQY9C0w05vcFgKokKF4EU5GiL1I/N8CjIYCIlMhhdPl9ZRo8ESen1JArI0allCpmiF3QHtIJs17
	03ZynO1g7T56yUyk0eVyO3K5LOcmcm+ZZMgK0pmtrR5fnnQT0
X-Received: by 2002:a05:620a:44c7:b0:953:2649:e4b9 with SMTP id af79cd13be357-95627c1e89cmr1333727385a.10.1798066310964;
        Wed, 23 Dec 2026 14:51:50 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cffasm1184391485a.8.2026.12.23.14.51.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:50 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 10/10] fs: fix 32-bit truncation of directory page count
Date: Thu, 24 Dec 2026 01:51:21 +0300
Message-ID: <20261223225121.304-11-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

dir_pages() computes the number of pages in a directory as:

    return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
                           PAGE_SHIFT;

The cast to unsigned long is applied before the shift.  On 32-bit
kernels this truncates inode->i_size + PAGE_SIZE - 1 to 32 bits, so a
directory whose size exceeds 4 GiB - PAGE_SIZE reports a small wrong page
count.  On filesystems supporting large directories this can cause readdir
and lookup loops to terminate prematurely (UFS2 and nilfs2 support 64-bit
directory sizes and s_maxbytes above 4 GiB).  The preceding patches fix
the 32-bit page-index-to-byte arithmetic in ufs_last_byte(),
ufs_readdir(), nilfs_last_byte(), ext2_last_byte(), ext2_readdir() and
qnx6 last_entry()/qnx6_readdir(), make minix use a 64-bit readdir
position, and reject directory growth past the on-disk or s_maxbytes
limits in ext2, ufs, nilfs2 and minix, so that those paths are correct end
to end when dir_pages() starts returning the real page count.  The fixes
in the preceding patches are prerequisites for this change.

Use DIV_ROUND_UP_POW2() on one i_size_read() snapshot so the arithmetic
is 64-bit and overflow-safe, the numerator is evaluated only once, and
32-bit SMP does not see a torn i_size load.  Return zero for a
non-positive size so a corrupt negative directory size cannot turn into
a huge page count.  Include <linux/math.h> directly for
DIV_ROUND_UP_POW2().

Do not send this patch to stable on its own: the arithmetic fixes and
growth limits in the preceding patches are prerequisites, and the four
growth-limit patches intentionally carry no stable tag.  Queue a
coordinated backport of the series after it lands.

Fixes: b57c2cb9ea1a ("pagemap.h: move dir_pages() over there")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/pagemap.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index e180e6ef21dc..57a783b2519c 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -8,6 +8,7 @@
 #include <linux/mm.h>
 #include <linux/fs.h>
 #include <linux/list.h>
+#include <linux/math.h>
 #include <linux/highmem.h>
 #include <linux/compiler.h>
 #include <linux/uaccess.h>
@@ -1580,8 +1581,11 @@ static inline size_t readahead_batch_length(const struct readahead_control *rac)
 
 static inline unsigned long dir_pages(const struct inode *inode)
 {
-	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
-			       PAGE_SHIFT;
+	loff_t size = i_size_read(inode);
+
+	if (size <= 0)
+		return 0;
+	return (unsigned long)DIV_ROUND_UP_POW2(size, PAGE_SIZE);
 }
 
 /**
-- 
2.43.0

