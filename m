Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348831;
	b=tKghe1nztHzSPfkby/kWVjtfRhSfpr78oPhNmT2oF6fOLl9tzyelJvL6rDuw/SHnYFZ8
	 M+OcNNjqqb1vKIxwgQHYQxLOhxGxAjryoNrmHNoCOEaQXfI4CW9kueeT6MHSDpYHZENY0
	 7eWnFdxaZkIMns+pBNoywP++cWgBtF3ahROhG3Mioctgu16Pj1aYxlafECcUeVJwwY9n2
	 Okeu1lQGKxOsg7sTRX9EjqcJ8rw9w67JUoOknVwo1L/icv7VqzW7rLfKmntdCSQlUsFJ2
	 oS7qaR3MwklG4i1WuT00s6NE5nAOa/yVF7OgpsKrE/gmDIAKDTGPRvH3BVWv2d5YvQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348831;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ys8zbQVez9saBsF7gveY9/zq0UfCreJE1G8Ezzxa50o=;
	b=tr0X4NenddnqzftpYof/vbk+oi63k8ZOLXro4Nx6aTEXVBKU/5QbTD+u8A55Dd3aODWR
	 Rk3CzNPfwKm6ZnfpbEAf6qU9FzzyU8ARs8L4ylVA8TkUw8I7a6FkNkkWCJTKgdsPXwMY7
	 N/de4FI+lKC1vfj9Odb1TcNdNhMyeis3GWhO06Sclbb+ONLnRSdWuKLe3E3rc+xych1or
	 Zzsl1OF1ZnrAe74kMou6oeOSMhtuMAphs8FFZc7sCvXo8OlGG4sb3MxC+ML5fzS30T8qB
	 UzjzxCrVm77/lyIz8pI5aU0n3psYk6pUxsHR6bQztvFZQcv1CFOGCxXMitJK2+nDJ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=BymkiB6o;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11223606A31A;
	Sun, 27 Dec 2026 05:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11223606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=BymkiB6o
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 802C8C9313; Sun, 27 Dec 2026 14:20:28 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798348828;
	bh=Bk3R8qGYoPuHCI5xmalHF6LuUi+J5irZSKoeWQRPRwg=;
	h=From:To:Cc:Subject:Date:From;
	b=BymkiB6oy4LD9jwOJgbhupaDIPWwgcceqELVVtnyvNisKymupPM+6VKgHdCycXr3o
	 3IOo1MaKtL75dG7PJAjDNe+s0MvvgGeOB2AQ58JOXkQZQBvuO+JaFz3PMUnraqGGZk
	 ZH9xSBrormgaBTKreuZsjeS20YigRaOFNfP4/qZplhxGPjU1GWiIV/vqD1viZewQAc
	 7Wz0BN7vaZCQG0goe3fWAqN6GXuKZbsPdqXbLb+nwTyuwXkV7+r5r7CVbve3r4oPbz
	 VIJTx71/T/K/nZU50CTcHKZJ1S3Qkf4mfP2DpEKgCEKWL+i9Hy8FrDV8wTKLFVK3JF
	 ipn4QK5p9W9Iw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 00/11] fs/ntfs3: fix the names, file handles and permissions of streams
Message-ID: <20261227-ntfs3-stream-names-0@snowrabbit.org>
Date: Sun, 27 Dec 2026 14:20:26 +0900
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

"mv a b" over an old "b" leaves "b:s" as the stream of the old "b".
"mv x f:s" makes a directory entry "f", or replaces "f" if there is one.
Reading "f:s" over NFS returns the data of "f". After a new mount, POSIX
ACLs are ignored in permission checks until somebody runs getfacl. This
series fixes these and some bugs beside them.

Patches 1 and 3 are about names with a colon that end up as the name of
the file or of the directory. shaos reported the rename on 20 October
("an ADS rename target can overwrite a base file"), and I could reproduce
it.

Patches 2 and 4 are not about streams. If unlink() had to split the root
of a directory index and there was no free cluster, it returned ENOSPC
and 114 of the other names in a directory of 400 files could not be found
any more. If rename() failed after it had unlinked the target, the target
was lost with its data.

Patch 5 refuses a hard link to a stream, which left a broken name behind.
Patch 6 needs that, and drops the names of the streams when the file is
removed or renamed. In a test that renames, removes and creates files in
a loop, 699 of 1140 looks at a stream found the wrong one. With the patch
it was 0 of 2248.

Patch 7 gives streams file handles of their own, which fail with ESTALE.

Patch 8 brings the ACLs back into the permission checks. It does not need
the others. Patch 10 reads ACLs of more than 4096 bytes, which could be
written but not read. With patches 9 and 11 the streams follow the ACL,
the owner and the mode of their file. Until now each stream inode had a
copy that was not updated.

Two cases remain. If an allocation fails in indx_new(), the root has been
emptied already, and patch 2 cannot bring the names back. Maciej
Sadowniczyk reported that on 31 October. And if a stream is removed and
created again while its old inode is still there, the create fails with
EINVAL.

I tested the series on the ntfs3 master, at 3399c2334823 with "-o ads",
with KASAN and lockdep. In the test where allocations fail during an
unlink, lockdep was off, because ntfs_readdir() had unlocked twice before
that, and lockdep stops at its first report.

Two tests that change a file and its streams at the same time crash the
plain master, in ntfs_iget5_flags() and in ntfs_test_inode(). With this
series they still do. With the stream series of Richard Varone and Piyus
Kedia and the two patches of Shawn Shao applied first, they pass.

Some patches on the list touch the same lines. After Piyus Kedia's
series, patch 3 needs a small change, and after Shawn Shao's "mark the
base inode dirty after ADS unlink", patch 6 does. I can send them in that
form.

Showta Ishizaki (11):
  fs/ntfs3: do not make a directory entry from the name of a stream
  fs/ntfs3: put the entry back if its replacement does not fit
  fs/ntfs3: do not take a directory for a stream of itself
  fs/ntfs3: put the target of a failed rename back
  fs/ntfs3: do not make a hard link to a stream
  fs/ntfs3: drop the names of a stream with the name of its file
  fs/ntfs3: do not decode the file handle of a stream to its file
  fs/ntfs3: read POSIX ACLs in permission checks again
  fs/ntfs3: let streams follow the ACL of their file
  fs/ntfs3: read ACLs of more than PATH_MAX bytes
  fs/ntfs3: let streams follow the permissions of their file

 fs/ntfs3/file.c    |  61 ++++++++++++++++-
 fs/ntfs3/frecord.c |   6 +-
 fs/ntfs3/index.c   |  90 ++++++++++++++++++++++--
 fs/ntfs3/inode.c   | 147 +++++++++++++++++++++++++++++++++------
 fs/ntfs3/namei.c   | 166 +++++++++++++++++++++++++++++++++++++++++----
 fs/ntfs3/ntfs_fs.h |  23 ++++++-
 fs/ntfs3/super.c   |  11 +++
 fs/ntfs3/xattr.c   |  71 +++++++++++--------
 8 files changed, 501 insertions(+), 74 deletions(-)


base-commit: 3399c2334823973959d41809a8a1b1d467f75ff9
-- 
2.54.0 (Apple Git-157)

