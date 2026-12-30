Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630713;
	b=KJ2b5uhh+W0ZIkTmaYIpHcJatbRqP/MqZfFpguLbAs9WKy8TNBl3W7vdqL8FfIUpfKn7
	 /UXGnE+cK79xBfp3mDgr2a6lYBxOPPnwoYcm+13/LyqMRvtnsFta/hEgPJuiXYMiTTID5
	 5o6Ol+W+M81A3D7JMOsIKbOFK+tkBlta6HHZhlaJW4v6yNU3HPGdzYo39GrrMrIvbJ4YL
	 6D9/Qy7XCrDX2NrRQJ/f7O8MDk4vyYQDCh+EjLa+TYrghdcxAhwsxe8rgWm4Ocu8b9J+Z
	 +QSZmsMOaKpqd+FdISHuxSuZcoSv66/fnDs9BNuuyU8QlnYaHhMBVadkXhGC3Lv/OjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E5bLD0XKp6lERI1R6IuRxuPvNY4swl207c5f9Y7+WJ4=;
	b=V2s1Q85lTO9+D12dxf/aesxznp0PWTZKcfONRsIg/FVJkorx6P7WMmty++4VnLOpZlop
	 LxOOouYVd5hWd7yu2ZqNQvSgeu2lmUeckuSKRphFCTsUsGAlQgd3/y6oADikfJad0dqKc
	 lc3GQ3c2ER1LPeEpi47Q+7vdB+TUWcsLwxWv30hD/k+rfOFZi8ixM+WJJKX9oetbFtohd
	 u12GTiPrtd11A5k2VgRAzVql2W/0iTyp+fJf5r26dTbEGPgj+ar8px24wMe+cDuR06YUZ
	 Ol2eckw7F/3MTVS9hWdHPTzdkhuWBnsQUoLV3avzKZBDinK9eiMR9Nn4IKhTTvBbk5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTCOBiz4;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1362606A682
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 11:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1362606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTCOBiz4
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so11601929eec.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 03:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630712; x=1799235512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5bLD0XKp6lERI1R6IuRxuPvNY4swl207c5f9Y7+WJ4=;
        b=fTCOBiz4c4SR/MgTidM4D2hnNkhUhsxaMvS6tZCM2UskGEKZHqFLkQ1fCc1vPGF8SC
         FNkuF2pmPrNRw8IjrDst5ismCG49Kk1QUAFTbTlIlRENbLwkHPTG885jmeyQu8ZYL8p9
         3R3iDQvLaa4Wwy605FS94ONyrVABAUB7NJXQMuM47rVqOe5uy9JKvNY1wZKNKrw9kO6q
         b8DIgmyhuVsr8UeD7xu2XKYKqDnga7n1XEqIL1nMXeG7Jyx6BLAKgnzrvwp27DDshEGW
         64nCp0UxVWE1EjZmstXya02VIthFmh+l02gXyDAfaDqRhiPMfR2FQkQm8S25VjzI0I6m
         Y+6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630712; x=1799235512;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5bLD0XKp6lERI1R6IuRxuPvNY4swl207c5f9Y7+WJ4=;
        b=PWibFD5khU3EqDQA3FIqXQZWhhNAQkUo7Xj3545NhwIAdWuCnAELugwQS6QB8XzOef
         v6XAiPLRQWwvCfnQ/WMwlG73k/miPWQyRTQeZlGKDXxlQweMDg/YgiM1034EWW24542u
         t+B5ilQXyGmXNgBCiIHLc1wZAt1HFoTfZ9Fcrwkg9QjEDqIqEeYicEdKHfjkjZeffgJi
         IG4jrHeE2v6OGaEZqq61ybFHPrl/sfcagzqrHWXokLBvrmPRxuHgYk2we5pDQUvPcJsY
         gs2jfDAOSVFhLGfsFSWhhovN7OWP1sj4pVaWoR7UQusDzzFffpr7FBDqOc0EdRobJ7Co
         CaZA==
X-Forwarded-Encrypted: i=1; AL+hErEnnnKJh+bwn9iRMecIQasNHPYakIGhJWtRDKajIi1uCLqoLPKa1EMygSBF8Ly94hC8LsCuTwYw6GadC9aN@vger.kernel.org
X-Gm-Message-State: AB4q+uEizTb5JP5J+io81kxC0U45SCuxW4rNN55+e2UZLDjJRqCUz8Dg
	E5uNhlVxx5yTsEbzW/BVypmx8xnLg9TV0qrXohb4AGYNRvtsQQX7+Yo7
X-Gm-Gg: AZFdTZe/QtoCupPSWBQF5AuI8/MObcFF5faawN64bHTToOgl1i6GUPokuv2kX1fYl1K
	e/BV+VBDEbWwoGYGpy0SlWjBxwpXt/AOQT2du0SQ88zDDcDOgjtG9AFfaWIVrWmw+jZKlsb4Tf1
	pOy6rmtCiB7dbNMredZ13ZceZ20WVBjc5QJES/9o+rc9y+y5ZEgIxxJ+X0cdOoJAHBcZ6W8LpCa
	QShmnlekUj8E0oSWZs70WpTqKIa09mv42wSa9DCsHr7tnsluKfsqgx7kITzwe42S0ct44GAMXlQ
	QxLxrCU3m370iqGILp5e222xGJ31HHpRDA57avJAd68MnZ8PQZpzi4Tb1CkRQyq9AtHo+0jsJBh
	hz+kTSPhxUvRwMyPw88nAXcPfl1pADTWDlZmcFJpP1rmH4WdqXZ/IinKD6+OLsyQK4GH7ZbZ5Ga
	ghOXVaK+nvwIkwNXWz58xQLRncxAjndhk8SSpqNakWKxi/GrTZF+gZ8BV5h8ZbSuJqQXQnG6HJL
	eo4BJhLdFWxhTj/abNVRgVfAaaNPCYmwfNn8NZtxFRqkKEzY9UGLN3zpzoAaWNtxRMH4e1B4n1o
	3VpPijgn2irWO1Ony3WwjCOC/zRg6UQc6Vin/pz9gS96OjN1I8iZiA6JsuJDJiw6lTBQG/ebS0s
	uRGE7xJZeE+oEiVgC5w0TRdEcgF92snWYJ8noa2MnTG2pUYOy+Q==
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr39596621eec.7.1798630711687;
        Wed, 30 Dec 2026 03:38:31 -0800 (PST)
Received: from DESKTOP-2E8F1OB ([2804:1830:101:301:a145:af4f:3d95:d6f8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm46843864eec.6.2026.12.30.03.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:38:31 -0800 (PST)
From: Davy Felipe <davyfelipe34@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] hfs: release allocated blocks when extending a file fails
Date: Wed, 30 Dec 2026 08:38:21 -0300
Message-ID: <20261230113823.200-1-davyfelipe34@gmail.com>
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
where the new extent will be recorded. Two error paths return without
releasing it, so the clump stays marked as used and belongs to no file,
and each further attempt to extend the file leaks another one:

 - hfs_add_extent() returns -EIO when the offset does not match the end
   of any extent in the record. Only -ENOSPC is handled, so both callers
   fall through to "out" with the clump still allocated. This can happen
   on a corrupted volume, where the catalog record reports a physical
   size smaller than the extents.

 - On the insert_extent path, hfs_ext_write_extent() fails while writing
   back the cached extent record.

Nothing refers to the new clump in either case, so clear its bitmap bits
before bailing out.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
Signed-off-by: Davy Felipe <davyfelipe34@gmail.com>
---
Hi Slava,

thank you for the careful review and for testing it.

Changes since v1:
 - also release the clump when hfs_add_extent() fails (Slava)
 - Fixes: now points to 2.6.12-rc2, since that case is older
 - add Cc: stable
 - new subject, as it is no longer only about writing the cached extent
v1: https://lore.kernel.org/r/20261229135901.763-1-davyfelipe34@gmail.com

Tested on UML on top of mainline (not for-next), with temporary module
parameters forcing -EIO in the extent insert path or instead of
hfs_add_extent(). Two files are extended in turn on a 20 MB HFS image
and then removed. Free blocks, starting from 40305:

                   no error    insert error    add_extent error
  without patch       40305           40001               39985
  v1                  40305           40001               39985
  v2                  40305           40297               40305

The "insert error" column does not exercise the v1 hunk, as it gives the
same result with and without it. What leaks there is the second case:
after a failed truncate, hfs_add_extent() returns -EIO by itself (74
times in a run with only v1 applied), so it can also be reached without
a corrupted image. The v1 hunk was covered by the test reported with v1
(39969 without it, 40297 with it) and by yours. The 8 blocks still
missing with v2 come from the hfs_file_truncate() problem, which this
patch does not address.

I will look at hfsplus_file_extend() in a separate patch.

Thanks,
Davy

 fs/hfs/extent.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/hfs/extent.c b/fs/hfs/extent.c
index 03f8e974fda9..feb216eba744 100644
--- a/fs/hfs/extent.c
+++ b/fs/hfs/extent.c
@@ -453,6 +453,8 @@ int hfs_extend_file(struct inode *inode)
 		} else if (res == -ENOSPC)
 			goto insert_extent;
 	}
+	if (res)
+		hfs_clear_vbm_bits(sb, start, len);
 out:
 	mutex_unlock(&HFS_I(inode)->extents_lock);
 	if (!res) {
@@ -468,8 +470,10 @@ int hfs_extend_file(struct inode *inode)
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

