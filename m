Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524563;
	b=M003FmhPujsO3w9K2YAFekU5qfeIwJYwUpptI2tmSsVb0v5SKAtU7PRbOSIYoXMe7331
	 0HkXE3pxZgY+93Jy+TpcnoYxYQEfZ+FDsEz0Qq3RqJHVn+uOESTWeH+bsx3ZpE+qtpx/1
	 MX6DJ+WsQl75oztGbEPUwaByj+EgYA/6Xgo5EUsGyqmWnrMxWQanBsRP7EJ7e0gxdjjIv
	 ZBLLhuSkW08uRsP1MkZs+GLnTfa/rXnBE4Y6VLmEAFqCjdhkTMKyie5ASXN4UQA1c3ezT
	 8u/4aBXx5bXB2q5tQYnfBSxTHThSp+39IwxGl3Z6ZPKcg/BhRflgCZw2Z+CK731cSmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524563;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GrwIyeBZMwAStsafGg68CWEEpLKwMBsKdc9sgjMU7Rw=;
	b=22/EgGTz97o3d7vX1P5aTKnp2p0rCyPvg1rNapicLvP+k8KkZGyBIspnHm2ks3ihUc9F
	 WW8LUYMQS2uD2wlml13Ciu48PChiQ5Yn8D7RLsdSCJ6phFNgQuVV4QDvP3uSUi2l/5Dt2
	 P+bmnMqVB8aXtFKx4JfJYnTsl552NJ1jo0TWYyQDtv6Jhe8C5dyygqisElNxf6CbQvamC
	 E6uAHvkUJVKXblUcMZgcfzusnefY4vnlvb+3lRtdpQ5JqVYec0eEW9Motmh1OOE2aSYw/
	 pJB1CJdEEcPiTlhXVPIENjp+gP/3OqN7yk7yzpvGTJBfOAOehbFGZOsORb7tJtCqyig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vocgSACP;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3DBB606A330;
	Tue, 29 Dec 2026 06:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3DBB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=vocgSACP
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id EFF08C9314; Tue, 29 Dec 2026 15:09:21 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798524561;
	bh=ckeyzhLJReS/lgAlEnmvPkynil1Ep4pEXenedrS9ytk=;
	h=From:To:Cc:Subject:Date:From;
	b=vocgSACPekTTI6U8r2NJmzZxG6Ka1/BY4YzjKyh6hN8skUEpBNm/72ZT4MONjHB17
	 VyzXbPygLFA+ubt+l6kRwtKznz3CgjpsQpajHzL6ytIebLAZQTcNgKgRMNF2S0cjS1
	 C5j/DCZFsHDR6CPzo8PW+IwNnZQhK2ROAeaPCQyvSk4Gt2WvOKPwdwNrwijMAeYxcc
	 0Fpzp4wVkKgSMW/WN46x60YU+vVsWHEXdLVv9NaIqW83nxyGGVscUjJ9gNBe+k//SY
	 XV08tsN1t7gZrveU6nXaELqHaMFQLvDhBmor8yWXLlwvwOTFWrsxX3K3+gFWbC326s
	 p7foi6zacrcvw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] fs/ntfs3: remove the $Reparse entry of a deleted file by its
 tag
Date: Tue, 29 Dec 2026 15:09:20 +0900
Message-ID: <20261229-ntfs3-reparse-index-1@snowrabbit.org>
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

The key of an entry in $Extend/$Reparse is the reparse tag followed by
the file reference, and the index is ordered by the whole key.  When a
file with a reparse point is deleted, ni_delete_all() calls
ntfs_remove_reparse() with a tag of 0, which makes it look the entry up
by the file reference alone.  That search goes through an index ordered
by tag as if it were ordered by reference, so on a volume that holds more
than one tag it can end at another entry.  ntfs_remove_reparse() then
returns without an error, and the entry of the deleted file stays.

On a volume from Windows Server 2025 with symbolic links and junctions,
I removed one junction with ntfs3.  chkdsk then reported

  An index entry from index $R of file 1A is incorrect.

and the same after removing all the links, after renaming a file over
one, and after removing the last of two hard links to one.  A volume on
which ntfs3 made all the links has one tag only, and there the entry was
found.

Read the tag with ni_reparse_tag() and pass it, so that the entry is
removed by its whole key.  If the tag cannot be read, keep the search by
reference.  ni_decompress_file() removes a reparse point in the same way
and gets the same change: chkdsk reported the same error after ntfs3
opened a file for writing that Windows had compressed with
"compact /exe".

ni_reparse_tag() moves up to its new callers.  It asked for the 24 bytes
of struct REPARSE_POINT in a resident attribute, which includes a GUID
that reparse points of Microsoft do not have.  The tag is the first four
bytes, so ask for those.  For ni_update_parent() this keeps the tag of a
reparse point with less than 16 bytes of data in the parent, where it
wrote 0 before.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Cc: <stable@vger.kernel.org> # after "fs/ntfs3: keep the reparse tag of a long symlink in the parent"
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
This goes on top of "fs/ntfs3: keep the reparse tag of a long symlink in
the parent" v2, which adds ni_reparse_tag():
https://lore.kernel.org/all/20261228-ntfs3-02-v2@snowrabbit.org/

 fs/ntfs3/frecord.c | 67 ++++++++++++++++++++++++----------------------
 1 file changed, 35 insertions(+), 32 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index fe7667142..fc15e17c0 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -1550,6 +1550,37 @@ void ni_remove_attr_le(struct ntfs_inode *ni, struct ATTRIB *attr,
 		al_remove_le(ni, le);
 }
 
+/*
+ * ni_reparse_tag - Return the tag of the reparse point in @attr.
+ *
+ * The tag is the first field of the reparse data (MS-FSCC 2.1.2.2).
+ * ntfs_create_inode() keeps the reparse data of a long symlink
+ * non-resident, so it may have to be read from disk.  Returns 0 if it
+ * cannot be read.
+ */
+static __le32 ni_reparse_tag(struct ntfs_inode *ni, const struct ATTRIB *attr)
+{
+	struct runs_tree run;
+	const __le32 *res;
+	__le32 tag;
+
+	if (!attr->non_res) {
+		res = resident_data_ex(attr, sizeof(tag));
+		return res ? *res : 0;
+	}
+
+	if (attr->nres.svcn ||
+	    le64_to_cpu(attr->nres.valid_size) < sizeof(tag))
+		return 0;
+
+	run_init(&run);
+	if (attr_load_runs_vcn(ni, ATTR_REPARSE, NULL, 0, &run, 0) ||
+	    ntfs_read_run_nb(ni->mi.sbi, &run, 0, &tag, sizeof(tag), NULL))
+		tag = 0;
+	run_close(&run);
+	return tag;
+}
+
 /*
  * ni_delete_all - Remove all attributes and frees allocates space.
  *
@@ -1574,7 +1605,8 @@ int ni_delete_all(struct ntfs_inode *ni)
 			;
 		} else if (attr->type == ATTR_REPARSE) {
 			mi_get_ref(&ni->mi, &ref);
-			ntfs_remove_reparse(sbi, 0, &ref);
+			ntfs_remove_reparse(sbi, ni_reparse_tag(ni, attr),
+					    &ref);
 		} else if (attr->type == ATTR_ID && !attr->non_res &&
 			   le32_to_cpu(attr->res.data_size) >=
 				   sizeof(struct GUID)) {
@@ -2113,7 +2145,8 @@ remove_wof:
 			struct MFT_REF ref;
 
 			mi_get_ref(&ni->mi, &ref);
-			ntfs_remove_reparse(sbi, 0, &ref);
+			ntfs_remove_reparse(sbi, ni_reparse_tag(ni, attr),
+					    &ref);
 		}
 
 		if (!attr->non_res)
@@ -3013,36 +3046,6 @@ int ni_write_parents(struct ntfs_inode *ni, int sync)
 	return err;
 }
 
-/*
- * ni_reparse_tag - Return the tag of the reparse point in @attr.
- *
- * The tag is the first field of the reparse data (MS-FSCC 2.1.2.2).
- * ntfs_create_inode() keeps the reparse data of a long symlink
- * non-resident, so it may have to be read from disk.  Returns 0 if it
- * cannot be read.
- */
-static __le32 ni_reparse_tag(struct ntfs_inode *ni, struct ATTRIB *attr)
-{
-	const struct REPARSE_POINT *rp;
-	struct runs_tree run;
-	__le32 tag;
-
-	if (!attr->non_res) {
-		rp = resident_data_ex(attr, sizeof(struct REPARSE_POINT));
-		return rp ? rp->ReparseTag : 0;
-	}
-
-	if (le64_to_cpu(attr->nres.data_size) < sizeof(tag))
-		return 0;
-
-	run_init(&run);
-	if (attr_load_runs_vcn(ni, ATTR_REPARSE, NULL, 0, &run, 0) ||
-	    ntfs_read_run_nb(ni->mi.sbi, &run, 0, &tag, sizeof(tag), NULL))
-		tag = 0;
-	run_close(&run);
-	return tag;
-}
-
 /*
  * ni_update_parent
  *

base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
prerequisite-patch-id: f80a164935576f22aedcf0d5cab0231e0b90bfb9
-- 
2.54.0 (Apple Git-157)

