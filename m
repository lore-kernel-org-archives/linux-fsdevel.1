Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363020;
	b=KO4CttfekiKpp+20oXGWxkJX7dsI7ZhFhnb7yme2NqOO831lC3Uqta63Uf3ejk0CYIy2
	 Zh41k/cUkCfJP3PLlugzD90J4/i1ZD7t7jmTMZh1w4T+zgCjvvCp31lvlrwfaVW20woA9
	 xEGLgbMcaHNh8eAIn+ww3YAId5CAIBw/4l4kKChl/1HOYdlILkLLO4YzvpgZvu+be56Zf
	 0MaRrSP0zeKTc4WXCmpjsUQBNeGhxFiHuyumR0x7VZtnLHYebhyXzuPzAGw7q5Ijv/U/B
	 TTsXXKE7V3r1dcyqiqQGXQGYemM6Cf0pwWk+wEwvW+iaQDYfInQMkgCWy52bsOwLyEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363020;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WbqBMKWkoSGfhYGzouLGROIsoj3P/f0BnNV4umcBdzc=;
	b=QlqswIfAbvYlmdFcrqaX3qGicubTQ6t/4w6KpsRXD7mcnSwYA67YctfaeWAXmFdXpCaZ
	 I4xS53maTZCXqWExaeXuT0GlqlBPUSyY/wKhLXmbiJ3Ui6OV+cdKnHorfh2PbXy5wkxTS
	 3VV1NoDuCPC8wLJid5E9ztrZoDHiJ+5K/BYhiyqFoap+EE0W1y0ZCGpXAmrh/42Ci4sLX
	 LoriSriXOUmdN2SWIDO/y3C9r2MnCtVqxir3fgecGsjLfbfPgxa22I/UL9qz6C1bogu3j
	 i/Vy1OKN9kr3A/RRRwqeP5IfqRw8PGkTUqVWRmzSRifqBVxv48Ke5U3j5/5XVF8fE2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b="M/2W3/jR";
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Zlko4Q1o;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC25606A32C
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 05:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC25606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=M/2W3/jR;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Zlko4Q1o
DKIM2-Signature: i=1; m=1; t=1796363018; d=talkjune.com; mf=PGIxYXVqeGp6
	cmtzcW41dmM1bndka2NtZXdvaWJzaHY0ZGgzaXE1anphcnkyNmIyNm5mbGFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:gaTzyj/sh8mNwh2Sg+l/4EFQb5PhBuQsL3sdW3S0xaIZE4LAlDH0
	9oTbKRXtbyeP2z9RtzxBzl2xq7j7yLy38ftpRUI1ipSumUpzj6jZomYUKjyt+Y3M2Rdt+h79
	4iJJwygi4GpDhNYQwU3XjDnBLqIHiyXth6CQ6E+r1P6q4cVLIP92bap2bxkF6Kc6LIp4mT+b
	4tZPO6CVyvbOstJpn+54jSfolAJ2Ux51FCCeW3dgJqlSXiAPTZcqHrSPX1kO6UoH97d/T/fO
	g8rWO6vlHthVkideeZr02sXwj8oItPKSwZrXTiXFEkj4cmsC3lfuNdaUk+IjmkLrYbQUSxDv
	sA==;
Message-Instance: m=1; h=sha256:kNA6CgQQzba4esZCrYhdiyMDYw/zFckeEk8PMp6M
	hNQ=:/P0x+osS3AZ80idI9dd2KTSjI5plqP7svtAP/hP9838=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796363018; x=1796967818; bh=
	WbqBMKWkoSGfhYGzouLGROIsoj3P/f0BnNV4umcBdzc=; b=M/2W3/jRHancrRwhGM59GZ22Ua7
	s6h8Zn6n9keFc1XHpytPst+XSoVKWU5YOVn/09y4tzXk2wzfUzdmBFBEAg7NSmlYqsqDf5+BhDD
	AT9yf+PfuZmZIaPkybUEKewhgEzPnVu/55J8EdVHZgDShpmO6GG/aVjUWoYOO73ayVRhNRdBO5T
	Am6MCn8B8y7JSmV2qYX8r/Idp6xz8oVB+xOXzQFDJCy7Jn0cx+6EicmB3CCA9D7ZzpmDyNE0bkO
	RCxzWCdH6AoWq9GIh155G2teEUkTgvO67AUcMr4vyZYMLXeYdezN9BTnBQ2uePVDtjaq2HWeWKE
	YLA5jheLu4Iv1hg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796363018; x=1796967818; bh=
	WbqBMKWkoSGfhYGzouLGROIsoj3P/f0BnNV4umcBdzc=; b=Zlko4Q1oROdFn5VDWAzO0eWuDzj
	1IZhd5sFh5O1EAhmHbHSF8eqgVTsZI5b7oZncba7+rrDQRpA3hVwqRPK+P81HP78PvCSC76vIKd
	bL6Hh/GchP1WyeFMnZpXrKjbMvTzzVkCFU+VLZogpAskk2m3UQRm+tDeHBJb6OcsZI9wOR5L1aU
	fC/McnekzQjh3tGj66f+hlezl+t0ismx22cVwUJ3N2paIfxibH48IS0PgSS2wnh+ypaKLga28gY
	CuFFz1Q9xpy3pw4CBV5O+b29B22z2o4jmXZCU05+zQarWQoCbDLqiwyBlZeI3NUQmVo7HqXIRLu
	+UkMmZ80odGmTvA==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <s93YYu5R4Y8kH1TwcUfsamWPkQz0o0uQicYP@talkjune.com>
Date: Fri, 04 Dec 2026 05:43:34 +0000
Subject: [PATCH 3/3] hfs: add KUnit tests for b-tree node operations
To: "Viacheslav Dubeyko" <slava@dubeyko.com>, "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>, "Yangtao
 Li" <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjnu@talkjune.com>
References: <MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjnu@talkjune.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Add a KUnit suite for hfs_bnode_write(), hfs_bnode_clear(),
hfs_bnode_copy() and hfs_bnode_move() on 32 KiB nodes, with ranges
that cross page boundaries and reach the end of the node, checking the
node's contents page by page.  The first page of each test node is the
start of a higher-order allocation, so an operation that runs off the
end of node->page[0] lands in the test's own guard pages, which are
checked, instead of in other memory.  Without the multi-page fix all
four cases fail on systems with 4 KiB pages.

Export the helpers with EXPORT_SYMBOL_IF_KUNIT(), as the existing HFS
tests do for string.c and inode.c.

Found and written with an LLM coding assistant.

Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 fs/hfs/Makefile     |   2 +-
 fs/hfs/bnode.c      |   8 ++
 fs/hfs/bnode_test.c | 293 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 302 insertions(+), 1 deletion(-)
 create mode 100644 fs/hfs/bnode_test.c

diff --git a/fs/hfs/Makefile b/fs/hfs/Makefile
index be68c5305f..c19138944f 100644
--- a/fs/hfs/Makefile
+++ b/fs/hfs/Makefile
@@ -10,4 +10,4 @@ hfs-objs :=3D bitmap.o bfind.o bnode.o brec.o btree.o \
             part_tbl.o string.o super.o sysdep.o trans.o
=20
 # KUnit tests
-obj-$(CONFIG_HFS_KUNIT_TEST) +=3D string_test.o hfs_time_test.o
+obj-$(CONFIG_HFS_KUNIT_TEST) +=3D string_test.o hfs_time_test.o bnode_test=
.o
diff --git a/fs/hfs/bnode.c b/fs/hfs/bnode.c
index d12be972ce..d1d61d7f46 100644
--- a/fs/hfs/bnode.c
+++ b/fs/hfs/bnode.c
@@ -12,6 +12,7 @@
 #include <linux/pagemap.h>
 #include <linux/slab.h>
 #include <linux/swap.h>
+#include <kunit/visibility.h>
=20
 #include "btree.h"
=20
@@ -54,6 +55,7 @@ void hfs_bnode_read(struct hfs_bnode *node, void *buf, u3=
2 off, u32 len)
 		off =3D 0; /* page offset only applies to the first page */
 	}
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_read);
=20
 u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off)
 {
@@ -62,6 +64,7 @@ u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off)
 	hfs_bnode_read(node, &data, off, 2);
 	return be16_to_cpu(data);
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_read_u16);
=20
 u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off)
 {
@@ -131,6 +134,7 @@ void hfs_bnode_write(struct hfs_bnode *node, void *buf,=
 u32 off, u32 len)
 		off =3D 0; /* page offset only applies to the first page */
 	}
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_write);
=20
 void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data)
 {
@@ -138,6 +142,7 @@ void hfs_bnode_write_u16(struct hfs_bnode *node, u32 of=
f, u16 data)
 	// optimize later...
 	hfs_bnode_write(node, &v, off, 2);
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_write_u16);
=20
 void hfs_bnode_write_u8(struct hfs_bnode *node, u32 off, u8 data)
 {
@@ -184,6 +189,7 @@ void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u=
32 len)
 		off =3D 0; /* page offset only applies to the first page */
 	}
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_clear);
=20
 /* Number of bytes from @off to the end of the page that contains @off */
 static inline u32 hfs_bnode_page_tail(u32 off)
@@ -246,6 +252,7 @@ void hfs_bnode_copy(struct hfs_bnode *dst_node, u32 dst,
 		len -=3D chunk;
 	}
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_copy);
=20
 void hfs_bnode_move(struct hfs_bnode *node, u32 dst, u32 src, u32 len)
 {
@@ -284,6 +291,7 @@ void hfs_bnode_move(struct hfs_bnode *node, u32 dst, u3=
2 src, u32 len)
 		}
 	}
 }
+EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_move);
=20
 void hfs_bnode_dump(struct hfs_bnode *node)
 {
diff --git a/fs/hfs/bnode_test.c b/fs/hfs/bnode_test.c
new file mode 100644
index 0000000000..9c34df76a0
--- /dev/null
+++ b/fs/hfs/bnode_test.c
@@ -0,0 +1,293 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for HFS b-tree node operations
+ *
+ * A b-tree node can be larger than a page (up to HFS_NODE_MXSZ bytes).
+ * The tests check that reads, writes, clears, copies and moves reach the
+ * right page of such a node.  The first page of every test node is the
+ * first page of a higher-order allocation, so an operation that runs off
+ * the end of node->page[0] lands in the test's own guard pages, which are
+ * checked, instead of corrupting other memory.
+ */
+
+#include <kunit/test.h>
+#include <linux/gfp.h>
+#include <linux/highmem.h>
+#include <linux/mm.h>
+#include <linux/overflow.h>
+#include <linux/string.h>
+#include "btree.h"
+
+#define TEST_NODE_SIZE		HFS_NODE_MXSZ
+
+struct hfs_bnode_test_node {
+	struct hfs_bnode *node;
+	struct page *block;
+	unsigned int order;
+};
+
+static void hfs_bnode_test_free(void *data)
+{
+	struct hfs_bnode_test_node *t =3D data;
+	u32 i;
+
+	for (i =3D 1; i < t->node->tree->pages_per_bnode; i++)
+		if (t->node->page[i])
+			__free_page(t->node->page[i]);
+	__free_pages(t->block, t->order);
+}
+
+static struct hfs_btree *hfs_bnode_test_tree(struct kunit *test)
+{
+	struct hfs_btree *tree;
+
+	tree =3D kunit_kzalloc(test, sizeof(*tree), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, tree);
+	tree->node_size =3D TEST_NODE_SIZE;
+	tree->pages_per_bnode =3D DIV_ROUND_UP(TEST_NODE_SIZE, PAGE_SIZE);
+
+	return tree;
+}
+
+static struct hfs_bnode_test_node *hfs_bnode_test_alloc(struct kunit *test,
+							struct hfs_btree *tree)
+{
+	struct hfs_bnode_test_node *t;
+	struct hfs_bnode *node;
+	u32 i;
+
+	t =3D kunit_kzalloc(test, sizeof(*t), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, t);
+	node =3D kunit_kzalloc(test, struct_size(node, page, tree->pages_per_bnod=
e),
+			     GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, node);
+	node->tree =3D tree;
+	t->node =3D node;
+
+	t->order =3D get_order(TEST_NODE_SIZE);
+	t->block =3D alloc_pages(GFP_KERNEL | __GFP_ZERO, t->order);
+	KUNIT_ASSERT_NOT_NULL(test, t->block);
+	node->page[0] =3D t->block;
+	for (i =3D 1; i < tree->pages_per_bnode; i++) {
+		node->page[i] =3D alloc_page(GFP_KERNEL | __GFP_ZERO);
+		if (!node->page[i])
+			break;
+	}
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, hfs_bnode_test_free, t));
+	KUNIT_ASSERT_EQ(test, i, tree->pages_per_bnode);
+
+	return t;
+}
+
+/* Offset of the first byte that differs, or @len */
+static u32 hfs_bnode_test_diff(const u8 *a, const u8 *b, u32 len)
+{
+	u32 i;
+
+	for (i =3D 0; i < len; i++)
+		if (a[i] !=3D b[i])
+			break;
+
+	return i;
+}
+
+/* Check the node's contents page by page, and that the guard pages are un=
touched */
+static void hfs_bnode_test_check(struct kunit *test, struct hfs_bnode_test=
_node *t,
+				 const u8 *expected)
+{
+	struct hfs_bnode *node =3D t->node;
+	u32 size =3D node->tree->node_size;
+	u32 i, len, written;
+	u8 *buf;
+	void *p;
+
+	buf =3D kunit_kzalloc(test, size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, buf);
+	for (i =3D 0; i * PAGE_SIZE < size; i++) {
+		len =3D min_t(u32, size - i * PAGE_SIZE, PAGE_SIZE);
+		memcpy_from_page(buf + i * PAGE_SIZE, node->page[i], 0, len);
+	}
+	i =3D hfs_bnode_test_diff(buf, expected, size);
+	KUNIT_EXPECT_EQ_MSG(test, i, size, "node contents differ at offset %u", i=
);
+
+	for (i =3D 1, written =3D 0; i < (1U << t->order); i++) {
+		p =3D kmap_local_page(t->block + i);
+		if (memchr_inv(p, 0, PAGE_SIZE))
+			written++;
+		kunmap_local(p);
+	}
+	KUNIT_EXPECT_EQ_MSG(test, written, 0, "%u guard pages were written", writ=
ten);
+	kunit_kfree(test, buf);
+}
+
+/*
+ * An offset in the node that is a page boundary when nodes span several
+ * pages, and a valid offset otherwise
+ */
+static u32 hfs_bnode_test_boundary(struct hfs_btree *tree)
+{
+	return min_t(u32, PAGE_SIZE, tree->node_size / 2);
+}
+
+static u8 *hfs_bnode_test_pattern(struct kunit *test, u32 size, u8 seed)
+{
+	u8 *buf;
+	u32 i;
+
+	buf =3D kunit_kmalloc(test, size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, buf);
+	for (i =3D 0; i < size; i++)
+		buf[i] =3D seed + i * 7 + (i >> 8);
+
+	return buf;
+}
+
+/* Write a few ranges, including ones crossing page boundaries and the nod=
e's end */
+static void hfs_bnode_write_test(struct kunit *test)
+{
+	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
+	struct hfs_bnode_test_node *t =3D hfs_bnode_test_alloc(test, tree);
+	u32 size =3D tree->node_size;
+	u32 pb =3D hfs_bnode_test_boundary(tree);
+	const struct { u32 off, len; } ranges[] =3D {
+		{ 0, sizeof(struct hfs_bnode_desc) },
+		{ pb - 3, 7 },
+		{ size / 2 - 100, 300 },
+		{ size - 6, 6 },
+	};
+	u8 *expected, *data, *buf;
+	u32 i;
+
+	expected =3D kunit_kzalloc(test, size, GFP_KERNEL);
+	buf =3D kunit_kzalloc(test, size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, expected);
+	KUNIT_ASSERT_NOT_NULL(test, buf);
+	data =3D hfs_bnode_test_pattern(test, size, 0x11);
+
+	for (i =3D 0; i < ARRAY_SIZE(ranges); i++) {
+		hfs_bnode_write(t->node, data, ranges[i].off, ranges[i].len);
+		memcpy(expected + ranges[i].off, data, ranges[i].len);
+
+		hfs_bnode_read(t->node, buf, ranges[i].off, ranges[i].len);
+		KUNIT_EXPECT_MEMEQ_MSG(test, buf, data, ranges[i].len,
+				       "read back at offset %u", ranges[i].off);
+	}
+
+	/* the record offset at the end of the node */
+	hfs_bnode_write_u16(t->node, size - 2, 0x1234);
+	expected[size - 2] =3D 0x12;
+	expected[size - 1] =3D 0x34;
+	KUNIT_EXPECT_EQ(test, 0x1234, hfs_bnode_read_u16(t->node, size - 2));
+
+	hfs_bnode_test_check(test, t, expected);
+}
+
+static void hfs_bnode_clear_test(struct kunit *test)
+{
+	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
+	struct hfs_bnode_test_node *t =3D hfs_bnode_test_alloc(test, tree);
+	u32 size =3D tree->node_size;
+	u32 pb =3D hfs_bnode_test_boundary(tree);
+	u8 *expected;
+
+	expected =3D hfs_bnode_test_pattern(test, size, 0x5a);
+	hfs_bnode_write(t->node, expected, 0, size);
+	hfs_bnode_test_check(test, t, expected);
+
+	hfs_bnode_clear(t->node, pb - 5, 10);
+	memset(expected + pb - 5, 0, 10);
+	hfs_bnode_test_check(test, t, expected);
+
+	hfs_bnode_clear(t->node, size / 4 + 1, size / 2);
+	memset(expected + size / 4 + 1, 0, size / 2);
+	hfs_bnode_test_check(test, t, expected);
+
+	/* what hfs_bnode_put() does for a deleted node */
+	hfs_bnode_clear(t->node, 0, size);
+	memset(expected, 0, size);
+	hfs_bnode_test_check(test, t, expected);
+}
+
+static void hfs_bnode_copy_test(struct kunit *test)
+{
+	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
+	struct hfs_bnode_test_node *src =3D hfs_bnode_test_alloc(test, tree);
+	struct hfs_bnode_test_node *dst =3D hfs_bnode_test_alloc(test, tree);
+	u32 size =3D tree->node_size;
+	u32 pb =3D hfs_bnode_test_boundary(tree);
+	const struct { u32 dst, src, len; } copies[] =3D {
+		{ 14, pb - 10, 300 },
+		{ size - 600, 100, 600 },
+		{ pb + 1, 3, size / 2 - 2 },
+		{ 3, 5, size - 8 },
+	};
+	u8 *data, *expected;
+	u32 i;
+
+	data =3D hfs_bnode_test_pattern(test, size, 0x21);
+	hfs_bnode_write(src->node, data, 0, size);
+	hfs_bnode_test_check(test, src, data);
+
+	expected =3D kunit_kzalloc(test, size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, expected);
+	for (i =3D 0; i < ARRAY_SIZE(copies); i++) {
+		hfs_bnode_copy(dst->node, copies[i].dst, src->node, copies[i].src,
+			       copies[i].len);
+		memcpy(expected + copies[i].dst, data + copies[i].src, copies[i].len);
+		hfs_bnode_test_check(test, dst, expected);
+	}
+	hfs_bnode_test_check(test, src, data);
+}
+
+static void hfs_bnode_move_test(struct kunit *test)
+{
+	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
+	struct hfs_bnode_test_node *t =3D hfs_bnode_test_alloc(test, tree);
+	u32 size =3D tree->node_size;
+	u32 pb =3D hfs_bnode_test_boundary(tree);
+	const struct { u32 dst, src, len; } moves[] =3D {
+		/* overlapping, towards the end (hfs_brec_insert()) */
+		{ 102, 100, size - 200 },
+		{ pb + 6, pb - 6, size / 2 - 6 },
+		/* overlapping, towards the start (hfs_brec_remove()) */
+		{ 100, 102, size - 200 },
+		{ pb - 6, pb + 6, size / 2 - 6 },
+		/* disjoint */
+		{ size / 2 + 3, 14, size / 2 - 20 },
+		{ 14, size / 2 + 3, size / 2 - 20 },
+		/* within one page */
+		{ 16, 14, 2 },
+	};
+	u8 *expected;
+	u32 i;
+
+	expected =3D hfs_bnode_test_pattern(test, size, 0x37);
+	hfs_bnode_write(t->node, expected, 0, size);
+
+	for (i =3D 0; i < ARRAY_SIZE(moves); i++) {
+		hfs_bnode_move(t->node, moves[i].dst, moves[i].src, moves[i].len);
+		memmove(expected + moves[i].dst, expected + moves[i].src,
+			moves[i].len);
+		hfs_bnode_test_check(test, t, expected);
+	}
+}
+
+static struct kunit_case hfs_bnode_test_cases[] =3D {
+	KUNIT_CASE(hfs_bnode_write_test),
+	KUNIT_CASE(hfs_bnode_clear_test),
+	KUNIT_CASE(hfs_bnode_copy_test),
+	KUNIT_CASE(hfs_bnode_move_test),
+	{}
+};
+
+static struct kunit_suite hfs_bnode_test_suite =3D {
+	.name =3D "hfs_bnode",
+	.test_cases =3D hfs_bnode_test_cases,
+};
+
+kunit_test_suite(hfs_bnode_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for HFS b-tree node operations");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
--=20
2.53.0


