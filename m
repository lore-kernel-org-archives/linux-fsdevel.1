Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797379585;
	b=RfusZPTbjEufcHYb6n4IR3eNPDahtHxs+keh6QtYhx6mRfOd7gxfv63j89X0Xy6rLNTY
	 t8cCmfs2PUC585ksESgoyf3QbjMgHkkjHTtYoDg1J3nh8NVWrx6IC/0Q6suIV1tQVP1BR
	 +4lE9EIr89TQP4on8Amq7MrruKaCN2Gtc9Qn1lu4j4VSMP4vW985oZ9pU6qHopmGFRyQX
	 zK5VHOO6Glpe35XJMDCJnEMtWHlfI+k3euyKtbkan/GNPIFMpfAgfc12WB9FFCotsTkhN
	 lWbegG+PydevrYHeu3mjIAUkLfXGU0KtPM6dvJBmoVvzGM1rxNd7x5XiZfKvFtFkoSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379585;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PRVaeTOF9TmCUGBQgioxyp4DmjHvo9UHOewz22jQSKM=;
	b=pJ/U6slyR8dOdR+iJUZZSU5dVOd91JaS7OMKoVaa5jtuori3RXTnNfqpm0nimDkAMykX
	 IwBvNnSfS3ImI6XS0qrN9LBfHYFCJvJEpbnEmcY4yDFNJY4LM94Mcvj9FetRzVvFarQVB
	 AB8R2Jza8JWKN74OyFduGXRFAdD4M2NfYu2vZqbXzHtvHeP9WW3XxUuFqPBF/EmHUhK2x
	 bkEkHMzY4TRNJlH/fe3yp4fQ00L7kPD6NoQyMnhwgfzpfdPThF36df//IYHrmpaHXzHc+
	 nnkuq4cg0yW+wKoAi5kPWImDwYaxvlZBQdOBqCUk8J76hvk1pGO3So7rsF6qKdv8T3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8ggjXZ3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA99606A31D;
	Wed, 16 Dec 2026 00:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8ggjXZ3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797379584;
	b=GBJKf8KEEuipj/XIShPKnvcE4ULsvqWDYv/NtUDIQ8NnpiAXq/pDau1Z0PpnohKaOvp/
	 D4mdmoA/C5BzAPl01YWkIKna2JcP4GszQlp2ZkICDejQqUAyNZKBi01botg/UYl7axyV0
	 dOdvZDDSTESPi3cg1wTFhV/j4XCR7Zh/+6v/B2lGjvEewRZbIn+Yi7+kwF8rBojodL03B
	 5CWJ7pRkFF9nPMbs6jd8Nl2sB2F81+7xrPfoca4nA9GQzxinjvSRVQTL6rCqZf0vSSQ36
	 8ql53S4grojDF5bdbCaQwXJrM3IceVhWkBsmNm+j69MjYB6TeYhFSUv+eJRa7nU32vg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797379584;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PRVaeTOF9TmCUGBQgioxyp4DmjHvo9UHOewz22jQSKM=;
	b=gHgEYWpVc+0kbpO9ALSPZ1ZBdFv2MRPKT9bfpn1v6Y5wKmv5btUE6OF83yN9IX+ClAg6
	 RWZugtdGAn8qXOYS/992Kc7iTgoZmUOURjTxSVx3xQWu0EGBn9NcRFoT3C+abe9h6aTF+
	 GvDzEBLt2uznxMh2TPg1m+VdS0jPOFXRrNmyYQsr5E2Z3y9UjVc5p+/Tt4F7QqcYvvo8X
	 6qxOKhXqahvBN8LnrKnJ+ge4JnO4q1fQbOyd4WTG8g/1AhAFWJi9klF/fLJ5LVXSFunaI
	 Mg9yqhM0OVrUk62awUqc6JpWYN8odBOKnL6GFKb7PkIQhG7pvJ7g6x1v2bgtgKtT+Jg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D08761F00936;
	Wed, 16 Dec 2026 00:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379584;
	bh=PRVaeTOF9TmCUGBQgioxyp4DmjHvo9UHOewz22jQSKM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=N8ggjXZ3TwNKvChujjpaDETFhox8Jtj1IE6jLLg3glUo2/fRGz+rSP4oe518KKqZ8
	 UjGXk1GNMyjT3RgZ5zoDdfNGWwMqPMsBAYdPlk6bVoK7z893q255XGygsoLdBfpe6z
	 TOcf2NcCU+aSsTuqgAikfi2rWYDXCywFG0zOWsD6vFfJW4SQJZmnJJGpTlHIi3i/Gx
	 nqFIOK9XbByuIn8+tlCcKyP7A5ad6K5v5iDRBBb9Cul6cTcRZkiH4JYdvMr4sQZ6zJ
	 M26E9cEO7chABpEJOa5Yf1KnkRmBnhl/W2nXl7JzPCTbyYytrw8mTyjEqChjTJdixd
	 c7axPHF/qICMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50700417EE;
	Wed, 16 Dec 2026 00:06:23 +0000 (UTC)
From: Henrik Ma Johansson via B4 Relay <devnull+dahankzter.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 01:06:22 +0100
Subject: [PATCH v4] io_uring: add support for copy_file_range
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-cfr-rfc-v4-1-1e603baadf6d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XNTQ6CMBQE4KuQrq15/QGtK+9hXLTlFWoETIuNh
 nB3ARMlupxkvpmBRAweIzlkAwmYfPRdOwW5yYitdVsh9eWUCQdegOI7al2gwVkqkIlCW+0KiWR
 q3wI6/1iWTud3jndzQdvPfG7UPvZdeC5Xic29/9XEKNDcqLI0CFKBO1aN9tet7Royryb+cYzDy
 vHJgdAcclRWSPx1Yu3U1wnKaC72UjDpNCizduM4vgBVgXcRIAEAAA==
X-Change-ID: 20260927-cfr-rfc-3e136acaf64e
To: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Ma Johansson <dahankzter@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7657;
 i=dahankzter@gmail.com; h=from:subject:message-id;
 bh=6J9uCtaAJro/Btfqd+Wl5Z4omPmljRvyZHna0uqsB08=;
 b=owGbwMvMwCXG83nVLZlv8sKMp9WSGLIVr/67GymbrBIk8+u+m9j8SYr7I2R2MZUeLFkV8mBSb
 ORPvUtWHaUsDGJcDLJiiiyXalwXnmO4keuY8iEBZg4rE8gQBi5OAZjI/iqG/24SpWf7HyXeXV38
 r2fiErc+p6nTBKr3alfWPnP1OWJ5axYjw8w9Lz55/Jf6Y1npr3yXqebly0U57MeVMpS+dD1VeHd
 RnRUA
X-Developer-Key: i=dahankzter@gmail.com; a=openpgp;
 fpr=D27C45A1CE00D86D4164F0600CF3AADA1CF61F13
X-Endpoint-Received: by B4 Relay for dahankzter@gmail.com/default with
 auth_id=1067
X-Original-From: Henrik Ma Johansson <dahankzter@gmail.com>
Reply-To: dahankzter@gmail.com
Content-Transfer-Encoding: 7bit

From: Henrik Ma Johansson <dahankzter@gmail.com>

copy_file_range(2) lets the filesystem decide how to copy: XFS, Btrfs and
OCFS2 share extents instead of copying data (reflink), and NFS, CIFS and
Ceph can have the server copy without data crossing the network. Neither
is reachable through io_uring today. IORING_OP_SPLICE requires one end to
be a pipe, so the only io_uring alternative is two linked splices through
a pipe, which always copies bytes.

Add IORING_OP_COPY_FILE_RANGE, eliminating the need for applications to
keep a thread pool or offload mechanism just to issue copy_file_range
without blocking. The SQE is packed like splice: fd_out in fd, off_out in
off, off_in in splice_off_in and fd_in in splice_fd_in, where
SPLICE_F_FD_IN_FIXED selects a registered file. Both offsets must be
explicit and non-negative; f_pos is never read or updated. No
copy_file_range flags exist, so splice_flags accepts only
SPLICE_F_FD_IN_FIXED.

There is no nonblocking path for copy_file_range, so the request is
always punted to io-wq, like splice, fallocate and ftruncate. Writes to
the same output file are serialized through hash_reg_file, as for those
ops. As with other data transfer opcodes, auditing is skipped; the
copy_file_range syscall is in no audit class either.

The length passed to vfs_copy_file_range() is clamped to MAX_RW_COUNT, as
the CQE result is 32 bits and ->copy_file_range() may otherwise return
more than INT_MAX. A short copy is allowed by copy_file_range semantics;
callers loop, as they do for the syscall. As for other transfer opcodes,
a result that doesn't match the requested length fails the request for
the purpose of links. A zero length is passed through, as
vfs_copy_file_range() does its checks before returning 0, so errors match
the syscall.

Signed-off-by: Henrik Ma Johansson <dahankzter@gmail.com>
---
Testing: the liburing copy-file-range test passes on xfs, btrfs, ext4,
tmpfs and loopback NFSv4.2 on both release and KASAN+lockdep kernels
(including > MAX_RW_COUNT IOSQE_IO_LINK/IOSQE_IO_HARDLINK checks on xfs
and btrfs); io_uring/ builds clean with W=1. A liburing helper, man page
and test are ready to follow once this lands. Base: for-7.5/io_uring at
9ab21fe7c722.

AI assistance (Documentation/process/generated-content.rst): v1 was
drafted with Claude; the v2 rebase and v3/v4 cleanups were assisted by
Gemini. I reviewed all of it and take responsibility for it.
---
Changes in v4:
- Keep unclamped sqe->len in sp->len and clamp only the length passed to
  vfs_copy_file_range() to MAX_RW_COUNT, so requests with len > MAX_RW_COUNT
  break IOSQE_IO_LINK chains (matching read/write and splice).
- Fixed commit message: only ->copy_file_range() can return > INT_MAX
  (vfs_copy_file_range() already clamps before ->remap_file_range()).
- Rebased onto for-7.5/io_uring (9ab21fe7c722).
- Link to v3: https://patch.msgid.link/20261209-cfr-rfc-v3-1-5384314fa09b@gmail.com

Changes in v3:
- Dropped f_pos handling; both offsets must be explicit and non-negative
  (negative offsets are rejected with -EINVAL in prep).
- Dropped RFC tag.
- Link to v2: https://patch.msgid.link/20261207-cfr-rfc-v2-0-03a205e9c34e@gmail.com

Changes in v2:
- Rebased onto for-7.5/io_uring (ed5396dbee6e).
- Switched req->flags assignment to io_req_set_flags() per commit
  33e97a6c6080 ("io_uring: use io_req_{set,clear,switch}_flags()").
- Dropped local -ERESTARTSYS -> -EINTR mapping (and RFC question #4)
  now that io_issue_sqe() calls io_fixup_restart_res() on IOU_COMPLETE.
- Also reject non-zero sqe->__pad2[0] in prep.
- Dropped Assisted-by tag from the patch commit message per commit
  1e035297ffda; tool disclosure stays in the cover letter.
- Link to v1: https://patch.msgid.link/20260927-cfr-rfc-v1-0-5b9ddbe0490f@gmail.com
---
 include/uapi/linux/io_uring.h |  1 +
 io_uring/opdef.c              | 11 ++++++++++
 io_uring/splice.c             | 49 +++++++++++++++++++++++++++++++++++++++++++
 io_uring/splice.h             |  3 +++
 4 files changed, 64 insertions(+)

diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index 5225eb736bf5..401b33422f7b 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -319,6 +319,7 @@ enum io_uring_op {
 	IORING_OP_PIPE,
 	IORING_OP_NOP128,
 	IORING_OP_URING_CMD128,
+	IORING_OP_COPY_FILE_RANGE,
 
 	/* this goes last, obviously */
 	IORING_OP_LAST,
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index 702875f8639e..9e29638ccd77 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -593,6 +593,13 @@ const struct io_issue_def io_issue_defs[] = {
 		.prep			= io_uring_cmd_prep,
 		.issue			= io_uring_cmd,
 	},
+	[IORING_OP_COPY_FILE_RANGE] = {
+		.needs_file		= 1,
+		.hash_reg_file		= 1,
+		.audit_skip		= 1,
+		.prep			= io_copy_file_range_prep,
+		.issue			= io_copy_file_range,
+	},
 };
 
 const struct io_cold_def io_cold_defs[] = {
@@ -852,6 +859,10 @@ const struct io_cold_def io_cold_defs[] = {
 		.sqe_copy		= io_uring_cmd_sqe_copy,
 		.cleanup		= io_uring_cmd_cleanup,
 	},
+	[IORING_OP_COPY_FILE_RANGE] = {
+		.name			= "COPY_FILE_RANGE",
+		.cleanup		= io_splice_cleanup,
+	},
 };
 
 const char *io_uring_get_opcode(u8 opcode)
diff --git a/io_uring/splice.c b/io_uring/splice.c
index efa341c4fc55..e2564b4e9ac8 100644
--- a/io_uring/splice.c
+++ b/io_uring/splice.c
@@ -147,3 +147,52 @@ int io_splice(struct io_kiocb *req, unsigned int issue_flags)
 	io_req_set_res(req, ret, 0);
 	return IOU_COMPLETE;
 }
+
+int io_copy_file_range_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
+{
+	struct io_splice *sp = io_kiocb_to_cmd(req, struct io_splice);
+
+	if (READ_ONCE(sqe->addr3) || READ_ONCE(sqe->__pad2[0]) ||
+	    READ_ONCE(sqe->buf_index))
+		return -EINVAL;
+
+	sp->off_in = READ_ONCE(sqe->splice_off_in);
+	sp->off_out = READ_ONCE(sqe->off);
+	if (sp->off_in < 0 || sp->off_out < 0)
+		return -EINVAL;
+	sp->len = READ_ONCE(sqe->len);
+	sp->flags = READ_ONCE(sqe->splice_flags);
+	if (unlikely(sp->flags & ~SPLICE_F_FD_IN_FIXED))
+		return -EINVAL;
+	sp->splice_fd_in = READ_ONCE(sqe->splice_fd_in);
+	sp->rsrc_node = NULL;
+	io_req_set_flags(req, REQ_F_FORCE_ASYNC);
+	return 0;
+}
+
+int io_copy_file_range(struct io_kiocb *req, unsigned int issue_flags)
+{
+	struct io_splice *sp = io_kiocb_to_cmd(req, struct io_splice);
+	struct file *out = sp->file_out;
+	struct file *in;
+	ssize_t ret;
+
+	WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
+
+	in = io_splice_get_file(req, issue_flags);
+	if (!in) {
+		ret = -EBADF;
+		goto done;
+	}
+
+	ret = vfs_copy_file_range(in, sp->off_in, out, sp->off_out,
+				  min_t(size_t, sp->len, MAX_RW_COUNT), 0);
+
+	if (!(sp->flags & SPLICE_F_FD_IN_FIXED))
+		fput(in);
+done:
+	if (ret != sp->len)
+		req_set_fail(req);
+	io_req_set_res(req, ret, 0);
+	return IOU_COMPLETE;
+}
diff --git a/io_uring/splice.h b/io_uring/splice.h
index b9b2848327fb..83138fab8fe8 100644
--- a/io_uring/splice.h
+++ b/io_uring/splice.h
@@ -6,3 +6,6 @@ int io_tee(struct io_kiocb *req, unsigned int issue_flags);
 void io_splice_cleanup(struct io_kiocb *req);
 int io_splice_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_splice(struct io_kiocb *req, unsigned int issue_flags);
+
+int io_copy_file_range_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
+int io_copy_file_range(struct io_kiocb *req, unsigned int issue_flags);

---
base-commit: 9ab21fe7c72251c1deb3c8ae0ca57fae815ea2a9
change-id: 20260927-cfr-rfc-3e136acaf64e

Best regards,
--  
Henrik Ma Johansson <dahankzter@gmail.com>


