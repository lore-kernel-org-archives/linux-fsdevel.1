Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677010;
	b=M6UX1SZZCcIMDyP70gARebpSvIXvhSOiHs0ACL11djekIK+0d6ke1ltrfwp1fthcsXOt
	 MpcPuodH+fRWuwzX5Ght9Q0npLhTkJKOv8GCEjzTG1CVOtbAf6m0DyM37WschyTXrfVY+
	 qIDrjCOgCNtF0PStln1zeh5FkXlNZjbIhZMx+m/P6k8fVUeM/xqSe43uXflMS4KX8WoGy
	 4JhEokBWhslPRJOOebjXt1s5zfL0In0RJb/0ojHTS4Dn+8benXPWeyBmNQbHNjZyoVudx
	 ET7nhXiggE/nhrESwaNphCcZhE0qTz1grNeUbdnX285i4o49+4z8lPe5DFZFFBGuzrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677010;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SPj7y72qj5/yFR349gqR54QC/xwNdZbMhUG7oiCBoWk=;
	b=5PPRHQoqrJWDlwhhmDm/N/CcGMJgv0ZBNA7sfYwF3SYoeiN6s3DKjwbtj4y5BMBudSHU
	 fbwvpLGybf+1zA8QJNdO7EcLww0B3G/UolKF7gouL1sgLThOw29GpD/qcwNW9KWXtI1e8
	 f8YUHniSp5bHOvTITG53Dx/Mdi746UDs/zS2NihoS1fOmxgrYs4nsNwcE9jdRO4FSDT5Y
	 4Lj38hvu6yLeTWNzc6zGCsxqpvpIGJ7V1tCRHyf5gMY7bFCrjQ5UBB8ygHQp5LrkSkiNZ
	 A8GrXwJrWhqRuhk3VO9GNPvCCGqqSdoXBMCcUWZQJcSBqfAwQ6WS70oa2NxZG+fGC2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQ+4tEp0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4D2606A333;
	Mon,  7 Dec 2026 20:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQ+4tEp0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796677010;
	b=YzT5ctlCOF8eji+6U68addFjfPDLViSfFj9U3V6ggsy/Ii8QU3ub37RncE5SqYLnGRKJ
	 XPbZXSCCgUJPsAR6dbZCRznsVWntzhucrSLE3bSKKiPoOTnDSDHt8r5FesINX9zHDRACZ
	 MJG5HfcKcDvEGJt4wrXBfLxcZtkRPAvYDW7z/BdCjq7V0AQjRw5HLCh73B71fuXENp6kB
	 IOraSL2pKUeb5ojcYgdly5utPVBu0ia2ER/XHKT0Vrxg9/PoU7sIB0I1a6RUiJIoW/DY8
	 9eAhjaY2YuIUTqSPoG9KtzZkOq4Ui4i3evCC/NGTxIai8JONFVNp+7uXO+aAMwSmaDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796677010;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SPj7y72qj5/yFR349gqR54QC/xwNdZbMhUG7oiCBoWk=;
	b=E2OiMp946aAQJusTX4sNTaIheOsIw93DECGqihLWE1j5pJZqHOHudQ3YAZOc9NcTZFnT
	 R4NwmXg8dMBj5Abxdi46IY4PmPxv616bV1aqfamvGUOwvYVnsL/MrqxT2uaqBgR3lkPIa
	 WhMtIhImuoXq0ylWS0QPEhGllE4jmsKS3bZFxvX/FMpzl4psndKuDEw0njEZSnRjjlcWX
	 jXYbSO3Zx0q51Wm+WrJCaxJiPWl47+NW1tJek43J3DimyWlIqMYHl47r0l+LaZu3BNVZL
	 Z/jlXYMgls1xmAzIL3gsbqlDS8Ypbi6bdbzvkJTvpiioDRcsbaPZocCbbjBhGzjgZWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 07FD01F00A04;
	Mon,  7 Dec 2026 20:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677010;
	bh=SPj7y72qj5/yFR349gqR54QC/xwNdZbMhUG7oiCBoWk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VQ+4tEp08KO5E8OFRTeDM+HcOmEjx3h3CmS82qjWNWUceE6lNpbaDSriKlwehd0CX
	 2aXT2l1FIxRZk3nQvimy9nwNdquqxxjQQAzWHvheBqnlOF0VpUIfMgpRflKDEGpabP
	 47Hqtek0pyLpvwZo1dm9/aOJcy7TECMqJGXs5j87XTLraxHh7/bFyawLp1R3nceI7W
	 B0n5sPVHKgli3QzjfAVViLttCaVZokX3DT2NNGkurapkb4tfGno577x5V9qPwudady
	 Xm3t2MbNZeLPQEIpdo83ncRg4755j3TrxoZy+nfTv1FK2HSUHFQAALTYqf+16RAw8/
	 fUzd9v6ChH5gQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C93050EE9;
	Mon,  7 Dec 2026 20:56:49 +0000 (UTC)
From: Henrik Ma Johansson via B4 Relay <devnull+dahankzter.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 21:56:47 +0100
Subject: [PATCH RFC v2] io_uring: add support for copy_file_range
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
Message-Id: <20261207-cfr-rfc-v2-1-03a205e9c34e@gmail.com>
References: <20261207-cfr-rfc-v2-0-03a205e9c34e@gmail.com>
In-Reply-To: <20261207-cfr-rfc-v2-0-03a205e9c34e@gmail.com>
To: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Ma Johansson <dahankzter@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5760;
 i=dahankzter@gmail.com; h=from:subject:message-id;
 bh=qJysPPNGzE3AkKWjayLmfjFUsN/MIVgxF+U4GCePOVc=;
 b=owGbwMvMwCXG83nVLZlv8sKMp9WSGLLFZSfEKKu4B/N8PXc/akE0y0XtvQYnHOIPK7VfmsJgH
 XVs4//9HaUsDGJcDLJiiiyXalwXnmO4keuY8iEBZg4rE8gQBi5OAZjI1hKG//V3pE6qnzqlcP1W
 0z37N3d9rwZ+j7oUya4/Yzvj4fu7NwQyMtzTSXpbtXnH4VnF1dLNXFvPfQv+wu4dZWt3rqr1qtE
 XViYA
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
SPLICE_F_FD_IN_FIXED selects a registered file. An offset of -1 uses and
advances the file position, like a NULL offset to the syscall. No
copy_file_range flags exist, so splice_flags accepts only
SPLICE_F_FD_IN_FIXED.

There is no nonblocking path for copy_file_range, so the request is
always punted to io-wq, like splice, fallocate and ftruncate. Writes to
the same output file are serialized through hash_reg_file, as for those
ops. As with other data transfer opcodes, auditing is skipped; the
copy_file_range syscall is in no audit class either.

The length is clamped to MAX_RW_COUNT, as the CQE result is 32 bits and
->copy_file_range() and ->remap_file_range() may otherwise return more
than INT_MAX. A short copy is allowed by copy_file_range semantics;
callers loop, as they do for the syscall. As for other transfer
opcodes, a result that doesn't match the (clamped) requested length
fails the request for the purpose of links. A zero length is passed
through, as vfs_copy_file_range() does its checks before returning 0,
so errors match the syscall.

Signed-off-by: Henrik Ma Johansson <dahankzter@gmail.com>
---
 include/uapi/linux/io_uring.h |  1 +
 io_uring/opdef.c              | 11 +++++++++
 io_uring/splice.c             | 57 +++++++++++++++++++++++++++++++++++++++++++
 io_uring/splice.h             |  3 +++
 4 files changed, 72 insertions(+)

diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index cf1afd11bb87..b24c71993c7b 100644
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
index cf3aa2242cd7..2f4c869993b1 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -591,6 +591,13 @@ const struct io_issue_def io_issue_defs[] = {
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
@@ -849,6 +856,10 @@ const struct io_cold_def io_cold_defs[] = {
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
index efa341c4fc55..2e54e3bde163 100644
--- a/io_uring/splice.c
+++ b/io_uring/splice.c
@@ -147,3 +147,60 @@ int io_splice(struct io_kiocb *req, unsigned int issue_flags)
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
+	sp->len = min_t(u32, READ_ONCE(sqe->len), MAX_RW_COUNT);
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
+	loff_t pos_in, pos_out;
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
+	pos_in = (sp->off_in == -1) ? in->f_pos : sp->off_in;
+	pos_out = (sp->off_out == -1) ? out->f_pos : sp->off_out;
+
+	ret = vfs_copy_file_range(in, pos_in, out, pos_out, sp->len, 0);
+
+	if (ret > 0) {
+		if (sp->off_in == -1)
+			in->f_pos = pos_in + ret;
+		if (sp->off_out == -1)
+			out->f_pos = pos_out + ret;
+	}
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

-- 
2.56.1


