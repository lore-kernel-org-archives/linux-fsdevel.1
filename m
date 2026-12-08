Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768660;
	b=lYAJDE6GDgFz/z8c9S8aPEairrCk39+xnXwHd5snTexDTOb1dYvqmLUDxT+SvmdDxFB3
	 IthWalgnQ8wnwbkPx1zrkDUSQnE9xrFh6mJhyuyZ9w/KEtTPWROVFuEqclPAWtCxLLHLt
	 4YoKAWc70IRFxuIdzObXhKeJK+l7B/2dfmsnEhp/kiU0r92p3gaQ5NVEZtvtdFsPPFdYz
	 uiNoTPbm5Eu1W8p6YWVKVP9flqoz/M7PLHW/tMiB+z+RNMpDGii1u3uHzfOTpviZPQl5f
	 x6Iv4BHT9PEFzcjLal43yIXnyrtOl63EoasfLH9beZVK+vcHDGVvehAIahW1y4msbEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768660;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zzjJ3TUGbLwI+iyb1zZ36OW3iQrhPvMPhdTWX3zWcS8=;
	b=GYywi+90SUhti6GcOgTDBWYxM7V6rTSY9oD6ae1MlYmBqBH2JhjUQruA3PIQ1UXFPgWd
	 7POkXUNT4y1FKQpmv5+0KuhNPEEvQQjkof+7UwrYbTG/w0VEGqRtUeqVVR79MCdSDmmqz
	 Y1ATCSc5rc0BAmiuJZ7BHXdyroSYG2hMVDWjIEFfoXY+up47+7XJJnSXlObY5T8aZHqx1
	 gyjSiS+d/kifeDH/BGO/wqS4qKn2VQ4ghJ8zbBpOmkx3750JdCjdvRCen59HQoD9J1lsu
	 NpNGwcYyTJltPzMBoBAGZGtuiatIfPOWPqOXYiCCtkg6juJKpsbnPd4/61t19vGFLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jmUFKLQG;
	arc=none smtp.remote-ip=95.215.58.17
Received: from mta1.migadu.com (out-17.mta1.migadu.com [95.215.58.17])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83AF606A33C
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 22:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B83AF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jmUFKLQG
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Olho/Ry8MUMnXovZb671riARVJr5dcRk+bTiQ+THh5g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796768657; v=1; x=1797373457;
 b=jmUFKLQGvYlP1yERAVZvg8cyuJ80t+qWwJlX9HiUS2vehACl60DYQGBcpffiEf/lM1uIQ/gF
 wtOXbrzoHTt2bVqgKd5fcz+d/QeTNOfWGpBcV/+bRehHkWgssww3up1Af+yC+zK25M/jBGJ5bjX
 TOwAYrdKdU8WRk6pXsFpvB1c=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id f9bce1fe69f40178;
	Tue, 08 Dec 2026 22:24:17 +0000
X-Mizu-Trace-ID: f9bce1fe69f40178
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Al Viro <viro@zeniv.linux.org.uk>,
	brauner@kernel.org,
	jack@suse.cz,
	gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	hawk@kernel.org,
	linux-fsdevel@vger.kernel.org,
	driver-core@lists.linux.dev,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	kas@kernel.org,
	harry@kernel.org
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH 2/3] seq_file: let the opener choose the first buffer size
Date: Tue,  8 Dec 2026 14:23:33 -0800
Message-ID: <20261208222408.67218-3-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208222408.67218-1-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The first read of a seq_file allocates a PAGE_SIZE buffer, and a record
that doesn't fit makes seq_read_iter() free it and try again with twice
the size.  sysfs_kf_seq_show() needs PAGE_SIZE for ->show(), and with a
smaller buffer it forces that overflow until the buffer has grown to
PAGE_SIZE.

Let the opener set the size of the first buffer and have sysfs ask for
PAGE_SIZE, so that the default can shrink without every sysfs read on
64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
seq_preallocate(), the buffer is still allocated by the first read or
seek, so sysfs files that are opened only for writing, or never read,
don't pay for it.

Since the first allocation now uses m->size when it is set, clear it when
growing the buffer fails.  Otherwise the next read would retry the size
that just failed, even for a record that fits the default buffer, and
fail again where it used to start over at PAGE_SIZE.

No functional change intended.

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 fs/seq_file.c            | 32 ++++++++++++++++++++------------
 fs/sysfs/file.c          | 10 ++++++++++
 include/linux/seq_file.h | 15 +++++++++++++++
 3 files changed, 45 insertions(+), 12 deletions(-)

diff --git a/fs/seq_file.c b/fs/seq_file.c
index a4644cdda7e646..f4acbb8f9f2d35 100644
--- a/fs/seq_file.c
+++ b/fs/seq_file.c
@@ -39,6 +39,14 @@ static void *seq_buf_alloc(unsigned long size)
 	return kvmalloc(size, GFP_KERNEL_ACCOUNT);
 }
 
+static char *seq_alloc_first_buf(struct seq_file *m)
+{
+	if (!m->size)
+		m->size = PAGE_SIZE;
+	m->buf = seq_buf_alloc(m->size);
+	return m->buf;
+}
+
 /**
  *	seq_open -	initialize sequential file
  *	@file: file we initialize
@@ -99,11 +107,8 @@ static int traverse(struct seq_file *m, loff_t offset)
 	if (!offset)
 		return 0;
 
-	if (!m->buf) {
-		m->buf = seq_buf_alloc(m->size = PAGE_SIZE);
-		if (!m->buf)
-			return -ENOMEM;
-	}
+	if (!m->buf && !seq_alloc_first_buf(m))
+		return -ENOMEM;
 	p = m->op->start(m, &m->index);
 	while (p) {
 		error = PTR_ERR(p);
@@ -137,7 +142,11 @@ static int traverse(struct seq_file *m, loff_t offset)
 	kvfree(m->buf);
 	m->count = 0;
 	m->buf = seq_buf_alloc(m->size <<= 1);
-	return !m->buf ? -ENOMEM : -EAGAIN;
+	if (!m->buf) {
+		m->size = 0;
+		return -ENOMEM;
+	}
+	return -EAGAIN;
 }
 
 /**
@@ -207,11 +216,8 @@ ssize_t seq_read_iter(struct kiocb *iocb, struct iov_iter *iter)
 	}
 
 	/* grab buffer if we didn't have one */
-	if (!m->buf) {
-		m->buf = seq_buf_alloc(m->size = PAGE_SIZE);
-		if (!m->buf)
-			goto Enomem;
-	}
+	if (!m->buf && !seq_alloc_first_buf(m))
+		goto Enomem;
 	// something left in the buffer - copy it out first
 	if (m->count) {
 		n = copy_to_iter(m->buf + m->from, m->count, iter);
@@ -244,8 +250,10 @@ ssize_t seq_read_iter(struct kiocb *iocb, struct iov_iter *iter)
 		kvfree(m->buf);
 		m->count = 0;
 		m->buf = seq_buf_alloc(m->size <<= 1);
-		if (!m->buf)
+		if (!m->buf) {
+			m->size = 0;
 			goto Enomem;
+		}
 		p = m->op->start(m, &m->index);
 	}
 	// EOF or an error
diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
index 02b98c109bbd1b..52be3f93e02b40 100644
--- a/fs/sysfs/file.c
+++ b/fs/sysfs/file.c
@@ -79,6 +79,12 @@ static int sysfs_kf_seq_show(struct seq_file *sf, void *v)
 	return 0;
 }
 
+static int sysfs_kf_seq_open(struct kernfs_open_file *of)
+{
+	seq_set_initial_size(of->seq_file, PAGE_SIZE);
+	return 0;
+}
+
 static ssize_t sysfs_kf_bin_read(struct kernfs_open_file *of, char *buf,
 				 size_t count, loff_t pos)
 {
@@ -224,6 +230,7 @@ static const struct kernfs_ops sysfs_file_kfops_empty = {
 };
 
 static const struct kernfs_ops sysfs_file_kfops_ro = {
+	.open		= sysfs_kf_seq_open,
 	.seq_show	= sysfs_kf_seq_show,
 };
 
@@ -232,6 +239,7 @@ static const struct kernfs_ops sysfs_file_kfops_wo = {
 };
 
 static const struct kernfs_ops sysfs_file_kfops_rw = {
+	.open		= sysfs_kf_seq_open,
 	.seq_show	= sysfs_kf_seq_show,
 	.write		= sysfs_kf_write,
 };
@@ -253,6 +261,7 @@ static const struct kernfs_ops sysfs_prealloc_kfops_rw = {
 };
 
 static const struct kernfs_ops sysfs_no_splice_kfops_ro = {
+	.open		= sysfs_kf_seq_open,
 	.seq_show	= sysfs_kf_seq_show,
 	.no_splice	= true,
 };
@@ -263,6 +272,7 @@ static const struct kernfs_ops sysfs_no_splice_kfops_wo = {
 };
 
 static const struct kernfs_ops sysfs_no_splice_kfops_rw = {
+	.open		= sysfs_kf_seq_open,
 	.seq_show	= sysfs_kf_seq_show,
 	.write		= sysfs_kf_write,
 	.no_splice	= true,
diff --git a/include/linux/seq_file.h b/include/linux/seq_file.h
index 834daff48b7da9..a74415e75214af 100644
--- a/include/linux/seq_file.h
+++ b/include/linux/seq_file.h
@@ -90,6 +90,21 @@ static inline void seq_commit(struct seq_file *m, int num)
 	}
 }
 
+/**
+ * seq_set_initial_size - set the size of the first buffer
+ * @m: the seq_file handle
+ * @size: buffer size in bytes
+ *
+ * For ->show() methods that want at least @size bytes of buffer from the
+ * start.  Call it from ->open().  The buffer is still allocated by the
+ * first read or seek.  No effect once the buffer has been allocated.
+ */
+static inline void seq_set_initial_size(struct seq_file *m, size_t size)
+{
+	if (!m->buf)
+		m->size = size;
+}
+
 /**
  * seq_setwidth - set padding width
  * @m: the seq_file handle
-- 
2.53.1-Meta

