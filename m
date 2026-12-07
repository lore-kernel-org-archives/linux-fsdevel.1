Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677010;
	b=3pPHkAjrykJUNhS2qsv6SPotHo2YHStIrC0vN6ygYm1JVkoZfrOXSDuIrQv7yFmTK+8t
	 sJDQ+uy5p2IPGMtCQUGiMq7BWB8KFRoGvJnmz2ucyp4h7rm3PHpCt5NJb9+7hmpYEOOhl
	 4xAOtp/D70nanXpHwt8Gp91vZR5w72ekfWcrRmOLTINFd/j0ss6eXqD0RQxxH6MzfToqn
	 SCe7G6C3d6Hz74gyVgdtV8r8I4/Y1OGeaOycdJbo9gz/VlndCE1tEay7ed0suAnmZVkc7
	 I3XjIQZb4/a0vzQHrReGc7HlIKSKhkQo3l7nP+oS+PXwPKoewUYUYZz0umxKWiQ0oCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677010;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=r3Kw7KzZ2q1HFfWA2fo+p74VFXiNG/rC6oUlwT3CBuk=;
	b=Amu3w5VQyWn2aKdZNh3UhERK3r/umLRSaSHLsrjtBU4rfwfdschhlPj5LPTG3NvVrbyQ
	 82AMX47djLNOVQYxw0bG4bM75d0vmxN3Qqavm/ZXEk/OqB68/jbcXyfZeEWbvW1im3ijZ
	 Exg9Yj7sT9rQyglR9L3M32GAetTe3PegTFYPtslVLXwkFbsVlV2D5KH72BeNeMS2Vfuys
	 f7BnpIQUR86nj3/EbxqTGgAOr2NqkG+pBiywtSNapSOYfuv/svSk04Nei1H0OVYnFGZUD
	 LNLmcvCbMF66WU/gj+LayeKevMKLIfrmygueQc+ThmhMnuiYtcb6rS5loYLepsVG+cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0xOjKE+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 547BF606A31C;
	Mon,  7 Dec 2026 20:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0xOjKE+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796677009;
	b=mHTffAqLBcSvHGoPSVi3nDHGw0qBOSB6sbZAeMZQbT8sU4GGpPRb4nH5+lCdV1ua5Dqt
	 FuALXLO2ZclweCemSLZLMmPGlE6XPdryZ6DxfA9EqmFf6N52A52AfumlM1mJb30FwQN14
	 ccUbel2Gw1ElpME3a+5Qgu4VM8/eRuJ/Xz3/EmxjHvoEOF/1BtPGT/gndwnXjn6xz3S4f
	 3K7YBU1qpOPnGXGAp4GiaKENI5enochaWNQ+mBVS0Rt/i80FkUXb/J51wj6heGDaGecGN
	 32EZj7YfFB1Z5NNajW3xwOw2ZiVP95SN7GTNu7gqD2agDdAzBfci8knc+e8m6UYmDdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796677009;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=r3Kw7KzZ2q1HFfWA2fo+p74VFXiNG/rC6oUlwT3CBuk=;
	b=muPS/1litD5nUlMbmaARSuut76G2mpDU5pS6sfTiysrAJsLyUI3kdDtj1Aj47WCf+iPJ
	 VuI8jyuyv3vyU55GJ0XfKGgvKhMpaDuXAcAo3oQB9a9W2zCk1kZigLOAUk+sivUyQzEYN
	 9hCY22uaaJ7TfcCqLwTT3iSvWRRyCyfo/Z0YSU6ozdqyve8BzL8lrOuTUIQ6bTY+fF3JQ
	 r71LSQEIwa7Q87muDKcCeqozp5Z/ytsAQgu4zev2P9rQ9//wH3n7w+jqXkDCEAU1Zq1Zf
	 1IQaH1f/Yfx+d1xUWzXXzJpZh9kHV1Onv2h4dTRqMVCiQrdh2LmYUNcsv7LiE2pnoZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5CFA01F00936;
	Mon,  7 Dec 2026 20:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677009;
	bh=r3Kw7KzZ2q1HFfWA2fo+p74VFXiNG/rC6oUlwT3CBuk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=o0xOjKE+3eVK7hps8UJToxCA7bihueE7k6pSdwEJMdwfMp0835AIWUHiFYOcBXGAi
	 eW9xJX1eOJhmlJhA5YEe2eZEv3E3zM53MX/bSsvMVmr62TDXqXn5aKUEO0NshFDDvP
	 Yk5NU0a2RQ1561NL9RgxCaHxL7mtWYtcwW6SxHvBmbYBZudzS3mtH023Vzd3BXXoxL
	 mKmTbCmz6vZcD/QCiw4MU8hS2PQFTgzB2NmtwexGcqhuQMBti7g593oHu0Wr9gqREe
	 lIYd9Qe4U0Ta5c7o6kUzmQTDfdq2Wta4oNyYR/OEor+VHMRBLkqIEcdbsz/Tvej0rz
	 A9OQgbaAdZvkQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E633750EF7;
	Mon,  7 Dec 2026 20:56:48 +0000 (UTC)
From: Henrik Ma Johansson via B4 Relay <devnull+dahankzter.gmail.com@kernel.org>
Subject: [PATCH RFC v2] io_uring: add IORING_OP_COPY_FILE_RANGE
Date: Mon, 07 Dec 2026 21:56:46 +0100
Message-Id: <20261207-cfr-rfc-v2-0-03a205e9c34e@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNwQ6CMBAFf4Xs2ZpSsAZPJiZ+gFfDoS1bWAPUt
 Eg0pP9uwaPHeZnMWyCgJwxwyhbwOFMgNyYQuwxMp8YWGTWJQXAheSWOzFjPvDWswLyQyigrS4R
 kPz1aem+lO9yuF6h/Y3jpB5ppbaxaR2Fy/rP9zfkm/6XnnHF20FXTaORlxe25HRT1e+MGqGOMX
 +bA3a21AAAA
X-Change-ID: 20260927-cfr-rfc-3e136acaf64e
To: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Ma Johansson <dahankzter@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4663;
 i=dahankzter@gmail.com; h=from:subject:message-id;
 bh=sXY5s3DwyKnaGtdExsiLfIwYiYQYbfH5XQ0FHDFr/Lw=;
 b=owGbwMvMwCXG83nVLZlv8sKMp9WSGLLFZSd4a/ReDvMR22TRbf94ajNTirueqcCZ0LbOJceKN
 3ofFNzZUcrCIMbFICumyHKpxnXhOYYbuY4pHxJg5rAygQxh4OIUgImwn2D4K560KWP3nu2bFu/4
 +XGCWOivk/Pa7jZGzqg1it8aqmzBWsHw3/G3xs4ZuvtL/jS3vJbUb+x/wqDYJR/bs3dDj+jk0Nu
 mnAA=
X-Developer-Key: i=dahankzter@gmail.com; a=openpgp;
 fpr=D27C45A1CE00D86D4164F0600CF3AADA1CF61F13
X-Endpoint-Received: by B4 Relay for dahankzter@gmail.com/default with
 auth_id=1067
X-Original-From: Henrik Ma Johansson <dahankzter@gmail.com>
Reply-To: dahankzter@gmail.com

Hi,

Rebased onto for-7.5/io_uring and resending as v2 to try to pick this
back up -- v1 went out back in September and slipped past during 7.4.

This adds IORING_OP_COPY_FILE_RANGE, a thin io_uring front end for
vfs_copy_file_range(). A liburing helper, man page and test are ready
to follow once the kernel side is settled.

Why not splice: copy_file_range lets the filesystem choose how to copy.
XFS and Btrfs share extents (reflink); NFS, CIFS and Ceph copy server
side. IORING_OP_SPLICE needs a pipe on one end, so today's io_uring
alternative is two linked splices through a pipe, which always moves
every byte. It has been asked for in liburing issues #831 and #1383.

4 GiB copy + fsync, virtme-ng guest (relative numbers only):

                  this op            two linked splices
  xfs             0.010 s, 0 MiB     3.17 s, 4+ GiB written
  btrfs           0.010 s, 0 MiB     2.29 s, 4.0 GiB written
  ext4            3.27 s             3.22 s   (no reflink; both copy)

On loopback NFSv4.2 the copies show up as nfsd COPY operations.

Semantics are the syscall's: the SQE is packed like splice, -1 offsets
use and advance f_pos, and all checks are vfs_copy_file_range()'s, so
there are no fs/ changes. The length is clamped to MAX_RW_COUNT since
cqe->res is 32 bits.

There's no nonblocking path, so it's always punted to io-wq, like
splice, fallocate and ftruncate. This is not a throughput win: for
cheap reflinks it is 1.6x (xfs) and 1.2x (btrfs) slower than a
synchronous call in my runs, because of the punt.

The point is what the punt buys a userspace runtime. Thread-per-core
runtimes (I'm working on glommio) keep a per-shard blocking thread for
syscalls the ring can't express, and copy_file_range is one of the last
runtime-internal users of it, so user work queues behind runtime copies.
Modelling that with 30 queued 16 MiB copies and a probe task:

                  probe wait, p50     p90
  thread pool     51-83 ms            52-87 ms
  this op         28-40 us            45 us - 0.6 ms

Userspace could split its queues instead (Seastar did), but on the ring
the copy also links with open/fsync/close, completes on the same CQ,
works with fixed files and can be cancelled: queued copies get
-ECANCELED, a running byte copy stops early with a short count. One
caveat: io-wq workers inherit a pinned submitter's CPU mask, which shows
up as ~3 ms tails, so pinned runtimes want IORING_REGISTER_IOWQ_AFF.

Questions I'd like opinions on:

 1. Should a short copy break an IOSQE_IO_LINK chain (as read/write/
    splice do, and as this patch does), or only errors? EOF on the
    source gives a short count in normal use.
 2. audit_skip: set as for the other data transfer ops, since the
    syscall is in no audit class. Right for an op that can allocate
    blocks?
 3. How should this fit with the thread identity handoff RFC? The issue
    path works inline or from io-wq unchanged; cheap reflinks look like
    a good fit for blocking inline issue, long byte copies less so.

Testing: the liburing test passes on xfs, btrfs, ext4, tmpfs and
NFSv4.2, on release and KASAN+lockdep kernels, and checks error parity
with copy_file_range(2). No new failures in the liburing suite. Base:
for-7.5/io_uring at ed5396dbee6e.

AI assistance (Documentation/process/generated-content.rst): v1 (patch,
test, man page, benchmarks and letter) was drafted with Claude, and the
v2 rebase and cleanups with Gemini. I reviewed all of it, and I'm
responsible for it.

---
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
Henrik Ma Johansson (1):
      io_uring: add support for copy_file_range

 include/uapi/linux/io_uring.h |  1 +
 io_uring/opdef.c              | 11 +++++++++
 io_uring/splice.c             | 57 +++++++++++++++++++++++++++++++++++++++++++
 io_uring/splice.h             |  3 +++
 4 files changed, 72 insertions(+)
---
base-commit: ed5396dbee6eee2c1f913d6bf747ba93a252706c
change-id: 20260927-cfr-rfc-3e136acaf64e

Best regards,
--  
Henrik Ma Johansson <dahankzter@gmail.com>


