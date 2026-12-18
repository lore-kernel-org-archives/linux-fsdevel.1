Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614446;
	b=3cR8YwfCp1LJ4CpmHLIsHnrPefPF7Y31cH6aSm89kMHP6pQXmybTScjMAfrbWGp2z3sy
	 xR97QGY/0lyxA/ooHwuSlBL2JGGAgEUJfgdcWijUzzncjQo5aBFGnYNWrBBPPpal1kJBZ
	 BY6yxl9j6vWg7GEvvrqMW+fmjT63nLDieV0bdsopmDyBmNigbSJ0AQZ7gfLJcxCxpw6RF
	 CgYrbljhKkE++AmbCKStHPG6WqMLSefck4EvvrY+M8g4xnmfkXAfJ0AwkSiwzqIKJWvSj
	 KFOqfdn2dnxJIAnr4WmRATddKfYVWbTeDXJPBev1/DiHuWqlSl9CPso7zV/HMgz3gOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=jjRZBwAXmjVrM5rOAa5u/+go2+FQPzwOzzOx3GMeI14=;
	b=JKnQHIyJZt0o6P6r8NmNqA4I5v6LY0/BH4utNAn+bx/i0wzB+R09Os/jidvj99dvzyqR
	 mfOYYw2qamd2NOwqx2SYGN6YAycjHhFLLoZid8FPkKx9+UKfdB1f3HU/LB65uPsGJ68Wa
	 JjAfGEMoSCHjeX9gOE5mqbbEDJOBMlEwqLTFtqL8p1UO8ZC/4PA/CqLdyBZ8pTGfZjgk1
	 zwhq9ZY90t09W6GpytOF2w6HA93PDcCvgDjGH4hO8DxsvY8TbhQ1Uya8fN1xiYOrnoDvE
	 E7ipg4nyQpvm7XloHq2cCSX9fAnfjmpOjzjMPL7ChK/WtykHsJHwmb1bqh9O71Xx2Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aS5Da5ro;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2E360A5BC6;
	Fri, 18 Dec 2026 17:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aS5Da5ro
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05EE71F00AF3;
	Fri, 18 Dec 2026 17:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614446;
	bh=jjRZBwAXmjVrM5rOAa5u/+go2+FQPzwOzzOx3GMeI14=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aS5Da5roacens4Grs2XQgFuNp3BP5v5Y/BBIS0CVWzwnGz2NG+y/rDjAL7ka3YT+l
	 HCTVBWU6Yc/t/hsWKKq8lmaOY8CmEwceyV3jSgiPywReMb3iabgOMfWpyD7lKuuJ2S
	 OJorz3taM2sbHaBoBMgjK6XXeW4Nd51FtCpFvCwE08SB3ef5/PanrnsM8iDDnVYchy
	 aeeY1oZQ/oPBOBRf/uHUw0dWvnF0LYELufQldobSuEm1Bqx5G/G/q9al/anzZ85Ff1
	 rdlpDENvJsnyQfVxHZL515Bxn3tGz317EamfFOM4ID+FCHCwf9rgVacLRtEj8woDA1
	 9VcjXzWYoCs9w==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 14/21 for v7.5] vfs netfs
Date: Fri, 18 Dec 2026 18:18:58 +0100
Message-ID: <20261218-vfs-7.5-rc1.netfs-47fb4f1e044c@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218-vfs-v75-0b0253d279f9@brauner>
References: <20261218-vfs-v75-0b0253d279f9@brauner>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10249; i=brauner@kernel.org; h=from:subject:message-id; bh=Kd4zDmT2IPnMR/3sLkGiW5FJEOZQm2CxHr4WH/2E7Lk=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJWshcsv0GTIdemIg/Fga4W/yqSn74SMxDq0IO IeaPUjk82uJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVrIQAKCRCOsFbVPuyx LTl3D/0azaObP17UrqXyDqXJABQ1/NYLrgfVI8RtP2OukjOxBIiBj9tIw+RXDxQfUlAfPcJmzvz hzsWZ1NEcjFeC+Bp8VcSJEmYef59neDKOdPixJhaM2EbrmYBVEAiIe6/z5crCpQQ2HYAKG1BxE2 y4BHCk8K4wERlPzY+h15DZNbO1JMLjJ5uS2PDftn+DKnBy223AHfTCNUGSl5XC2e3HRTzvOOa3/ 76qvTGTAk7paYzu1ZfV4Xd2WLxwKe6q8AVJdYzbpnSfkFxIW+OyO/gWTAPrvXFYwqS+mxUJdQZL /U241VfUFAk5aCepUyzOkCRpH+dRHuzdWCkAnf76hKSA7fX8O/qQfW83e7vnFVPjFouKqYOc0HH gk4ZdrQDmJS16FqlAnRoAMt8RJ3QGCI+glPPaW+r/nUQqmyBlrik/zZHUUL+3qcJk6Pp3LgmEtd 9SMyNGGwIszaDN1s3MZfTRCZ9ecMwkKmgV68EOer5U2NmZ1gSUhIzeGLl06Ftny9z/uXavR2vBW 2sB6BrSqDl83n1J6lk31QR9g5y8L2zA+q1kG3rv6OGe8Y4goDzEvIjWJ6olI6TlsgszAtkI6A5b TVxA6OUF0b2Qtr3j0Wj0upcjc9lj7H1JBJw+iwqKjjWJ5Je4btivqbUMgD/6CCXgBJqhDNOXtDg g20KggWt2
 Imf7XQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

Hey Linus,

/* Summary */

This contains the netfs updates for this cycle:

- Use a chain of bio_vec arrays instead of folio_queue

  This adds struct bvecq which points to a bounded array of bio_vecs and
  records how the memory they point to needs to be cleaned up. Multiple
  bvecqs can be linked into a chain and the new ITER_BVECQ iterator type
  walks such a chain. Netfslib, afs, cifs and smbdirect are switched
  over to it and struct folio_queue and ITER_FOLIOQ are removed. A kunit
  test and API documentation for bvecq are included.

  This is meant as a more flexible replacement for folio_queue which can
  only point to whole folios and not to partial pages like the ones
  direct or unbuffered I/O gets from an ITER_IOVEC or ITER_UBUF
  iterator.

- Fix cifs strict cache writes and byte-range lock tracking

  Send cifs writes with cache=strict and without an oplock or lease
  straight to the server again through netfs_unbuffered_write_iter()
  like we did before the switch to netfslib in v6.10. Since that switch
  such writes went through the page cache and got written back as larger
  ranges that overlap regions locked through other handles. The server
  rejects these writes so pwrite() and fsync() fail with EIO or EACCES
  and the dirty data is lost.

  This relies on a set of netfs fixes for unbuffered writes that also
  matter for cache=none and O_DIRECT on cifs, 9p and afs:

  * Advance the iterator by what a synchronous unbuffered write sent so
    the rest of a short write can be retried.

  * Flush and invalidate the range an O_APPEND write actually lands in
    instead of the file position the caller passed in.

  * Serialize unbuffered O_APPEND writes. Otherwise they race on the
    file size and overwrite each other.

  * Count every unbuffered write as direct I/O before dispatching it so
    buffered I/O waits for unbuffered writes that haven't completed yet.

  * Invalidate the page cache after every unbuffered write and not just
    for O_DIRECT so mmap doesn't keep showing old data.

  cifs now also copies the data of signed unbuffered writes before
  signing it so the caller can't change it between signing and sending.

  The byte-range lock tracking now matches unlocks by lock owner instead
  of tgid. So a close from another task doesn't leave a lock entry
  behind anymore that blocks later lock requests forever (generic/478
  hangs). And conflict checks now compare lock owners because different
  opens may share a single SMB handle since deferred close was
  introduced.

- Take freeze protection around all namespace operations in cachefiles.
  So far only its xattr updates took it so cachefiles could modify a
  frozen cache filesystem. On ext4 that triggers the WARN_ON() in
  ext4_journal_check_start().

- Don't mark the iov_iter kunit test functions __init. They get
  discarded once the module is loaded but the tests can still be run
  through debugfs.

- Convert the cachefiles percentage commands from simple_strtoul() to
  kstrtoul().

/* Testing */

No build failures or warnings were observed.

/* Conflicts */

Merge conflicts with mainline
=============================

No known conflicts.

Merge conflicts with other trees
================================

[1]: https://lore.kernel.org/linux-next/axgOhllFmMLhPlyz@sirena.org.uk

This conflicts with the tpmdd-keys tree:

diff --cc Documentation/core-api/index.rst
--- a/Documentation/core-api/index.rst
+++ b/Documentation/core-api/index.rst
@@@ -38,8 -38,7 +38,7 @@@ Library functionality that is used thro
     kobject
     kref
     cleanup
-    assoc_array
 -   folio_queue
 +   bvecq
     xarray
     maple_tree
     idr

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  git@gitolite.kernel.org:pub/scm/linux/kernel/git/vfs/vfs tags/vfs-7.5-rc1.netfs

for you to fetch changes up to 2ff314a784daed2e44223defc5072de98e847809:

  cachefiles: Fix missing freeze protection on namespace operations (2026-12-15 23:51:51 +0100)

----------------------------------------------------------------
vfs-7.5-rc1.netfs

Please consider pulling these changes from the signed vfs-7.5-rc1.netfs tag.

Thanks!
Christian

----------------------------------------------------------------
Christian Brauner (2):
      Merge patch series "smb: client: byte-range lock and strict write fixes"
      Merge patch series "netfs, iov_iter: Use a chain of bio_vec arrays instead of folio_queue"

David Howells (17):
      iov_iter: Fix kunit test to remove __init and __refdata marks
      block: Add a function to kmap one page of a multipage bio_vec
      iov_iter: Add a segmented queue of bio_vec[]
      netfs: Add some tools for managing bvecq chains
      iov_iter: Add an API document for the bvecq structure
      iov_iter: Add a bvecq kunit test
      afs: Fix an inconsistency in the symlink code
      netfs: Explicitly pass tail padding to netfs_writeback_single()
      netfs: Change netfs_writeback_single() to not look inside the iterator
      netfs: Pass the write length to request creation where appropriate
      afs: Use a bvecq to hold dir content rather than folioq
      cifs: Use a bvecq for buffering instead of a folioq
      smbdirect: Support ITER_BVECQ in smbdirect_map_sges_from_iter()
      netfs: Switch folioq to bvecq
      smbdirect: Remove support for ITER_FOLIOQ from smbdirect_map_sges_from_iter()
      iov_iter: Remove ITER_FOLIOQ
      netfs: Remove folio_queue

Drif Abdelmalek Mohamed Said (2):
      cachefiles: convert deprecated simple_strtoul() to kstrtoul() in percentage command handlers
      cachefiles: Fix missing freeze protection on namespace operations

Paulo Alcantara (9):
      netfs: Advance the iterator by what a synchronous unbuffered write sent
      netfs: Fix the range flushed and invalidated by unbuffered O_APPEND writes
      netfs: Serialise unbuffered O_APPEND writes
      netfs: Count unbuffered writes as direct I/O before dispatching them
      netfs: Invalidate the pagecache after unbuffered writes too
      smb: client: copy signed unbuffered writes before sending them
      smb: client: send non-cached strict writes directly to the server
      smb: client: match byte-range unlocks by lock owner
      smb: client: compare lock owners in byte-range lock conflict checks

Randy Dunlap (1):
      iov_iter: fix bvecq documentation warnings

 Documentation/core-api/bvecq.rst            | 259 ++++++++++++
 Documentation/core-api/folio_queue.rst      | 209 ----------
 Documentation/core-api/index.rst            |   2 +-
 Documentation/filesystems/netfs_library.rst |  47 ++-
 MAINTAINERS                                 |   3 +
 fs/afs/dir.c                                |  60 ++-
 fs/afs/dir_edit.c                           |  44 +-
 fs/afs/dir_search.c                         |  35 +-
 fs/afs/inode.c                              |   2 +-
 fs/afs/internal.h                           |   6 +-
 fs/afs/symlink.c                            |  69 +++-
 fs/cachefiles/daemon.c                      |  78 +++-
 fs/cachefiles/interface.c                   |  13 +-
 fs/cachefiles/namei.c                       |  73 +++-
 fs/cachefiles/volume.c                      |   5 +
 fs/netfs/Makefile                           |   1 +
 fs/netfs/buffered_read.c                    |  49 ++-
 fs/netfs/bvecq.c                            | 443 ++++++++++++++++++++
 fs/netfs/direct_write.c                     |  40 +-
 fs/netfs/internal.h                         |  18 +-
 fs/netfs/iterator.c                         |  42 +-
 fs/netfs/locking.c                          |  38 ++
 fs/netfs/main.c                             |  50 ++-
 fs/netfs/misc.c                             |  96 -----
 fs/netfs/objects.c                          |   6 +-
 fs/netfs/read_collect.c                     |  48 +--
 fs/netfs/read_pgpriv2.c                     |  45 ++-
 fs/netfs/read_retry.c                       |  53 ++-
 fs/netfs/rolling_buffer.c                   | 198 +++------
 fs/netfs/stats.c                            |   8 +-
 fs/netfs/write_collect.c                    |  44 +-
 fs/netfs/write_issue.c                      | 228 ++++-------
 fs/netfs/write_retry.c                      |  15 +-
 fs/smb/client/cifsglob.h                    |   5 +-
 fs/smb/client/cifsproto.h                   |   5 +-
 fs/smb/client/cifssmb.c                     |   6 +
 fs/smb/client/file.c                        | 110 ++++-
 fs/smb/client/inode.c                       |   6 +
 fs/smb/client/smb2file.c                    |  11 +-
 fs/smb/client/smb2ops.c                     | 102 +++--
 fs/smb/client/smb2pdu.c                     |   7 +
 fs/smb/smbdirect/connection.c               | 138 +++----
 include/linux/bvec.h                        |  18 +
 include/linux/bvecq.h                       | 197 +++++++++
 include/linux/folio_queue.h                 | 282 -------------
 include/linux/iov_iter.h                    |  94 +++--
 include/linux/netfs.h                       |  19 +-
 include/linux/rolling_buffer.h              |  42 +-
 include/linux/uio.h                         |  17 +-
 include/trace/events/netfs.h                |  37 +-
 kernel/bpf/btf.c                            |   2 -
 lib/Kconfig.debug                           |  13 +
 lib/iov_iter.c                              | 510 ++++++++++++++++-------
 lib/scatterlist.c                           |  72 ++--
 lib/tests/Makefile                          |   1 +
 lib/tests/kunit_bvecq.c                     | 603 ++++++++++++++++++++++++++++
 lib/tests/kunit_iov_iter.c                  | 208 +++++-----
 57 files changed, 3121 insertions(+), 1711 deletions(-)
 create mode 100644 Documentation/core-api/bvecq.rst
 delete mode 100644 Documentation/core-api/folio_queue.rst
 create mode 100644 fs/netfs/bvecq.c
 create mode 100644 include/linux/bvecq.h
 delete mode 100644 include/linux/folio_queue.h
 create mode 100644 lib/tests/kunit_bvecq.c
