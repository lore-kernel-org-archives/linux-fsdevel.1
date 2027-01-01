Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820759;
	b=1zqTPlI2pMJKfbhiirMLd5Yre1xtyCbzF51f0dgkiun67BZ4qUhPsE+GBWkX8i+WreUw
	 GTEo7bUhbWHfCfWDd7nomBhMvY4PBBffDgFf1LhGAcXcGwJ17b/nasotxDgw9uUvFvn6f
	 CwjP3xjQ6kABK2m6BjLvrRRC48ZvhwmWkHV3m8MbpHgXCBGt6yx+eUUW+M31pIL4+3fGM
	 aGkJ0Hasj8f7GkfM21F6SN3mizFjTw3fAnHtH/rfEPqxrC4OQQycbkAGJehW4y5te2nfd
	 MszQ8h6FzFiiA4UPLn1u6WUBsGptTVbhWKQ+Z2aTnWWUYg6cjWkI4ay4CLvWI0wZmHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820759;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UjXLmPU5SDjCcMkCk2HgjzQ5Im0o4A+O3AvYKH7LI/U=;
	b=OPUrHrdAu1iaGnnnfR/LvzIQDIyLgtSuxbAFVK3W9HmObtbdXBE7zO8gqK+GQ4SKTfmw
	 Ubjx1Gcu3SvVDS70CtSot5zvd1fVfTVW8bKUB5dhtF7BTt9P3cP1g8ABl4W2W+fLFyHL/
	 c9kOTEF9fmqbWuxfYu/46iyLltNau29D5GPrZF280k4fj9lRroYGSrW98NATC9Bh5pNWc
	 KLUiZzMET6IDc8i84nXF2ks4MEnelVbV21gCrxVBKuzoM/SCCT75zR+U0K5dQxVaomiNO
	 J6rA2TG/QIEoy96sr3S6G1pzJB02cV7DPNkd7XnNgDLBeAmhl0hOayLZeov+iYKEbqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=qBnhw9Gn;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4021F606A31F;
	Fri,  1 Jan 2027 16:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4021F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=qBnhw9Gn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Uj
	XLmPU5SDjCcMkCk2HgjzQ5Im0o4A+O3AvYKH7LI/U=; b=qBnhw9GnaEiAAGbX/1
	abQOGv5uLRgjiOOUNgocHYL+TIZav3rMQLqb+mfNFglvBdlZ8PTNZv7o/a6AJR0N
	vNJoTUnlqH0AFJTGlF6eZWFqEZRHYyx5vOn/dfMf6GY34eweTUXTIRA3z0Bu6pk7
	NBmVX0MOmUQdQ/DNDmT3/bToE=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3tyyA0zdrb1MaGA--.56059S2;
	Sat, 02 Jan 2027 00:25:38 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH] fs/ntfs3: reject non-resident run_off inside header in log replay
Date: Sat,  2 Jan 2027 00:25:36 +0800
Message-Id: <20270101162536.3580804-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3tyyA0zdrb1MaGA--.56059S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJw4fXrWDKryUJryxWrW8Xrb_yoW5Jw4DpF
	s0gw17Ar95Gr1DCwsI9a15W3yrt3s5JF1jkFW5A3s3AF45Z347Ary3KryY9r1jyr98JwnI
	krZ8tw1Sy347uF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zi0Jm8UUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqgK9RWs304JF+AAA3g

During $LogFile replay, check_attr() should verify that nres.run_off of
a non-resident attribute starts at or after the end of the fixed
non-resident attribute header.

Currently, check_attr() checks asize >= SIZEOF_NONRESIDENT and
run_off < asize, without enforcing SIZEOF_NONRESIDENT_EX on compressed
or sparse initial extents or rejecting run_off values pointing inside
the fixed attribute header. An attribute with svcn == 1, evcn == 0,
and nres.run_off < SIZEOF_NONRESIDENT (such as 0) passes check_attr()
because run_unpack() returns 0 immediately on an empty VCN range. When
UpdateMappingPairs replays onto that attribute with aoff >= run_off
(such as aoff == 0), the redo write overwrites the fixed ATTRIB header
(attr->size and attr->nres.run_off) before do_action() re-reads them
for run_get_highest_vcn(), allowing an out-of-bounds read past the MFT
record buffer or an unsigned size - run_off underflow.

Compute the minimum valid run_off (min_run_off) in check_attr() and
reject non-resident attributes with run_off < min_run_off. Together
with the existing run_off >= asize check, this ensures both run_off and
asize cover the full fixed non-resident header.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 fs/ntfs3/fslog.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index da5c4523dce8..f8acf6deb7da 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -2867,7 +2867,7 @@ static inline bool check_attr(const struct MFT_REC *rec,
 	u32 asize = le32_to_cpu(attr->size);
 	u32 rsize = 0;
 	u64 dsize, svcn, evcn;
-	u16 run_off;
+	u16 run_off, min_run_off;
 
 	/* Check the fixed part of the attribute record header. */
 	if (asize >= sbi->record_size ||
@@ -2896,8 +2896,12 @@ static inline bool check_attr(const struct MFT_REC *rec,
 		svcn = le64_to_cpu(attr->nres.svcn);
 		evcn = le64_to_cpu(attr->nres.evcn);
 		run_off = le16_to_cpu(attr->nres.run_off);
+		min_run_off = (!svcn && is_attr_ext(attr)) ?
+				      SIZEOF_NONRESIDENT_EX :
+				      SIZEOF_NONRESIDENT;
 
-		if (svcn > evcn + 1 || run_off >= asize ||
+		if (svcn > evcn + 1 || run_off < min_run_off ||
+		    run_off >= asize ||
 		    le64_to_cpu(attr->nres.valid_size) > dsize ||
 		    dsize > le64_to_cpu(attr->nres.alloc_size)) {
 			return false;
-- 
2.43.0

