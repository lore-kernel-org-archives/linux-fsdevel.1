Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836779;
	b=bheY2dxpRpds6vXfuOGsEBRxlsA+rRPqzsHkoPbfmRP3FQtIPa1FJzeH8Ykmi0XiEOq2
	 ncUbuIIvMF5MsU/CvEMnKaPuR3CaX1vcuA/vznNhYFoRa0G3V6d4SZ2UQ8+OTFWyMaxAY
	 wfYHWUU4sSyfOVTh/AcOdyOwJKK2EKq+zIlGQLz4AL2Q0Sg96C3dgrDqF4+XmO8FuYPGP
	 t1/Vj2WaJjPVNsRMi6umAk/q8H556Tx0EHyHcZEOItnN/pxYdLJfj7JlQ6euE6aCmQWO5
	 ubow7E78btUNwms4jMbCnwdjgGY0IW9dJ7M/OrTO9tU8WWDUiHi+HjrUVbQpEEUSdcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836779;
	h=DMARC-Filter:Received:From:Date:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TupZUu6CUDPxLHFuA98boX91WkL6N00raWcwM/sjbKQ=;
	b=epQMG6/7PJCGXT9/vIcZButQ/dTdIH0POxkV3/qvsAhkGZ6i+aHeCY95Z0hU/QNAjBQi
	 Fmvz0tBO5dYzbfpSUuYy8ovKZVXF4/z4PyqWc2vGtOOJCld54/UuXGdV2UGG/gEZsHI/8
	 RuB+N4iY6T9xJwgm2CMja2/d429VLEwbQ/i1ZjNto1wGo7UncHQk7a8vmIBcXB95M4lrg
	 5MJR+RSi7zraNHrG5YMPl/hSQcyA/BVozgLjPzcyGUOOtCV05ctcCawIxJIpjex0DNKBv
	 lKVcNDi0mN1Uh65ehHo1fi4fpYfp8TrOdxlcQvCeKnG3LHu+QbDKWefyLwzbxvcndRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C13CB606A32D;
	Wed,  9 Dec 2026 17:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C13CB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 2ABA4C92FE; Thu, 10 Dec 2026 02:19:38 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Thu, 10 Dec 2026 12:00:01 +0900
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 1/3] fs/ntfs3: do not let a long volume label wrap its length
Message-ID: <20261210-ntfs3-label-1@snowrabbit.org>
In-Reply-To: <20261210-ntfs3-label-0@snowrabbit.org>
References: <20261210-ntfs3-label-0@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lengths in struct cpu_str are u8, but ntfs_set_label() converts up
to (PATH_MAX - 2) / 2 units and then reads the length back from
uni->len.  A label of 256 units or more wraps: 300 characters are
stored as a label of 44 instead of failing with -EFBIG.

Convert at most NTFS_LABEL_MAX_LENGTH + 1 units, which still lets the
check below see that the label is too long.  With an iocharset the
conversion itself now stops a long label with -ENAMETOOLONG, as it
already did for labels longer than the old limit.

Fixes: 7832e123490a ("fs/ntfs3: Add support /proc/fs/ntfs3/<dev>/volinfo and /proc/fs/ntfs3/<dev>/label")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/fsntfs.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/fsntfs.c b/fs/ntfs3/fsntfs.c
index b55311ccd..6b38a57c7 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -2670,7 +2670,11 @@ int ntfs_set_label(struct ntfs_sb_info *sbi, u8 *label, int len)
 	if (!uni)
 		return -ENOMEM;
 
-	err = ntfs_nls_to_utf16(sbi, label, len, uni, (PATH_MAX - 2) / 2,
+	/*
+	 * The lengths in struct cpu_str are u8. Convert no more than one unit
+	 * past the limit, so a longer label cannot wrap them and pass below.
+	 */
+	err = ntfs_nls_to_utf16(sbi, label, len, uni, NTFS_LABEL_MAX_LENGTH + 1,
 				UTF16_LITTLE_ENDIAN);
 	if (err < 0)
 		goto out;
-- 
2.54.0 (Apple Git-157)

