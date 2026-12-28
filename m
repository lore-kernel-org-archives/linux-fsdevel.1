Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464667;
	b=HOL01luah/bVbhJVHeVuZCB4ugyUAncSSqZfh4/cwlap2gAQUoGT0EmCs7WLbEcD7B0W
	 cAfyW6OszPNyTklpUUDsgyc///KnvrEBwmebD2HZmWpk7q4wRC5I+Xl1E0act+EPbf7qI
	 gwaXRM1dT/ztcbnSSK7FVwX4QkKJZ36eCTkM/DU4mJz/DYmZcvGC5gxqNcCMr+nVUzhZL
	 C68TPK0Rcb8vBaZCTYECkWnYL3lIx28dYVzCQyDliX4A4DrSHr4dHadacDYrj4DifK8fk
	 KnZUXD+JABjpExQHFXWZJRANtI2/D6JoyOOwBSKAAxirwEMMrDlJeGNu1YxLuitgm6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464667;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID;
	bh=coznGfj8b+3waLDyKPaVjY887uIWhQdBY2ucz6nakwo=;
	b=bwRL1VL2rziA5+w97ke/cn9mBDyJIb9+SYtu9y/MGkruJPNWBlxVAEA0lbHwiPw1gyjF
	 iAhcCdgmOjM/e+GIAq7Fbd8xTCDvFmYxSkgEUmowNSbIdbq/KpvmX3rXNyXbkJTGZFXDq
	 /zGxFUZ5sO2xH0W2oPWRYDFtcSkEiaC5DrgB+hXevbwappR8plxsfV+8yomk1wgtiIqnc
	 ZUIti7ho9OawUTVyQpueGIrTHSiLmzsYoJAXa6A9ozzCHvDydEp4m3uPEgmPGPMptPsbO
	 XGCgPbCfLLji9Vsn+ZIAeSkIdeIs4LynDbd4icXz+Fl5hgn+Ctmv7KtqPxTYOxHaiIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b="mdVn1/Sd";
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A2BF606A682;
	Mon, 28 Dec 2026 13:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A2BF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=mdVn1/Sd
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 50F51C92FC; Mon, 28 Dec 2026 22:31:06 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798464666;
	bh=Td7g8D91lPN8GNIa3/587Vb6wu/nJL0iROVEWuGC9lc=;
	h=From:To:Cc:Subject:Date:From;
	b=mdVn1/SdAcDEl0CYYc3iVhDNLa4qVY90yhQcjZYbMzUXPm3FT4D4n+dzrQaF/B4TO
	 FU5PODaEiPfwokH88EO7+zZo+oSgNPtNXoy+wUtH5xcLUQaLIyjcUKVWfneYY6d140
	 bgLPrBe/PXfo8R3ePF5kPlSumyfYscJ5ENacYUm/Yw5SQHauLUwIDuDn64fjZ4wRAl
	 BNTKVFbXy6r5wloSPNy6A+wx1hhWf8CknEVYWHEsiKX1QClraHFLLHt2f/AhnzHjlO
	 EjwIjbhwEST/6dyEYwldbvD9VeUr8W4oWxYgDQKlEKavMcMy1qvZxUzENwsD2NHVkS
	 9ADR1pG9JNlxA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] fs/ntfs3: do not skip the checks for a resident attribute at a nonzero vcn
Date: Mon, 28 Dec 2026 22:02:22 +0900
Message-ID: <20261228-ntfs3-attr-vcn-1@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

ntfs_read_mft() leaves an attribute alone when its list entry has a
nonzero vcn, since that is a later segment of a non-resident attribute,
and only $MFT needs those at mount.  A resident attribute has a single
segment at vcn 0, but nothing stops a crafted list from giving one a
nonzero vcn, and it then skips the checks in the switch below.

ni_find_attr() finds it all the same.  For $FILE_NAME that means a
name_len that does not fit the resident data is never checked, and
ni_update_parent(), ni_fname_name() and ni_remove_name() read the name
past the end of the record.

Treat a resident attribute at a nonzero vcn as corrupt.  ni_find_attr()
already refuses one when a nonzero vcn is asked for.

Fixes: 82cae269cfa9 ("fs/ntfs3: Add initialization of super block")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/inode.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 3bb3271222c..88fec4e236a 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -132,6 +132,13 @@ next_attr:
 		goto end_enum;
 
 	if (le && le->vcn) {
+		/*
+		 * A resident attribute has one segment, at vcn 0.  The checks
+		 * below are skipped for the others, so do not let one through.
+		 */
+		if (!attr->non_res)
+			goto out;
+
 		/* This is non primary attribute segment. Ignore if not MFT. */
 		if (ino != MFT_REC_MFT)
 			goto next_attr;

base-commit: 3399c2334823973959d41809a8a1b1d467f75ff9
-- 
2.54.0 (Apple Git-157)

