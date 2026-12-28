Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487538;
	b=Gjk8jNm1jY3cWk2D5tBN43JUS82+6KXv95kG+OjfYXQ/xDq7oIk0C9gbL7cyi9JcQPWv
	 pZ6+mDsoUdYmr/sxh7vtSCqqTJK5M1bW4EOdf/AD17SFJgzF5Rokt/EdbtumPxFV785oQ
	 gMnIUWyZ/LUgWB2pTaKfhxdn2leeQ2WaUU5yfX09fgrSrwj0Z7qtG/m7yVbxlhlStypo1
	 cdm3VxUT+TTXrDDFWT6G2VSQLSUafvyV/cjyaGBzGP9wMygVgiiJGzBrUofiZVGphLuGc
	 HB9Fusjq8oFaVenZSb+C+Wj0piGUx3nZc5nwjxl1ycyfIuzJzoAR3zEtEneAMZIK6RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487538;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/WzOEsUv5N/PRM8JSHHYfXuv90eqV1UVl6HFpAynEEw=;
	b=Q/hD0LXBeDar5ax65WWldbVkVjQciZRkfwPcs5p9nEAGno0uOErDrFYVknDjz1RenYzM
	 bXsP8SaDW/LwF+J1BAgtRZu87Z+G2KCtQ29DSGpfHD1u27iZ9Q0kf4gXw5V3JMkNZYQ8A
	 1aeN6EKWCBhshmLHFoAv9cQ1Hw99fnG1CNxkjGAh8gSLIA65BoxGsUJhNCnfWKySB3cUa
	 pV4Hd1k7fsrYnxRcokZrFb9kaDpGdI/QcHeaiW0ub4lLH7jZ79AWNHGHPmSNR0aBwlkzh
	 ud1qYfBa1S4sL0SPi/a6w53K/KXMUm8syM0682O40+gao1+zKi+XcY6zfVh+lDeLWVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=0kI96FPs;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6896F606A683;
	Mon, 28 Dec 2026 19:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6896F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=0kI96FPs
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id CA31DC9314; Tue, 29 Dec 2026 04:52:15 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798487535;
	bh=BX2r/lQOAd92aR6n7MjUuop9+Jr5tepLulIW2gNdF1Q=;
	h=From:To:Cc:Subject:Date:From;
	b=0kI96FPsmPPXplpUeDyvVeRYE4RC5u+w+MiVyG2vXoZdacHOwly6doyHBqzi7GoxQ
	 RmM8eFAwm4eEqcV/7c7oxFi69d8HyVSdtiXLieensXvFo/0U3FufRGH20NoBVLc73s
	 2OZG5wv2hwQHbwX9XePsOIsDwOQbUK6NHLv4vw7kML62cXSGc1NdOrqj0tsAfEzvcg
	 eB27GPpyxKyueX0uVlFFj0aW0tlQByHlJanBFTbdHir17R9g4wNsZ/kX139SmN4X7q
	 +q6FF1JlVMOGsBhOSHKnmSv/ddPsxhkcQB5xNpwgRkGRirj/weYHZ9Ij2lHyzhQdxC
	 XNHtQxw+xs74w==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] fs/ntfs3: refuse a hard link to a symlink or junction to a directory
Date: Tue, 29 Dec 2026 02:45:39 +0900
Message-ID: <20261229-ntfs3-link-dir-1@snowrabbit.org>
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

Windows keeps a symbolic link to a directory, and a junction, in an MFT
record that is a directory with a reparse point.  ntfs3 shows it as a
symlink, so the S_ISDIR() test in ntfs_link() lets it pass, and link()
gives a directory record a second name.

I made such hard links on a volume from Windows Server 2025, for two
symbolic links to a directory and two junctions.  Back on Windows, one of
the two names of each could not be opened any more, "The disk structure is
corrupted and unreadable", while the other name still worked.  It was the
same names in each of three runs.  chkdsk found no problems, so it does
not repair them.

Windows does not make such a link itself: "mklink /H" with a directory as
the target fails with "Access is denied".

Return -EPERM as for a directory.  Look at the record of the file: with
"ads", link() on a stream of such a link adds the name to that record
too, and Windows then fails to open the junction in the same way.  A
hard link to a symlink to a file, which is a file record, works as
before, and so does one to a stream of a file.

"cp -al" of a directory with such links now gets "Operation not
permitted" for them and copies the rest.  Until now it made the links.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Cc: <stable@vger.kernel.org> # 7.3.x
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
Before 7.3 there is no ni->base and no inode for a stream, and the test
is "ni->mi.mrec->flags & RECORD_FLAG_DIR" there.

 fs/ntfs3/namei.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/ntfs3/namei.c b/fs/ntfs3/namei.c
index 41a19b0e5..0eb126e64 100644
--- a/fs/ntfs3/namei.c
+++ b/fs/ntfs3/namei.c
@@ -143,6 +143,14 @@ static int ntfs_link(struct dentry *ode, struct inode *dir, struct dentry *de)
 	if (S_ISDIR(inode->i_mode))
 		return -EPERM;
 
+	/*
+	 * A symlink or junction to a directory is a directory record.
+	 * The new name goes into the record of the file, for a stream too,
+	 * and a stream has no record of its own.
+	 */
+	if (ni->base->mi.mrec->flags & RECORD_FLAG_DIR)
+		return -EPERM;
+
 	if (inode->i_nlink >= NTFS_LINK_MAX)
 		return -EMLINK;
 

base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
-- 
2.54.0 (Apple Git-157)

