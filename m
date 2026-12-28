Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475471;
	b=DLGBgg+ERhwkce5+zMqVVpDLuRr9uvVFjdYrxbFHCekgHRiJcvdTyyX5KWLnBROVxndt
	 I5KHL+O/07TY6eEK2nE4kkFEFXI0azUlQ9eKCD3GDqknqJ3jSIUTkugrWcppC3J3NOyMf
	 UDHdBSwLTid/qBwstB/NGl9jr9ijXznaoeiPxm2XsC3kTu7OwGMDUepICDskvAO5/6Rnu
	 cN+Hq+z71H1FPqijifSuhJenfLSMfks8dqjsD0DVkyaV8MHrJzSB3bdg5qursPwnwgtPc
	 8dbml0zLTsH4vNNCLVSGfBzYdezOo1+wMLGKHog7ZwfYH7z6QXzqzfFKUbGd+2b1JRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475471;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t/ddDnAvb7EJfYcXr0Ed8QfG4vQJHt7nQjbyVUZufUA=;
	b=gaRcnBjWrmttDi0V28c3Cgk4RXDQRKS1Kq49t1bYFFsHF0MEiwLVmuQART9hXHk4ORzf
	 QgEnBsMvNKoG8ZIZaY5nLjpnKkh1xZazT5zIP6jYts3PRybQZy0kkAtwgxRFwRQZR2oAF
	 maZ9tdCflaF2hZpIHNGXUO8x+Ai/Lkb8vRqyL1Ewq3azEQPEqr2N3yTjQnx5QxJfqXKNk
	 CKHe71lmr2iU50d1z/HpyY/NjmB4/fFLPTHjY1Og1iaNKE30omzk8sEpU8jpDJ0c3Yi9l
	 CRVnjjkVX0yWk0tVHVjZm/PlJJsc4fj7lFAXEM8eKw5QzKVPneKMPIBc9cawdqLnT3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=0OVVLIAq;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C854606A335;
	Mon, 28 Dec 2026 16:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C854606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=0OVVLIAq
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id C5283C92FC; Tue, 29 Dec 2026 01:31:08 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798475468;
	bh=jQxOYAAk3P+v3dJB9FGf+YTQNM7AbMt5BUfgtbDbC+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=0OVVLIAqAn0dSbdPja4NdH6PEJXEjK7QyQ6uCb9vVN467CDl2tHAqR9Otj8roXtuy
	 IO4wUV6nj8oY93te3Ln9DCtRk5c+0Sbmw5ew3rxOMLTYUr1VrzboV8JZw7hBhZYIYF
	 2uVjvoIOv/u01isgQ273zh80jrFY0VxHy/gfN2UyDzs1k6IA+CbB1nTVDHNkAMPHmu
	 7MeC/JjcdCJWXV5WS9l4yJVAIme8iBxU3Lt/YTI+6VkpoTEnW0aUGqYB+AvzykTAuZ
	 NcHO0xYsKqtl+nnVLA+KboLEIdGqvwY9PWuLmMNVowZgeKttuAy6P3L66nOHvFQ+eE
	 zRC0fqNeXpapw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, shaos <shawnq1@163.com>,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 00/13] fs/ntfs3: fix the names, file handles and permissions of streams
Date: Tue, 29 Dec 2026 01:30:48 +0900
Message-ID: <20261229-ntfs3-stream-names-v2-0@snowrabbit.org>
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

"mv a b" over an old "b" leaves "b:s" as the stream of the old "b".
"mv x f:s" makes a directory entry "f", or replaces "f" if there is one.
Reading "f:s" over NFS returns the data of "f". After a new mount, POSIX
ACLs are ignored in permission checks until somebody runs getfacl. This
series fixes these and some bugs beside them.

Changes since v1 are below the "---" of each patch. Patches 7 and 8 are
new. v1 has mistakes of mine, so please do not take it. For example, a
mount on "f:s" was detached when another link of "f" was removed, and
chattr +i on a file did not always reach a stream that was changed at the
same time.

The last patch works in another way now. Streams do not show setuid,
setgid and file capabilities any more, and a write to a stream does not
take them away from the file. If you would rather have it count as a write
to the file, please tell me.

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
a loop, 1152 of 2000 looks at a stream found the wrong one. With the
series none of 2000 did, with or without the patches named below applied
first.

Patches 7 and 8 are about the inode of a stream. Two lookups at the same
time could make two of them, or take one for the inode of the file, and a
removed stream could be found again and written to.

Patch 9 gives streams file handles of their own, which fail with ESTALE.

Patch 10 reads ACLs of more than 4096 bytes, which could be written but
not read. Patch 11 brings the ACLs back into the permission checks. These
two do not need the others. With patches 12 and 13 the streams follow the
ACL, the owner and the mode of their file. Until now each stream inode
had a copy that was not updated.

One case remains. If an allocation fails in indx_new(), the root has been
emptied already, and patch 2 cannot bring the names back. Maciej
Sadowniczyk reported that on 31 October.

I tested the series on the ntfs3 master, at 1d02cfd37283 with "-o ads",
with KASAN and lockdep. In the test where allocations fail during an
unlink, lockdep was off, because ntfs_readdir() had unlocked twice before
that, and lockdep stops at its first report. For the names with a colon I
also ran a big-endian kernel in an emulator.

Two tests that change a file and its streams at the same time crash the
plain master, in ntfs_iget5_flags() and in ntfs_test_inode(). With this
series the first one passes. The second still crashes, because ni_clear()
frees the name of a stream that can still be found. A file can also still
become a bad inode if streams are created while it is removed and created
again, or if a write with fsync() runs beside a rename that fails, because
the record is used without its lock there. The test that renames, links
and removes the same names from four processes ends in bad inodes too, and
KASAN reports a use-after-free in mi_pack_runs() there; it does the same
on the master with patch 7 alone.

All of these pass with these patches from the list applied first:

Shawn Shao
https://lore.kernel.org/r/20261020003506.1010276-1-shawnq1@163.com
https://lore.kernel.org/r/20261208123016.2067982-1-shawnq1@163.com

Piyus Kedia
https://lore.kernel.org/r/20261207143105.2695891-1-piyus@iiitd.ac.in
https://lore.kernel.org/r/20261207170007.2894137-1-piyus@iiitd.ac.in
https://lore.kernel.org/r/20261207170045.2895105-1-piyus@iiitd.ac.in
https://lore.kernel.org/r/20261208011904.3084222-1-piyus@iiitd.ac.in
https://lore.kernel.org/r/20261208012007.3085505-1-piyus@iiitd.ac.in

Richard Varone (one patch, and a series of five)
https://lore.kernel.org/r/20261223104047.88902-1-rich.varone271@gmail.com
https://lore.kernel.org/r/20261223111144.998658-1-rich.varone271@gmail.com

Some patches on the list touch the same lines. After those of Piyus
Kedia, patches 3 and 7 need a small change, and after Shawn Shao's "mark
the base inode dirty after ADS unlink", patch 6 does. I can send them in
that form.

v1: https://lore.kernel.org/r/20261227-ntfs3-stream-names-0@snowrabbit.org

Showta Ishizaki (13):
  fs/ntfs3: do not make a directory entry from the name of a stream
  fs/ntfs3: put the entry back if its replacement does not fit
  fs/ntfs3: do not take a directory for a stream of itself
  fs/ntfs3: put the target of a failed rename back
  fs/ntfs3: do not make a hard link to a stream
  fs/ntfs3: drop the names of a stream with the name of its file
  fs/ntfs3: give a stream one inode only
  fs/ntfs3: do not find a removed stream by its name
  fs/ntfs3: do not decode the file handle of a stream to its file
  fs/ntfs3: read ACLs of more than PATH_MAX bytes
  fs/ntfs3: read POSIX ACLs in permission checks again
  fs/ntfs3: let streams follow the ACL of their file
  fs/ntfs3: let streams follow the permissions of their file

 fs/ntfs3/Kconfig   |   1 +
 fs/ntfs3/attrib.c  |   5 +-
 fs/ntfs3/file.c    |  21 +++-
 fs/ntfs3/frecord.c |  25 +++-
 fs/ntfs3/index.c   |  92 ++++++++++++++-
 fs/ntfs3/inode.c   |  77 ++++++++++---
 fs/ntfs3/namei.c   | 277 +++++++++++++++++++++++++++++++++++++++++----
 fs/ntfs3/ntfs_fs.h |  19 +++-
 fs/ntfs3/super.c   |  47 +++++++-
 fs/ntfs3/xattr.c   |  96 +++++++++++++---
 10 files changed, 589 insertions(+), 71 deletions(-)


base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
-- 
2.54.0 (Apple Git-157)

