Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617410;
	b=GfMQjN5NQ5+cCnQ6Xy5c4E2WWCzecTN4FhbmlxjSIru5PcPYtc1RGn7ZTX7lkwRBn40q
	 /ciuTlMT+W+Z2uG7gGdbXi/9WYW2yOZjFpv8XmfebNIBdY2JsJD4FnKmCS/IfpD5VOD9e
	 op6vRqmaN37pO34QixMrvAqxV/trT5PtMy4ltSgUQUPsVGJYFzLN/PfYLGpjOD49JK4In
	 gdgmIdUwgTjyd+gf0vXUXfFMnJJIlhzjWtRoQh1agmj8joPdkl9EdLwUba8ELA/zEZbTt
	 NhmXUuJzwjPvd5rqPKeI65FoBTFl0KCFmR0exMC+QYdM3k6X+pLuyXXaPs2yxYvun+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
	b=Fd8dj9ls0kxm6ZgCTRIjIZHK/lB333YSPzLy5KXlinbAecxqsAJkY797JLL2DjV8SItG
	 ubkNU3JiT8mYVf++xN5EA7FN0tXzpztkydWPygY+sP6nLkPjs48TEDy2MUX85GxXRO5sO
	 w6Ny24PCpd2b78OQQJtTj5ntxG3GOvQMrVi7Jd1LzCCLwAIbPOJJHfVfV62if186YOxBf
	 W9Zgn7insoxW4w5Bh2fjJ2WhlcwUua9zyS3YQhau2lnmOr0X7rviWhIBj/OEdQdiSqDx8
	 ku9WhLwb2zLCL6KyycCZn7MjWyKnBWyoBvNgpTQUgwKISeihQx2R5/EvBjlSqlr4Gkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1y3LrQn;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C412B606A333
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 18:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C412B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1y3LrQn
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94b0361b7cfso215290685a.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617409; x=1798222209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
        b=H1y3LrQnB1CAFATIkiqhohgSRFH7aQTx0W9AO78uRZVQ3NUNRmPd0rYAX+aG3hVe7R
         Ke+9CHiqtT0CF2sq8wrSWWO3MyVokr9w43KQ5ukjWn1BkRBQ+d58/g2pFqzKLppjQV11
         i0G8EVsZ3asyyc35vvVbubHWnaTmOnh9JM0d0DkDf2Hq7xpkZ7WfJgfgFYpmEzc1LEnP
         CThNyczhbey839xS6070YiTGD1oB/gleo4rctI/wzuM8Z77bdmay/w3ARov9GEDq65+7
         ADyCVw7Zklxo1mu5kGibD/sqBqqDV6rSUNU0Y+DqVUo6VFZZ/U/7GoAmIA3Zq8NSMoTq
         eDrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617409; x=1798222209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
        b=VIHWyXuJte4oArDZf8bh/s02d8k2k8jkEE9+yXOkzoFBRKxYhqO1KAlHfUw/3PEooJ
         YMfYG0EId7aEW9r4r7gKqM/v2sjFNcK90/eq/x3OmIkNp5IpBPi85wM+LzBW1HXnlslR
         cG2YA92x/Z3AF7DYNs/QX4zpsIy7RHufKJ/bxUOXrFUsYGvSZZzzW23iLvgOn4Ow421k
         7i5DOUeFKovQvuiCw6sc0lP9hfVLtGs3inN4jD9nrLTwjWFMLIyQwhXPsBqNwfMg6MkK
         iRySohvMbr2qOH5agZifXoehsAzUVUpAUsEkH6v98nssSZHdOmdajtc4v8bWy8/aan+l
         6xRw==
X-Forwarded-Encrypted: i=1; AL+hErGG3QoXuOwJsMLk+1BtE6uT37WozZM4a4x6E0InN5G+nRQyZJfBTDpOWYGld90CuQ61lX62p/RwSOz9LSoW@vger.kernel.org
X-Gm-Message-State: AB4q+uHgbpRp1M3dwj9m5oYxPqkaCUjFbz4uL0E30oxIXRcyjdcculyZ
	kev5mpq4qgpj4EHg2kV4JN2ds5RUzDMoFtBQNVRknau+CTwKy8NG1qv+
X-Gm-Gg: AZFdTZe6NRVVnTSp+puUm5d+OMtGXFavvdKC4BmPv76J5TZuk4EbxtJDX2iNnhJ+sds
	GMfTlvb17Qrp7gaPNSBzR3/sVGe0oAGfRwboRQ3/n7DokRNeobFbgKU0aYMDDDdm6+RD6M0N2/t
	ZJExK8ulKE/8/xMzE+MJtcRZGybLqrxvdlgfuDAU9l6aord50fE7FgyTeblJH0RR3Gvsb84yc6t
	/qnBjFHDiUed2dTTgAZPzMTp5B9trytLxLNpOKz4fSOx+bbX1l/aDoyJIJwMrEEqCYUDQkPQMnd
	Sko6fF8oTQucNyn9kVoNsgLC04UNt0XfrBf5XzIuJQPm08+wHZRcpADRtU0mrl7V1gXkN70jw4Y
	ROdXvhnR19wSfbG0Psvo2HTpcHyKPqNXBB2LioIsW5T5a9GQaIt0saK/UMmzSNadE6uwXzRBNf3
	U1FLf8dRuLw8E+DpGLj+qdT7ZuN8xDfPCALz7S7NFIPxWKWUmctQw3JlvNo1G5gWAN1XtVqAigb
	z6aNZ97AMFtxMo0X1n7wjSXX0YQ4rwusElHkWqMVZFB/5hksKD5LI9KXuYWb+nuk0oo5YdOFVY9
	1LO+S3BNBf9q5zXuEN+12UMNEtuqr1YYNVGJM5X359ZiWZjn5jSwFp4ekVoXLIl4xGkT4tMH+m7
	vxOEWuWQxK8Hl01LfKcNR1d2KJg==
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr847511785a.51.1797617408730;
        Fri, 18 Dec 2026 10:10:08 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa986sm76541246d6.18.2026.12.18.10.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:08 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 6/6] fs: fix 32-bit truncation of directory page count
Date: Fri, 18 Dec 2026 21:09:46 +0300
Message-ID: <20261218180946.77-7-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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
qnx6 last_entry()/qnx6_readdir(), and prevent ext2 directory growth past
its 32-bit on-disk size, so that those paths are correct end to end when
dir_pages() starts returning the real page count.  Keep the patches
together for stable backports so that this patch never exposes those
shifts.

At the 32-bit MAX_LFS_FILESIZE limit, the rounded page count still fits
in unsigned long.

Perform the arithmetic and shift in 64 bits before converting the result
to unsigned long.

Fixes: b57c2cb9ea1a ("pagemap.h: move dir_pages() over there")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/pagemap.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a37367..76e826cfcbe4 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -1632,8 +1632,8 @@ static inline size_t readahead_batch_length(const struct readahead_control *rac)
 
 static inline unsigned long dir_pages(const struct inode *inode)
 {
-	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
-			       PAGE_SHIFT;
+	return (unsigned long)(((u64)inode->i_size + PAGE_SIZE - 1) >>
+			       PAGE_SHIFT);
 }
 
 /**
-- 
2.43.0

