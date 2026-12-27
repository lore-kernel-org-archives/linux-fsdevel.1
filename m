Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348832;
	b=ItOq9SzqUmMz6CVonA18mSE7f+D00T4unkPjVTMuaywEA6XlqnBp/q8EynaX8eKgxK8j
	 4mmjD3H7R+pLUMsMLmx1nLsyw859zfSXcV4tnBoWA4CclzEuM71JUVPh8ncPka5JEhB98
	 8ob7UhZttM0lDgqx/fGRKw0Kgt9n3Z7DEYRW0qblFbDN+C0xLpoCIiMclFSlz31lmjfWW
	 zFtPY0CKGkaRgp2GlSoWluxq7SFjcWis5wMV962dVUTid5WJ9S/XlUUwPGsUv2HPLYEBL
	 udyiEbWTOriziaGxLuyiY5SoyKP5liNO7w/fJruJiO9H2wElKdJa+oK+c33P3NYKjgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348832;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TmjIjdq5ECiwq2PZFV2CUkhx+T35OrkFRj43X2e3vFw=;
	b=ZplyVqsbNZUvY8ajNur2a2VRm4Nzktp5oYZ9W2UK720cakOgc3DXxswFLdzl0lfhgQX4
	 DEaB5UoK7YfmSQvtOok88ZJ7o9ksfmKkufkddMuAYlC2CxPuAHldMqzGf3Vg1Kf1CW6RK
	 EZITl1OY1Vje71yCVqRCkaJ6I0A+vzA6rF+SeMHdUSV3mcaM79gan423u39VIcNKmY5JH
	 XE6SW41r5N415FV//DVKmx+uZ0ig136WgqF1M+hNzEXKFfP/N3f3NMO9jNF02aps7qaTK
	 7kgU/4jh9BvYIfIF+TBbRwrkIQAFUeTooiqAj1CGJ9IrDYp+jazy5YkT07M5nkS2n2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=oWnDpDGo;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D181606A326;
	Sun, 27 Dec 2026 05:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D181606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=oWnDpDGo
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 9346EC9358; Sun, 27 Dec 2026 14:20:30 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798348830;
	bh=LiRClyWPmiOZEh25HOpZSq4W1+yBjE6K4sdt2uBqCk8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=oWnDpDGo1OyS6Gh13bC/9lzwzMc76CQDWIEX3CzQmqLkgVkCAzSKD60KqAxKt08NT
	 /Fz7Jm1qQpf9y0gh1M9almbigOGj7bQcCsUTXJSBXe7mJfEa+bwyUrxoI9qSP/C70H
	 4VpxixHKtBeElbIrl6d13BB8D1+7stHQECcS0P8e8SdKs8b0WbSJpOwgP2ANlvrgwu
	 NO2gxfIJ2ezLlhcRjQBW0Eyt6cKP34BupsBHw/dKYMs1BbuNQJoM5k1ZIfbQTjaNhW
	 XUnltaqCWF0yithK9199B/oG2EM7bueM+5baIMr4L9JVTVIACF8HazAy1/aJQfZiO8
	 8NEkDowTmH1+g==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 01/11] fs/ntfs3: do not make a directory entry from the name of a stream
Message-ID: <20261227-ntfs3-stream-names-1@snowrabbit.org>
Date: Sun, 27 Dec 2026 14:20:27 +0900
In-Reply-To: <20261227-ntfs3-stream-names-0@snowrabbit.org>
References: <20261227-ntfs3-stream-names-0@snowrabbit.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

If "f" does not exist, "mv x f:s" and "ln x f:s" succeeded and made the
name "f". ntfs_nls_to_utf16() ends the name at the colon, and
fill_name_de() did not look at the rest.

If "f" exists, "mv x f:s" replaced "f" with "x" and its streams were
gone too. This was reported by shaos.

Return -EINVAL, as ntfs_create_inode() does.

ntfs_rename() called fill_name_de() after it had unlinked the target, so
an error there would lose the target. Make both names first.

Fixes: be310476e886 ("fs/ntfs3: Add basic support for alternative data streams")
Reported-by: shaos <shawnq1@163.com>
Closes: https://lore.kernel.org/r/20261020003616.1011559-1-shawnq1@163.com
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/namei.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index 41a19b0e537..f0dc8bfc007 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -49,6 +49,10 @@ int fill_name_de(struct ntfs_sb_info *sbi, void *buf, const struct qstr *name,
 					NTFS_NAME_LEN, UTF16_LITTLE_ENDIAN);
 		if (err < 0)
 			return err;
+
+		/* The name of an ADS is not a name for a directory entry. */
+		if (((struct cpu_str *)&fname->name_len)->ads_len)
+			return -EINVAL;
 	}
 
 	fname->type = FILE_NAME_POSIX;
@@ -322,17 +326,6 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 		return -EINVAL;
 	}
 
-	if (new_inode) {
-		/* Target name exists. Unlink it. */
-		dget(new_dentry);
-		ni_lock_dir(new_dir_ni);
-		err = ntfs_unlink_inode(new_dir, new_dentry);
-		ni_unlock(new_dir_ni);
-		dput(new_dentry);
-		if (err)
-			return err;
-	}
-
 	de = kmalloc(PATH_MAX, GFP_KERNEL);
 	if (!de)
 		return -ENOMEM;
@@ -353,6 +346,17 @@ static int ntfs_rename(const struct mnt_idmap *idmap, struct inode *dir,
 			goto out;
 	}
 
+	if (new_inode) {
+		/* Target name exists. Unlink it. */
+		dget(new_dentry);
+		ni_lock_dir(new_dir_ni);
+		err = ntfs_unlink_inode(new_dir, new_dentry);
+		ni_unlock(new_dir_ni);
+		dput(new_dentry);
+		if (err)
+			goto out;
+	}
+
 	ni_lock_dir(dir_ni);
 	ni_lock(ni);
 	if (dir_ni != new_dir_ni)
-- 
2.54.0 (Apple Git-157)

