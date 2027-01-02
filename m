Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798903853;
	b=uKev8NXy2SEuhKWBU+KRUTly1GTjl/m+Yqh6HyJBrw06vkteStPLxlEIUovd0lvWVeWw
	 keTM1fpdMuQR+IFjU3pp+p27pmhFxoa8UX9YJ4XSwLqYP7EyT7hx8qW9eh12S3ww+3vmx
	 peyp+1CZl7jtNJyBe0Bbun+xvc/71YXJQ2KJCY4vywyhxSg66j1PI1Pl3ip1uLLHbQCes
	 0TqASN+9wEjREi7Dqcoy5PVD0+Sa1mBuMhF6uU7NHLw8DWEM7Uj1YW3MxDQvCkjEAFAIo
	 An1qg+WS6EI+P8UMb5itkPAnThufyyrSGUCg7G0T1w7L2uvC8cmPhKzWKNzr5zA+/Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798903853;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=pvIbfx5qnM8LudsGSizYX8zVhJD4TNFTArWwBffAKqc=;
	b=rTMH4n/V2tmBLLnDSn2cfih/+3rJqIRuOTXCYhqU/fgjxbI6crfDA3ClpBSRoAMWSQkU
	 KzKS0KnNgyFYtl6bnumzLn4bf3C4l9ZgEJjF55nvBTirWEatpZReDUC69X4rH2p0GLlFr
	 W/4g0RVQkJbR29SF3F5/CqfPpYepHRLvw3W3Ejp9VBpH+7qApNawuQq/Ap+z6I54HaG8n
	 twiCYEQzJTPhHzgFM7zqr+d8K1VuTJWC7vDHfqWfZO2E4in8AKej+gHayeuTrvLmkZrrS
	 fmaMLL0uYyAqbl/vEk3t4yBiDOVcxpOUctkxuYj49RzzFscQr2+5Bptbf2/zdmpk2Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wn10TA5U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C97060A262E;
	Sat,  2 Jan 2027 15:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wn10TA5U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798903852;
	b=qaISoRQx3XICXnSCZye+ValeLFCqj3NTEZn+scKrtUm4mqUVo6aeSS7jadR1r5DfM7pE
	 7Ht2F6gyeNvvWxRLQ/ArpVxBDdnyIx1/A7YMa/jOXgH68sWgyZbH/RvW6DHPmW+QyW0xv
	 VxdwDxArdCCHSv1HZ5fbe9IfbBrHzPzwo4GwaRpaVy49BPeGkDD+kjTdrUwCwVZ7KYCys
	 iPYqZPMrFUaYDhkL4zw1laCjMvvb8tUQ4wpasRuwWuNzWDI7taFcj8ljsDxf1XRFrPJEx
	 guWeoa0z78IF2f62T005woaM6QoIaMUp4viUqmaNh+OoI4eQ+y7YFxo+i1cX8U6oZNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798903852;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pvIbfx5qnM8LudsGSizYX8zVhJD4TNFTArWwBffAKqc=;
	b=wbeSK8O+rKpYVasKPYTLMoiRoQ02s47ao/n+N2etqhvb5NlFJw5XPHdKPn81yoEal4Ud
	 XnPRoe6nX3hdfAqgxY5OFuyM/fBzqT6Ee16apYuUyghUoqQ8jDoECKOhzKCHHzbIFGV3b
	 6bwdgLVYEs8TPp9fboZFe+bVW80Lov8g/uuylxHrqDMeaIsm5y4g/NQ77rms/JTxQeBci
	 9MGLqC5HMEkt6NgG9SVR1kAeZ7CPGcjawPafFnuuS3COGeU8Q6CB9L33Z759vHYiIiO0E
	 clnXtEcWvjFvVmK5ZXN4+tieQ5WWCBImcKOpsxDnO43pC5CcsLS6aWOh6oIvn+kVYhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7668B1F031F7;
	Sat,  2 Jan 2027 15:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798903852;
	bh=pvIbfx5qnM8LudsGSizYX8zVhJD4TNFTArWwBffAKqc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Wn10TA5U/W8/l1fwsg8Q85AJly8iYSM+ryPpr7FfR483ToYQ7PTBtHMApwpuhZCSA
	 awepF0NjbAg073lzvSE8k5SRzz1WdN3r57UxoyCF9VzsnHRKUrC9l6fgMJJxxirK3F
	 iGpPKcfl5nCCylRrtQhprtzKyNLKAoWTHy9SCALPbSfekX+TzvEoQjuEV2gtWNu6hx
	 7R2k/+Hat7y/zhZCKUcUp0bWEvAIF596Ju6K8iJeh4L+Mifs7lGbJ/XBcYNx/Buxn5
	 ww/3YzxFmyWSQP4MbUoNmF/jLLg4s66zf7DM8l41RzvrIL54Pj01yvR5bRxLYjbwIY
	 pQRAT4RcsLcGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F326A5962E;
	Sat,  2 Jan 2027 15:30:50 +0000 (UTC)
From: Artur Serhieiev via B4 Relay <devnull+as211303.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:30:50 +0000
Subject: [PATCH 7.3.y 05/11] exfat: drain dirty pages after forced shutdown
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
Message-Id: <20270102-exfat-data-loss-7-3-y-v1-5-8acfe1496b50@gmail.com>
References: <20270102-exfat-data-loss-7-3-y-v1-0-8acfe1496b50@gmail.com>
In-Reply-To: <20270102-exfat-data-loss-7-3-y-v1-0-8acfe1496b50@gmail.com>
To: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Sasha Levin <sashal@kernel.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Chi Zhiling <chizhiling@kylinos.cn>, 
 Youling Tang <tangyouling@kylinos.cn>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Christian Brauner <brauner@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, exfat@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Artur Serhieiev <as211303@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798903848; l=2754;
 i=as211303@gmail.com; s=20261221; h=from:subject:message-id;
 bh=xcFXDZhS7i37x6PK4gHNmxnBWc0hMw8YKqSQuvDntjI=;
 b=IheTdJGb4FbpifCCWmqUx8WsFmpQzj9QM3bXoVXNzGoRuu85QlqAggtp0NUXKDhAtQJSSVq/2
 k3NhJIx0BJNCH2YUfnwZ9LRWE0fIznd5xMJsyvZmVmzCp66ZEkB0CRN
X-Developer-Key: i=as211303@gmail.com; a=ed25519;
 pk=oseO+TYUSXnekPutnatxoBBHJQJtL3v6MiPDrEoNTVc=
X-Endpoint-Received: by B4 Relay for as211303@gmail.com/20261221 with
 auth_id=1955
X-Original-From: Artur Serhieiev <as211303@gmail.com>
Reply-To: as211303@gmail.com

From: Chi Zhiling <chizhiling@kylinos.cn>

commit 8948c0630bdde55574e8b47eaa8e587dadb6ae06 upstream.

A forced shutdown sets EXFAT_FLAGS_SHUTDOWN, after which
exfat_writepages() returns -EIO.  Pages dirtied before the shutdown can
then never be written back, so a writer throttled in
balance_dirty_pages() while extending valid_size sleeps forever.

Stuck stack:
  balance_dirty_pages+0x4f0/0xb40
  exfat_prepare_valid_range+0x43/0x140
  exfat_file_write_iter+0x413/0x520
  iter_file_splice_write+0x32d/0x5a0
  direct_splice_actor+0x51/0x270
  splice_direct_to_actor+0xf5/0x270
  do_splice_direct+0x76/0xc0
  vfs_copy_file_range+0x244/0x710
  __do_sys_copy_file_range+0xe6/0x240
  do_syscall_64+0x106/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f

Do not reject writeback up front.  Reject it per folio from
->writeback_range() instead: iomap then ends writeback and clears the
dirty state without issuing I/O, which lets the dirty limits drain and
unblocks the writer.

Write syscalls and page faults are still rejected in
exfat_file_write_iter() and exfat_page_mkwrite().  A write that is
already in progress may continue to dirty folios; writeback retires
them without I/O as described above.

Fixes: f761fcdd289d0 ("exfat: Implement sops->shutdown and ioctl")
Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Artur Serhieiev <as211303@gmail.com>
---
 fs/exfat/inode.c |  6 ------
 fs/exfat/iomap.c | 11 ++++++++---
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/fs/exfat/inode.c b/fs/exfat/inode.c
index 3f24e5bd3..87aed329c 100644
--- a/fs/exfat/inode.c
+++ b/fs/exfat/inode.c
@@ -283,12 +283,6 @@ static int exfat_writepages(struct address_space *mapping,
 		.wbc		= wbc,
 		.ops		= &exfat_writeback_ops,
 	};
-	int ret;
-
-	ret = exfat_emergency_state(mapping->host->i_sb);
-	if (unlikely(ret))
-		return ret;
-
 	return iomap_writepages(&wpc);
 }
 
diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
index e50ecbfbf..f07037c33 100644
--- a/fs/exfat/iomap.c
+++ b/fs/exfat/iomap.c
@@ -261,11 +261,16 @@ const struct iomap_ops exfat_write_iomap_ops = {
 static ssize_t exfat_writeback_range(struct iomap_writepage_ctx *wpc,
 		struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
 {
+	struct inode *inode = wpc->inode;
+	int error;
+
+	error = exfat_emergency_state(inode->i_sb);
+	if (unlikely(error))
+		return error;
+
 	if (offset < wpc->iomap.offset ||
 	    offset >= wpc->iomap.offset + wpc->iomap.length) {
-		int error;
-
-		error = __exfat_iomap_begin(wpc->inode, offset, len,
+		error = __exfat_iomap_begin(inode, offset, len,
 				0, &wpc->iomap, false);
 		if (error)
 			return error;

-- 
2.98.0


