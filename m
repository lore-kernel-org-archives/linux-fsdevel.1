Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066290;
	b=GD0rBPb1b7jO+ZwBL9Gec7DM/IEHY0LoXV9K4W4u9fFt5aum5qeGVxlrkZuO0o9GfI8v
	 o/ggHqAtBXZIufWYBnDXu81rxYL5go9EryTlqnTQnhSfYoP5raSh3YjaiI/0M0AWwbLdJ
	 D9WOlkEyD0COHOOACKyXDMZpd8vWAXVVNvzmIILzNRT6jla/g86rA6EstN6uC3ebT3SFf
	 lFG6/o5SQpkHpl3RNOXXL8g5tW++wepDVRsz1N6lToYLPtiyKe/LwtERfGLFgUvQV591h
	 0Z46Hva4mROcOZuvdRPQwkhU4OM/w8KJmKHPCf2PU8M0AjZR7EwP4TXBMgT6bvxX0cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
	b=qzVzIXhhRZ7/rwSw1yODl40Cvk7u3CenUAISH2aA4FNHz697Km5DmjA5xjJk5q2bRrb/
	 ncaTYrkNg31wyrVQp2y5n81HEB1qxezubJQ3+QO4AeqWSYlhA6rOajWnHDeaxUuUGdCeY
	 Xn1o5k/KBPnHmVs73WKzSm01UkxrKdUvJJI7G1OcsZVjTt+jo5IAVCD9wQ1Q6MA5agGgw
	 BZKyYLcb7jZL6vKiTmaYkLSkl280JWIJKjEyfR8XDC0Zu1q0EicsKCfi0cIFMXU5k/Kmr
	 FcpBVsZ/9uHnI6nxfGy6Emn7LjQWHC8xBuuNbqIp48KgnFbMXyakTbtvX0Df0q/WI2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GASEm0Yt;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970E8606A681
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 22:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 970E8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GASEm0Yt
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-95460a4e78cso250637185a.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 14:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066289; x=1798671089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
        b=GASEm0YtYgADdy+GKiGOg3kJ4EW2LWxZQS8WU9ed4VotQaHsJj6Fq9g7LKhLLq+f19
         1eyPYiCC6G9Pr7E96OwTiPhJw0AYJGjzVQsvSwGpVZLYnIQflfOVzlrYMRvzWktNQU4/
         WFM+krkTmBd2FxF1gL4Ukb2iAcgjUgD36qy/Fpt2L6hgLZlN5+yr2+bHaD2VD7z7n7dH
         EiRAaon75HYbOELUorE8q/14Fpu7qrP5/coSNDgclzm3ugABzWQhjSU4bwxknsDzZ7qr
         tgCsvccbsy6/CtQJkNLHiH0Vv1L/k+a1E0K9Rryxk1WYgXd72yqgUdzv8wPbqHxFXjCB
         OvJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066289; x=1798671089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q6GE/wBw4Vv4vBY53rnE4W3bKpu3YrhZyBxEDrDMBbg=;
        b=zwZEMiSG0JwiwJLcDRw4Y5T4RGmJ4W/lyxqLEOp5fWZ3cnxFPyAWnp8Z50NyJZDO+o
         xE8E5e5b8t0/9koeKLBmhERqtGVjBv6RJrnnOZjI2gfoZZ2ZmSt1kc15b0Jv4CloU1e1
         hgjU/74/4cKBSS4kzgu1q/LrRI2QUMFCipXYpT/OBWLFGIpOCz8vHuwmgUQvhPNuD9vS
         BrmUMWIyw/cak4cDJSrDAjjhZnJcsY8MloqYZ9d2NdQjaxjvgId+AZ996QQkqlkW2JIz
         TqyHS6q3cBjrrVKrvlKAfmpOblo2D+57vV6PSH8K0mEbvZlOUrExDpuHKcwAQ2xRYMa6
         LM9w==
X-Forwarded-Encrypted: i=1; AL+hErEvhC3y++F73RGY/JHwDs9zAD/U9eH/J/mnRiwWGfO5g8QsuCVYXqfd2EcqGov+JeSL9CNHH1KyT8gScB+j@vger.kernel.org
X-Gm-Message-State: AB4q+uFWbiW2uCu7A/hAhS1aodaZhM36b02T1NGkzw+xgQkplnGSrtMI
	M0E/fT1I0QwBdeHxLBT1aa/b7CgZ+r1Hcfz/3jj//99G3hhtNn5BxnC0
X-Gm-Gg: AZFdTZexWFDPC0VB4zJJn1c/LSrOc/UCPWV4NscoJyctEj7bhGjWsGOqFpQgJtUpBzy
	GhofEBWwCe0JvmyLC9mSyBYq9PBY/I2dRiaU3qk/dzrEnWlTdRyTZmgKcjQpG5JyMBFdzAm6x8r
	ql5n82YPJ8+gua26wS9GXG5yYFMzWmpQ91Fw/FMThAS9vvdQR/gFXYfr18z/fyEmLvxDLvS1lRq
	Qqq7cvpGg0ra+6YC9UtfWUTu5Gh1qxjm/rFkDaZstPu+NgGs7Or2Mf35Zrz0F8wSmPu3FjY0wMR
	mCO+qoS/qbM+gdDZaPSOuSx+D9ZQ1UPZpJk5lKWGl346ylk2bEEIuvNa4KI0cyyIJe+z01r8jmE
	WRAobVYD9joGXqKMUax1YK7+0oesjgImHdPewqAMgbp6B+g8AlemObJpSWJ42ohmIkpf/EFl2W4
	cg+GPTzla1vueW7gy8VIWoEixZvWi56mHwrKEOkSx5CZotTZqxH5aZ1xKqj7oDpbgSjraYKH+D9
	QBObsRJFs4x+xuZhv5d+ipPR997pz7+SPj0d01TIJ+lCZwPYEUTv2W1waQ6th2FVgaOrVwnYnrj
	RfHtRatmUF8H8bQvZlRQeCP+DxUczZYFPpvcNFXopShpcY/ZJ7Ck2Lb3SBUQs8UO/YQ1urqkvG0
	yogWpKl6akOAbaTxHf6P+Oz+epg==
X-Received: by 2002:a05:620a:4542:b0:939:5cd5:e243 with SMTP id af79cd13be357-95627842368mr1263202285a.6.1798066289586;
        Wed, 23 Dec 2026 14:51:29 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95246e95293sm1132335185a.12.2026.12.23.14.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:29 -0800 (PST)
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
Subject: [PATCH v2 02/10] ufs: reject directory growth beyond max file size
Date: Thu, 24 Dec 2026 01:51:13 +0300
Message-ID: <20261223225121.304-3-ndokutovich@gmail.com>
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

ufs_add_link() appends a new chunk at dir_end without checking
s_maxbytes.  With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-bit
kernels dir_pages() returns ULONG_MAX, so the "for (n = 0; n <= npages;
n++)" loop can reach the page at EOF (n == npages) and append a chunk
there.  That extends i_size past the limit; on the next call dir_pages()
wraps to 0, so the grown directory is treated as empty.

Refuse to append a chunk when it would make the directory exceed
s_maxbytes and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ufs/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index f23e607a3b2c..0d73fa9d3415 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -343,6 +343,10 @@ int ufs_add_link(struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > dir->i_sb->s_maxbytes - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

