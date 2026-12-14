Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258961;
	b=BZ7vn9TmvjDnRYaPYX57mI03uCeDFc/1DOhUwj+N43CZDv0JpKtGhgRmSvLqleikIiUO
	 +vRsiYArYs4lyRRA92QTddF2pnqev/s97sjLylBX7MJR67uxYMUWWaMQLqlaR9hF7bqU4
	 FjyHOKnZYXsgqTFf7WFo2g1OFItwDHC4l4J+mzK9MQIN+/6sSP/tqOKZ+2B3OAm3Wr2ph
	 KvzCiw/HLqWklH5ZHksWIkwied2/2jvavYUw3SmJ+1jVYOhK/XlKX2A6DEjvxqkQ/pnXG
	 7pknBT0Rin54mw4RScL4rTyk/tDkJ/lVNEKwpOoVdp/ZzORheM3dNVbvFCO1hp/RpnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258961;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Date;
	bh=t5EFln6lfxHDnPaBmV3YpWrrhRXuQu0aI7T/nQKR4r0=;
	b=SmQZwkgIkXW1qk9Bh/hOJHVj4GT5Dp/ii+kw3Liq/sgwUHIs1/uV4ajZ53W2h73lWEeS
	 fq10GpAJ/MaPVO6jDL//lo1yTGu5JkMndQkpR80Vp91EzVNJ9YI2YELCSg5L8T4qMIxq5
	 oZvCDl+Lmxo4KnkgpREnwCtS+n6n0wNkmdKzJrtJVz2kPOHrmrPfsd/1tkTgFvIGq52H4
	 dfCAgvOJkiEXHcz5LDY47Ez3BwCAM/e3Lc07tTXnj6TUws6aGGDG9PBLYESnBGK0o9X+u
	 3BKfw/xCkTbO4wKM8uKdZ7LoR1Xtyc+LM3F0AhDuoVPhz01mPEHrlDnRec6SvnE5Acg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD6A9606A329;
	Mon, 14 Dec 2026 14:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6A9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 0568DC92FA; Mon, 14 Dec 2026 23:36:00 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 1/2] fs/ntfs3: mark a new symlink absolute only for a full path on a drive
Message-ID: <20261214-ntfs3-symlink-1@snowrabbit.org>
In-Reply-To: <20261214-ntfs3-symlink-0@snowrabbit.org>
References: <20261214-ntfs3-symlink-0@snowrabbit.org>
Date: Mon, 14 Dec 2026 23:36:00 +0900 (JST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

ntfs_create_reparse_buffer() takes any target whose second character is
':' for an absolute Windows path: it clears SYMLINK_FLAG_RELATIVE and
puts \??\ in front of the substitute name.  That includes "a:b" and
"C:x", which are not full paths.

Do this only for a drive letter, a ':' and a separator, as in C:/dir.
ntfs_reparse_set_native_symlink() in fs/ntfs makes the same test.

"ln -s C:data.txt l" used to store the substitute name \??\C:data.txt
without SYMLINK_FLAG_RELATIVE and now stores C:data.txt with it.  A
link to C:/Windows/System32/drivers/etc/hosts is stored as before, and
Windows Server 2025 opens the file through it.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/inode.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index a428f3f9f..fe67ff62f 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -1311,6 +1311,20 @@ static inline u32 ntfs_reparse_bytes(u32 uni_len, bool is_absolute)
 			SymbolicLinkReparseBuffer.PathBuffer);
 }
 
+/*
+ * ntfs_path_on_drive - Is this a full path on a drive, such as C:/dir?
+ *
+ * Windows always has a separator after the colon of a full path.  Without
+ * it the colon is just a character of a name, as far as Linux is
+ * concerned.
+ */
+static bool ntfs_path_on_drive(const char *path)
+{
+	return ((path[0] >= 'A' && path[0] <= 'Z') ||
+		(path[0] >= 'a' && path[0] <= 'z')) &&
+	       path[1] == ':' && (path[2] == '/' || path[2] == '\\');
+}
+
 static struct REPARSE_DATA_BUFFER *
 ntfs_create_reparse_buffer(struct ntfs_sb_info *sbi, const char *symname,
 			   u32 size, u16 *nsize)
@@ -1321,7 +1335,7 @@ ntfs_create_reparse_buffer(struct ntfs_sb_info *sbi, const char *symname,
 	typeof(rp->SymbolicLinkReparseBuffer) *rs;
 	bool is_absolute;
 
-	is_absolute = symname[0] && symname[1] == ':';
+	is_absolute = ntfs_path_on_drive(symname);
 
 	rp = kzalloc(ntfs_reparse_bytes(2 * size + 2, is_absolute), GFP_NOFS);
 	if (!rp)
-- 
2.54.0 (Apple Git-157)

