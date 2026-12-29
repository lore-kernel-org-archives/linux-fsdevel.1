Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552751;
	b=f9GeLVs0Zps3BruVqNvfWBN2ZTy6DBR+zM0XWJ4ad2uvt1ZoKf7Gxw5bfjmFSkg9x9yg
	 Xx0dvKxttD3ZIwlomSl6o86dG7c2dy3/toK5tCBqsHGDQZpE3tLsXmJnTM9lYMu6oomd4
	 SE5KdCY4Tbx3I5IagJjTb0KkSzU3g+4OG9KSNDQiFudhGrYMg67bMa/7OPndXrsgJcl/s
	 Bd0ygwnWgpTj2VnpOp17a8mBlXYXERCG5PXom3P+k9wtWj240v+z0cEmMl0ekzRfedGvh
	 lJlQVr9LaplpuutvJYqOIY8rbFB5bToGfGaC3KteGM2MwIk71618iRHHscW1Js66+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DnpEJQYXjZEelYBdzOEqY5INyE+XZMxQ4ybP1+58ZHY=;
	b=hNLGDmEYEOT8XDw8jGNsVdGW4lDBOctrWzF3/QGwHxWAMoB0aiK/WphvuQDGADmw9zXw
	 pZyTjpGoIP90JwkVpKN1+b/iusn2evw8ahIgRJxl89WAA04N31FFj9UOlIzLWrBjP03M/
	 SPzkGUIl2AbD/k6wp64Ovu6xzn7QZlCcHCEUndBuhc2gcRUlzk6N/tTaLSdp6q+TQyHL4
	 lI7YYqnx5WcgYNusbUkXBdfRDLVEcYX/6P7dhx9PnEWxeAsSjqbLAs2ejdkoG6dSeZNd0
	 ZNQPbD1WezYPUBrhfGGkZwhrQpBO7fXdeQyBYz3eGW6MFfokhF8t9fOm8uH45eo5JqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvCvldiE;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E93606A31F
	for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 13:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E93606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lvCvldiE
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d387cb0a3so2512528eec.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 29 Dec 2026 05:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552750; x=1799157550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DnpEJQYXjZEelYBdzOEqY5INyE+XZMxQ4ybP1+58ZHY=;
        b=lvCvldiEzWas09IJM28mHhJ3/qlOLcpwZ6DW8yO7GMNU9JIDp+G1sH8/Fxa7ex+YaA
         iWSivUNVYTBK/Zmc8kJthtI9qlMdQ8OxkhZM0x6aLJ5N+zwMXnzPS8fNP85djLhYYfzp
         BNeWttXlM7WVvdLPyuTkPj3PtlgNSfGFboTa5+1OasVjXhUx2nlr5+XYjYlPeuS1jf31
         eLaGWuaH8EkhzWmu9xhL64j0gaT8Ay6YDdGnKpE2uDWJ9+hl9m96K3FQ7zA8YuE6hv/S
         JUSj0U5u/gFKvmRnhkQUM6kXdo9Zgs6IyuGY6urNHmool8C6r1JTbtI6Z37BF3XVbUWn
         jWnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552750; x=1799157550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DnpEJQYXjZEelYBdzOEqY5INyE+XZMxQ4ybP1+58ZHY=;
        b=F/a9XqHiYXDvD4cMkfx5A4WFIXyVqGb0y2u3d2SX4TZr36y4GnnjAnz8DoQwZ2ZSh0
         hQLcP4TAyclixONJIwaLanHOz5YwmkBeViOAq+fDJflWBpo704WLCtoMcTUnP5kOr6/s
         0Jd2DXJGymi7G+Mtn9i2zQDpcrkz8YYjGbTON4mgRSbB8kLFJHfN44FN6znaB7OYTI9M
         +r4MhjI2ruTdkLKbGU3+WXj8Oi4xyBr9EyQrLy+0xxxEEifZs7Z3KzwdWCk1e/GulFv7
         hOpRq54U4Q3aFUpRglEpjTIWEnxDttrZvJjQp5AKu3Y4Oo4qwltuYJYlIDx/QLmNBcF5
         b0HQ==
X-Forwarded-Encrypted: i=1; AL+hErGKDI18tbNW0Q2y/NupbPvHokWh0fc9UsFoZaPQbXrfoJ7ZavVOJMKdNPHw9iI7c4G76laDPVD5JmRJHGl1@vger.kernel.org
X-Gm-Message-State: AB4q+uEK7ejVnJvJQE/ZGbP/JoWjAa6VbZC7soWvgrEWJfE7wS/UWJ4U
	Ryy4T57HBJjnzAdF/6Pvkr9nbojXIBVXO0uWiBrrTAenurF3bnSUnHtx5NsTmM+FqTs=
X-Gm-Gg: AZFdTZdZf/Y5M+w7HawL1SF7gCvU39soI16Z2pO4WAYmpoKwtMyo1XCyeXOAciQOIHa
	B3Yy02gs4cQ50sF+jv8oqYt8X9HJrornkd01JSIw3BPFK6xoK+r/ty8MbkotdQGRTfKYQPrrs3C
	0y8R6RLWu50DOJSdgSwtFh9Y8MmdM9juGmCSUTh7UQ9UAUbaIBgzb0DPgP1t+QyIhLrjZVP90Nl
	IbTa/76kyaxDQ5tjl6q2w+YKDSEqjdoP3YQQqZHwE0RRlHbl6ZOfVw30FvMK+p8nDGNJVg0qVQI
	bCQBodyb2bNp21wetH2FN6vRTego7PL1w0+KIAT80MA00btxuyS4eJ+eSlCOaB0/eHBI8T1OkdV
	4AIKsRTk4G9SCFRHbRphskNN/fqjQGf3Op9Gx6TzrKkBcCCre1Nog68BYTUhkwm9Fze1429arXs
	MWSHEPPFhV93aR/Rw6kT4D4z1z2IDNrL0eJTgyGMkAmVx5SoGKwe34HmR/rLSzSaoGDEWRy3Kn9
	hFQc6+9oY8pJLZmUDaP7Pn6Ren//YIVEwWh17/PYnAR3nLIj5GgwP85Iz/A5VuIq+Agg+zz+fCQ
	Zi93IfsNEvmHg1g5LnC6shPdLzWI+DteKNzFAEY5nH20JG1hBVb56KptQFKV/u0W6xSDWiLDCz9
	WB043myMNIrEa4UVCzF3FfynLfwv+2oTiN4eIxJSdIpCiytGIjQ==
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr26825672eec.4.1798552749724;
        Tue, 29 Dec 2026 05:59:09 -0800 (PST)
Received: from DESKTOP-2E8F1OB ([2804:1830:101:301:1c3a:2bad:37d6:2b21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm75861044eec.3.2026.12.29.05.59.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:59:09 -0800 (PST)
From: Davy Felipe <davyfelipe34@gmail.com>
To: slava@dubeyko.com
Cc: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	akpm@linux-foundation.org,
	khoroshilov@ispras.ru,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] hfs: release allocated blocks when writing the cached extent fails
Date: Tue, 29 Dec 2026 10:59:01 -0300
Message-ID: <20261229135901.763-1-davyfelipe34@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

hfs_extend_file() reserves a clump in the volume bitmap before it knows
where the new extent will be recorded. On the insert_extent path, it
first writes back the cached extent record. If hfs_ext_write_extent()
fails there, the function returns without releasing the clump, which
stays marked as used and belongs to no file. Each further attempt to
extend the file leaks another clump.

Nothing refers to the new clump at this point, so clear its bitmap bits
before bailing out.

Tested on UML with a temporary hack forcing -EIO from the extent insert
path, using two interleaved files to fragment a 20 MB HFS image. Free
blocks after removing both files, starting from 40305:

  without this patch, with the forced error: 39969
  with this patch, with the forced error:    40297
  with this patch, without the forced error: 40305 (fsck.hfs reports OK)

The 8 blocks still missing with the forced error are leaked by a
separate problem in hfs_file_truncate(), which gives up when writing the
cached extent fails but still lowers alloc_blocks. This patch does not
address it.

Fixes: 9509f17851da ("hfs: add error checking for hfs_find_init()")
Signed-off-by: Davy Felipe <davyfelipe34@gmail.com>
---
Hi Slava, hi all,

I found this leak while going back over the error handling I changed in
"hfs: handle extent B-tree write errors". The leak predates that change (see the Fixes tag); 
my patch only lets more errors reach this path.

I only tested it with a forced error on UML, on top of mainline, not on
your tree and not with a real failing disk.

I plan to look at the hfs_file_truncate() leak next. Any feedback is
very welcome, and thank you for your time.

Davy

 fs/hfs/extent.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/hfs/extent.c b/fs/hfs/extent.c
index 03f8e974fda9..e39c4832b435 100644
--- a/fs/hfs/extent.c
+++ b/fs/hfs/extent.c
@@ -468,8 +468,10 @@ int hfs_extend_file(struct inode *inode)
 insert_extent:
 	hfs_dbg("insert new extent\n");
 	res = hfs_ext_write_extent(inode);
-	if (res)
+	if (res) {
+		hfs_clear_vbm_bits(sb, start, len);
 		goto out;
+	}
 
 	memset(HFS_I(inode)->cached_extents, 0, sizeof(hfs_extent_rec));
 	HFS_I(inode)->cached_extents[0].block = cpu_to_be16(start);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.43.0

