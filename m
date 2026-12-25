Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.66.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235884;
	b=1WgU6TT0GTGOEClmLuMODZpJLZwtaxg1MnPsjpS1+Jqjo19Y2gEErZ2/aueowIxZebAs
	 Yxx7gVhmpJu0Q2RBPKzobLU1+AkK5KvyHR0V/fcPP6NuxEWjrIOw6kdzqvDwmH/WVMs6H
	 H03fEMWBoBnKL+w0JSpe5+2wiJiClfozsf+fuPSH+BCEYCCsLgjSpRcu4Hk/0S8J9DoI4
	 CS3zA0PEIXhlMEbk5EHAmQlxSjI0Jl55jgNyh8aJxfQxiDFLgOVqDmRz0rP31Spfe5mFw
	 37cxeByT7nUT8KlEv+sxasLezLj2NuzyYvclmttl8mScVOW0uF8aHdfFzywyQwjnN1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235884;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-JNJ;
	bh=cDJvgwuTSUETBRaIzgGrXUfXKRhM+9jYAHaMNl5aXEE=;
	b=k8+ZIeTKdO+nzFz8mHEyPe4KqYkp4Ktmqjxom/IgbOl7np13wxTXG32FDNi7PtmmAdxx
	 RBLRfG5uBIFZVUxXDqE9G5d6lA9Ay0slbwyLY0vl89gUf3XJoqaa/lNI7ddnAyGz7KTHd
	 Fl25dFI9tvR/S8MZfon36sThmRINYI2iimMborfQUzy2LzEEmoeeaVQ49zqMOKHNY2hG7
	 JwO/0qRlQWcDiu/2oB/GlVvA5lRjsbLjew9Hq0U8EJF+Ss8kndIhXCtsJuLutEcmVkOVZ
	 xe/+GnTKA+orr8srufBhU42CHkqaL0WSQhVYtbQKW0dHRGgjJX4/fbh6J4saJwF54DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=0u2erZAL;
	arc=none smtp.remote-ip=57.103.66.237
Received: from outbound.pv.icloud.com (pv-2005g-snip4-6.eps.apple.com [57.103.66.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8774E606A32A
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 21:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8774E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=0u2erZAL
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-0 (Postfix) with ESMTPS id EEBFC18000BB;
	Fri, 25 Dec 2026 21:58:00 +0000 (UTC)
X-ICL-RepId: 01a2af35-fd8c-7b84-97cf-4d5c89dac66a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798235884; x=1829771884; bh=cDJvgwuTSUETBRaIzgGrXUfXKRhM+9jYAHaMNl5aXEE=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=0u2erZALt6P3BoTYD28s2eg40EnYe/innxq33m5aghRZN09RBD7aP2XwGBiMTpJGJSbpdsu7swbkycDS4OBDilZrIkX1G9ZUXLFEgrobsYHjwdyMjLzF9tA5T/oMgq22C+JI0o3TDl7LNetozjsIwDIl/lzOJgrFjwVdqJs/tEXGxhEcDUCj02b9f4taf37g2Ss+ODUZInqriPblS2qc3zu16QjV3c9AOepbs+qMNNPGZhzep9q2TZgXLL4mX3ouQp+2nfzvEO7w4O91aQlH5Qj17svaCaRq0896ssuT8BatNjxTuGY5z1mdJjQ13RijXcqzj6fY+LaXtUls+LxQww==
Received: from hackintosh.tailea7ccd.ts.net (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-0 (Postfix) with ESMTPSA id C963618000AE;
	Fri, 25 Dec 2026 21:57:57 +0000 (UTC)
From: Rui Yu <ruiyu2020@icloud.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Mikael Heino <mikael@tuxera.com>,
	Anton Altaparmakov <anton@tuxera.com>
Subject: [PATCH v2] hfsplus: fix 32-bit integer overflow in statfs()
Date: Fri, 25 Dec 2026 22:57:38 +0100
Message-ID: <20261225215738.3144-1-ruiyu2020@icloud.com>
X-Mailer: git-send-email 2.51.2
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA4NyBTYWx0ZWRfX2NP/DfjxTw6m
 X2SkFD5YKPO6zEBEB5SpbzLMcLwBUNY+h+oG4CYx6MVAh8iyAeDBRNj+dhWSxV/ArCDdzSy89Zb
 XhfqWzuUsrVvqF9z4TPYCx7gsjDjXMk=
X-Proofpoint-ORIG-GUID: bcPCtFOoVw7vCN6KYfqITvgCSHmE5-l9
X-Authority-Info-Out: v=2.4 cv=PsAG/AM3 c=1 sm=1 tr=0 ts=6b2ee6ea
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=tHhTUXV8K-UA:10 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22
 a=1eZBntpQQtp-Twv6SD3W:22 a=VwQbUJbxAAAA:8 a=3DfWnJiXAAAA:8 a=v3ZZPjhaAAAA:8
 a=E7l8HL93O-Hijt4Kqy8A:9 a=fbZbCd7XTi_oNd1tYRxB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA4NyBTYWx0ZWRfX7NinZYTJPAcA
 CwKiGfbZmX/jb6vF8/wleItSXrKeD9m8zBCflHCiR2PR5scoPAWNfP7yVYoXTfKG6ma9h6NfuWP
 zzLB7uHnCvf5PBajuuSFFCKXVpzoslJzGdZ9GyHqa8pt6AkpI0gPeaeLCDbPpZ+IbP7twHzA6dv
 TkuMFVqL52q6SzJCzObrp75yNQQarKU1NMbnLjzwJ9l7TrMfLzTGgT0d6gFP4K9PnNisnqTnyEg
 GlPS4D2ieaqLV7O3S9Kuhy2QCQy33qR/aNvfdWU5CGwXkGmPb+fJAjFAi9pNcYEFj1zhZW9Vn7R
 xJs/d1MqmVbIB2ljZeUO7X09p0H80YnMNjyCcuJOosDbcplqYEkEmdUP6HO7Sg=
X-Proofpoint-GUID: bcPCtFOoVw7vCN6KYfqITvgCSHmE5-l9
X-JNJ: AAAAAAAB8COEumMEYc/1fSLY6zdlFm5nldvC+k4Wj3L70DqAGIiekNE+70X+xp4uC/Hxmm
 lWH5fTrUmNE6DdJbkCQ2rpBWWT35uZGiS+a921YdfeBajl8Y+NlBMXUdTQIJtmmlDam/k1
 WURPHyiYiLheZsy31V4hM0rkoSsrcOCaI/foBlRajuqB7CgfErl5zTTxPWfToFYQ9mnau4
 MYLh6FDnge0LPpoPfNXddpl1NCYc/b5zs0RsWpKFbnZ9H+wROCIAZgaf9j+wJfM9n01I/H
 Vi9ARYMl9n94+YxpDuhIpRHcWJ2gA1ZE6+KgUAXWXy/qYatqjyod/S3MvFcmejmXGkQCaF
 KqfubOR6l2QFXnh12SItDPCs/zG0RkePrlB0Q1JJddtlJyKmBsY6hdrhV3VdEEbtVOzPkH
 wrh3KCHPKLwo/Fjc2lhXcgjhBfEOCkNSQsIMQAnmXnwuBm4jcz4Cw56v006iW8Q7eaPBzF
 lSJYuRqA9Rh0LBz/vo2GADL2I0+nR37fKwZq65JQnYpVQ4OtlA50tleoNsPoG2Fyc7eHLV
 LObi6SB2NNGrjUQXTrQahAhEgOqWqmeuNj4v5xCWKHfaa6EQp6K+ijIA9JTUvG6BNk87Aw
 Sh2yj0UQcvGS0ZKH6LjnggD3IiQW5JjEWVTR6pW+kZo53Y/cWJwV3vmVQH6F7sI13BpnHw
 uhuUERaKWpk7Fxgfx5qLXsEsf79/662G73BMNdjjEn6rusQ+fEUQSQD2EnUaYAOhvHHg+F
 XBAeC44aGPeAouizhjuvHI65KgKJ8xWE2AeLRtQomZuh4nqQCrO6Okas09d/cq5jnJRO0B
 vBtR3EwDcLv6S1ui2Z8E4SpsA+FfHNa51hWAvr2+6rktIwdv5SBIe2lYEx2xnMlqUBj5+k
 burBPMPgAGeBHqICkqJFj/npq8rwYt9/6Bhc9ZsA1S4QJYODz3PGHRfhx+LLcARlbyEI+I
 iRccME7cUdpm38yJ+CCMqCHRivEL+R+bePSWR+M1sF/mkjTmvAyaWiAVOHFWc2642Q0BP0
 JENq7MSJTUZ6wibUGWcIsfQLeVR0MyvvQ+FOTsmTZ7V/xZKhKk280MmzvQ8SiaWXjc1A3F
 j1/SQ9CovZv4nRMmHrgKERbLQZ679VhLEhglWUERXmCQlP2kZx+nknMPUSIZFJsLzMmJ5+
 BQJkspLQHD82ETA87ClQrykQErPzF8glfR725IqiCBX8owVz3NxBUN7x6vFWh/dqUq7tlk
 kS92s6dF2owEYc2QpGEw5fmn1T3JZYMlPYKhOZF6sv0s9VFdYw==

From: Mikael Heino <mikael@tuxera.com>

Very large volumes (20TB) would cause an integer overflow in statfs()
and display incorrect block counts.

Statfs structure's f_blocks, f_bfree and f_bavail are stored as a u64,
but the promotion to 64-bit happens after the shift has been done.
Fix this issue by promoting the value before shifting.

The problem can be reproduced by creating a 20TB volume for HFS+,
mounting and running statfs() on the mounted volume.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: c6d5f5fa658f ("hfsplus: lift the 2TB size limit")
Cc: stable@vger.kernel.org
Reviewed-by: Anton Altaparmakov <anton@tuxera.com>
Signed-off-by: Mikael Heino <mikael@tuxera.com>
[Rui: add Fixes tags. On a 26 TB volume with 8 KiB allocation blocks,
 f_blocks is 2052765680 instead of 6347732976, so df shows a size of
 7.7T and a negative "Used". Cause found and fix tested with the help
 of an AI assistant, Claude Code (claude-opus-5-6).]
Signed-off-by: Rui Yu <ruiyu2020@icloud.com>
---

Notes:
    v2: Resend of Mikael's patch, code unchanged. v1 went to Andrew Morton and
        stable@, not to the HFS+ maintainers, and I found no reply to it.
        Added Fixes tags, dropped the Cc: linux-fsdevel tag, rebased on
        hfs.git for-next.
    v1: https://lore.kernel.org/all/20250228094133.4755-1-mikael@tuxera.com/
    
    I see this on two 26 TB disks formatted by macOS, on 7.4. Only the
    reported numbers are wrong: hfsplus_get_block() already widens the block
    number before shifting.
    
    Tested in QEMU on for-next (2c73838e66db) with and without the patch, on
    sparse images with 8 KiB allocation blocks. f_blocks, in 4 KiB units:
    
      volume   correct      without      with
       8 TB    1953125000   1953125000   1953125000
      20 TB    4882812500    587845204   4882812500
      26 TB    6347732976   2052765680   6347732976
    
    f_bfree is wrong in the same way when more than 16 TiB is free (20 TB
    image, nearly empty) and correct with the patch. On the 26 TB images,
    also wrote a file starting below and one starting above the 16 TiB mark:
    the data read back identical after a remount, and sat at the expected
    offset in the image. No new warnings with W=1; checkpatch is clean.
    
    The tests were written and run by the AI assistant (Claude Code), after I
    asked it why df still showed the wrong size.

 fs/hfsplus/super.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/hfsplus/super.c b/fs/hfsplus/super.c
index 61d518559..1d34080d7 100644
--- a/fs/hfsplus/super.c
+++ b/fs/hfsplus/super.c
@@ -439,8 +439,8 @@ static int hfsplus_statfs(struct dentry *dentry, struct kstatfs *buf)
 
 	buf->f_type = HFSPLUS_SUPER_MAGIC;
 	buf->f_bsize = sb->s_blocksize;
-	buf->f_blocks = sbi->total_blocks << sbi->fs_shift;
-	buf->f_bfree = sbi->free_blocks << sbi->fs_shift;
+	buf->f_blocks = (u64)sbi->total_blocks << sbi->fs_shift;
+	buf->f_bfree = (u64)sbi->free_blocks << sbi->fs_shift;
 	buf->f_bavail = buf->f_bfree;
 	buf->f_files = 0xFFFFFFFF;
 	buf->f_ffree = 0xFFFFFFFF - sbi->next_cnid;

base-commit: 2c73838e66db9c6fd50f85cda6d1b1fc26b7ae83
-- 
2.98.0

