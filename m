Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796883678;
	b=dSPvKoVUwXzwg+jkWgikoNv4/ySKQHIoemGV42OEROUh6bYD4pHHA6K/rAKYNx9v+JtF
	 RxYjxIK7hXeeWJP29RWF62uba2FZOaUtNhtWmX44CsXoqANSE7kBiuYCWhLxmW55KGGHl
	 SWWC4cp65SWNCPpOlkoNBZXduUZRgdHcpFPhqPUgPFCbQnwf2EZd3y7ef8uKjOfVdyMBn
	 T7JV9ltLTZsEzoYUab/cDtuBEwAlCfnbdY8QFIalfbcWR0Z3lV7tV5vecgrZu0cENayHc
	 J2wjt7j/AqJhhQKJjDIeJ/dPTPZlHhTfBmdVBO9YH/9+d0CmMQLEAn1wx8DIZvnYpAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883678;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jaMTV5zX0PIAiuhK706pc5SSpEkmxr31qNU70BT6xS0=;
	b=pTsagmi+R5WL91oUdam3WqzSuW0jmi2l2AfvSfTsRUyOpF5TXkxrm4vaWT3ShwX8rOhg
	 B9zaEIHEIUwemYYe6LMgoYgnmo4FtcOT95KjSdCaHJSDl7tg9ifMNkEZxASh3kjxrNUWa
	 YDu4jA0eS/+srANVpx5W5lnjeXwQr5JKUXf6rrlGlNcFAA3GjLG18CV0NXt9+tSbfMJG7
	 qlZaskDG3Fl1tF0wBl+83PEj1aJ4bN3sOltlaUwKE9+jxhKM/oCD01x+xfaRoChVe8RCB
	 Oa3t6mQrPeOaFiQaDEOVqDCye6NsScQpGfxdnGTrXfIoQlwVmuxK53t/2jNY57D4jkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U31EEHq0;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734F9606A339;
	Thu, 10 Dec 2026 06:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U31EEHq0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796883678;
	b=k36HiI8RhxwyJEWRe0UMj9kPP5PCytCxfpJT+6KTbekdfJxhEWGmTjX2QJhQ68BOVTrJ
	 1+ut3FoN2Yaip39OuVBIVw2p5qj3tIwmfAwTQlpqvaQ4roGaSiXckkJNvwMv7J9+QAnEF
	 dRV8RBcSWR+lO4SaQ64FPEqS2gzywq2fHIBViiPDMT61gsuVoTNoZQ0FIEkKIJKTGd8v3
	 QHKSvflir3ULL5S9MC1KC52zVU4ZC0xxKCKeB3AS42EWMORvRlUvHrs+OKAiVbCYvEWqi
	 r7WHkJzT/6v4DKN/a/NCiizXFU8W/OzsH9Lm0JMv34s80M1pmIWDfNGlHrDyNXo39bA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796883678;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jaMTV5zX0PIAiuhK706pc5SSpEkmxr31qNU70BT6xS0=;
	b=EdfXhTx0EP/ui7M/jheOKcKBNdbrnqj2SEPyso38i0XhywNxB7TfEWxH5kcLumbdHWgn
	 mDneSr/XBw4TFPiJWHUGvsdmNTqNdNdOGd3IMA4HJHBitNgfyFXmDXhZ/cuM0P2XMczGm
	 1iNwRlP0WFe1DvkYZsfpLSo2srbk7XHUcosMuAUEvhBVCRN66fH1sLZRA/D46bFQW4J77
	 gVsOPtFF+EnaUi3vrS/4rJ7bYuHjz/DYaDIyayRbnySgmyqV8WK832buovUda4ipX/zXp
	 8+/X2DmX/T3pQvE7tj0TouUdrxEaGyuZp/uFAjDrApDkkbxFCyCxecpP5/O3T7CIHSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A7AF1F00A07;
	Thu, 10 Dec 2026 06:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796883678;
	bh=jaMTV5zX0PIAiuhK706pc5SSpEkmxr31qNU70BT6xS0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U31EEHq0LUSSwqmWQuImhsl0okKyt9zjiNAa1qqKN25JpfQj2MDmFHaueIhCHSb5u
	 mZLB9+S9EaEYWYEVzYLb5Oyusxzq7L4VOw55CLmkh43ac8qBCnCvTtCmLsolb9nvYu
	 CgImg4GjWn2eLVw4M6uwBvx/zuAS1bwXdD4e6Gsxwi5ZYvCs5F4VE4Lj/v+SB5aBOx
	 Ab9dpWUzOjOqeL4G3MGgtyGPNYNsiGdHu3irtRogptInCZAnol3Hy2hqnsT2VeKeL0
	 8J0l0a7RZr5/c/T8o1R8v50L14P2x/VI56yt2CRumY/yUNzZNIoQvqA/cHqey/B9QS
	 0YcCfcWawb3OQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 17FBD51E0D;
	Thu, 10 Dec 2026 06:21:17 +0000 (UTC)
From: David Crawshaw via B4 Relay <devnull+david.exe.dev@kernel.org>
Date: Thu, 10 Dec 2026 06:21:11 +0000
Subject: [PATCH v2 2/3] selftests/fuse: test a write extending the file
 beside writeback of the EOF page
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
Message-Id: <20261210-b4-fuse-wt-eof-v2-2-9d4e15c43dae@exe.dev>
References: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
In-Reply-To: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev>
To: Miklos Szeredi <miklos@szeredi.hu>, 
 "Darrick J. Wong" <djwong@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 Joanne Koong <joannelkoong@gmail.com>, Shuah Khan <shuah@kernel.org>
Cc: fuse-devel@lists.linux.dev, linux-kselftest@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, regressions@lists.linux.dev, 
 Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>, 
 David Crawshaw <david@exe.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796883676; l=3427;
 i=david@exe.dev; s=20261127; h=from:subject:message-id;
 bh=qOOaxwLFrTNcXJw6jwuVCpa0ioptdiRJjfw7LoJ36Lo=;
 b=qQfoxQnBd1z8vh39+4Ve65hPNifdfbnP+M+2XLVwLA8CfUp1MZKAQNKeY+siFAzrGkw+CVc6r
 8FJ/UWPaxEuAzRr5fjrZAgrLCQms9hH/iZ/DOz/hJlPx6rrBlktLUjT
X-Developer-Key: i=david@exe.dev; a=ed25519;
 pk=eQfKiR9S2peqiHuuNGCAaWlxwP+RerhKT2wVxakCrjQ=
X-Endpoint-Received: by B4 Relay for david@exe.dev/20261127 with
 auth_id=1661
X-Original-From: David Crawshaw <david@exe.dev>
Reply-To: david@exe.dev
Content-Transfer-Encoding: 7bit

From: David Crawshaw <david@exe.dev>

Add a case to write_extend_eof_test: while a pwrite() that extends the
file inside its mmap-dirtied EOF page is held by the server, write that
page back with sync_file_range().  The written data must be in the page
cache afterwards, and on the server after fsync().

Written with an AI coding assistant (Shelley using Opus 5.5).

Signed-off-by: David Crawshaw <david@exe.dev>
---
 .../filesystems/fuse/write_extend_eof_test.c       | 71 ++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c b/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c
index d6d5de8dac2..cdefe459359 100644
--- a/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c
+++ b/tools/testing/selftests/filesystems/fuse/write_extend_eof_test.c
@@ -57,6 +57,8 @@ struct backing_file {
 struct server {
 	int fd;
 	unsigned int copy_ops;			/* FUSE_COPY_FILE_RANGE* seen */
+	uint64_t hold_off;			/* delay the WRITE at this offset */
+	int held;				/* ... and set this when it came */
 	struct backing_file file[2];		/* FILE_INO, SRC_INO */
 };
 
@@ -179,6 +181,13 @@ static void *server_thread(void *arg)
 			uint64_t off = in->offset;
 			uint32_t size = in->size;
 
+			/* Leave time for writeback while the write is pending. */
+			if (s->hold_off && off == s->hold_off &&
+			    !(in->write_flags & FUSE_WRITE_CACHE)) {
+				__atomic_store_n(&s->held, 1, __ATOMIC_SEQ_CST);
+				usleep(200 * 1000);
+			}
+
 			if (off < BACKING_SIZE) {
 				uint32_t c = size;
 
@@ -472,4 +481,66 @@ TEST_F(fuse, extend_into_eof_page_preserves_data)
 	free(rd);
 }
 
+struct writeback_args {
+	struct server *srv;
+	char *map;
+	int fd;
+	off_t base;
+	long page;
+};
+
+/* Once the extending WRITE is pending, dirty the EOF page and write it back. */
+static void *writeback_thread(void *arg)
+{
+	struct writeback_args *a = arg;
+	int i;
+
+	for (i = 0; i < 5000; i++) {
+		if (__atomic_load_n(&a->srv->held, __ATOMIC_SEQ_CST))
+			break;
+		usleep(1000);
+	}
+	a->map[a->page - 1] = 1;
+	sync_file_range(a->fd, a->base, a->page, SYNC_FILE_RANGE_WRITE);
+	return NULL;
+}
+
+/*
+ * Writeback of the mmap-dirtied EOF page that starts while a write extending
+ * the file within that page is in flight must not zero the written data:
+ * the write has copied it into the page cache, but i_size is only updated
+ * once the server has replied, and writeback zeroes the page past i_size.
+ */
+TEST_F(fuse, extend_beside_writeback)
+{
+	struct writeback_args a;
+	pthread_t t;
+	off_t base, wr;
+	char rd[4];
+
+	pollute_eof_tail(_metadata, self);
+	base = self->eof & ~(self->page - 1);
+	wr = self->eof + 100;			/* in the EOF page, past EOF */
+	ASSERT_LT(wr + 4, base + self->page);
+
+	a.srv = self->srv;
+	a.map = self->map;
+	a.fd = self->fd;
+	a.base = base;
+	a.page = self->page;
+	self->srv->hold_off = wr;
+	ASSERT_EQ(0, pthread_create(&t, NULL, writeback_thread, &a));
+
+	ASSERT_EQ(4, pwrite(self->fd, "data", 4, wr));
+	pthread_join(t, NULL);
+	ASSERT_EQ(1, self->srv->held);
+
+	ASSERT_EQ(4, pread(self->fd, rd, 4, wr));
+	ASSERT_EQ(0, memcmp(rd, "data", 4));
+
+	ASSERT_EQ(0, fsync(self->fd));
+	ASSERT_EQ(wr + 4, self->srv->file[0].size);
+	ASSERT_EQ(0, memcmp(self->srv->file[0].data + wr, "data", 4));
+}
+
 TEST_HARNESS_MAIN

-- 
2.43.0


