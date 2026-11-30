Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024916;
	b=Zo+oprWa+oAhwGzXbzpqEyotDA8BN+6mrrzycDZCLWZTA2dHy5ceTFoJqkr3asaDFcII
	 ZEq9l06gMBHQ5OvvKm+5K11maWutecLCKXM8yeXdcDoQiXhGIgjlLICIdgvHXR2SjBIwu
	 9k48DIBxmQzXYY1AzM3tAtx+OGe/5mzYcflQmsO//O63BJVKwEwuZ9wiXtlmH85aJsYYG
	 ZNNgZ6LQVc3I0BAe1Bba5d7c/J5BcBnLC67W5fpxVvPhPFfID0jhPy/u1W/52F/30yna9
	 aXydTgTC50dMmaYFA1KWGJipfnEhuLJLus/LcQvf0jE0iKt6ZDFTvP7lu9BSryiSQqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024916;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=MZJFWx7WTcppz8FSHHV0U4LNgCHLiyXR4iYDkAfjt7k=;
	b=bXT4GO1I+QP8Y9arw9P/C/k3RVPs8Ge3zQVJ5zUrVlmRfCYy72cTjEerBqVAR5LIwv2h
	 tkpyRZRCaUp31JQYqUd8H9j5Mdo2JNRzSo5uOYFy8RwDHnPZzNIVtrpbpLTDYeGXhxM/l
	 E5dWsxj71LjZUKAAZVH+6U+pCuRmzXDPO+nCtEM7Yu5ndFXwEEncyTEbuM3l9ignwGIoS
	 xQn5lVBDgmQgSjd/ZekVAJcDysoea3lVFWrBsQ0x8ZTzobpH39mpuLTK/J4/QawGez2c8
	 w5Bv2IHW800jJcvJRU7pqRf9RrYMnhdY1nEw/XH0/QkT3RxY78W5XRnk6tacdr3PDLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qVuJPyjR;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B70D606A68C;
	Mon, 30 Nov 2026 07:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B70D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qVuJPyjR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=MZ
	JFWx7WTcppz8FSHHV0U4LNgCHLiyXR4iYDkAfjt7k=; b=qVuJPyjR1TuaTUQ1X7
	qGVHfvTHpzbOt1L1agMKFr99OfA9PfxzmJfMLK9otaVswCUr0Uijw3UlzKbzIawf
	22fM7/g4zeJ2ZsP9UHXeQ35ZXXc69DEHUvoA8g7D1j0k9h79KTvID4d8xPbfE5rx
	Ma6YLSwWD5heBvA5Te5bpo8A0=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3_+tAKg1r9PGrMA--.3871S2;
	Mon, 30 Nov 2026 15:48:17 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: slava@dubeyko.com
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] hfsplus: reorder complete combining runs for dentry keys
Date: Mon, 30 Nov 2026 07:48:16 +0000
Message-Id: <20261130074816.2537284-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <0e5898598e12940f4b33aebccabb6bd3a42565f2.camel@dubeyko.com>
References: <20261126160720.3007837-1-shawnq1@163.com> <0e5898598e12940f4b33aebccabb6bd3a42565f2.camel@dubeyko.com>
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
X-CM-TRANSID:_____wD3_+tAKg1r9PGrMA--.3871S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtryfKFyUAFWDXF45Kw18uFg_yoW3JrWkpF
	Wvqa13Kr4rWFnF934fWr4xXr90vwn3JFW5trs3Kr4rZa1UJF18tF4jka4UuFWDXrWkXrW5
	C3WYy3W7uan0gFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jc0edUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gG4xmsNKkFZMgAA3r

Hello,

Thanks for reviewing the patch and reporting the frame-size warnings.

The iterator still reorders a complete combining run. The refill routine is
now kept out of the caller's stack frame, and the KUnit test allocates its
two stored Unicode strings with KUnit-managed memory.

Two equivalent UTF-8 spellings with a 33-mark run could produce different
dentry hashes and comparisons, although HFS+ stores them in the same
canonical order. The regression test checks hashes, comparison, and stored
Unicode forms.

Tested on:
Tested source:  v7.3-23903-g7cd8495c0f162
compiler:       gcc (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0
QEMU:           QEMU emulator version 6.2.0

The x86-64 bzImage build completed with CONFIG_FRAME_WARN=1280 and
KCFLAGS=-Wframe-larger-than=1280. GCC reports stack usage of 1136 bytes in
hfsplus_compare_dentry(), 64 bytes in the refill routine, and 256 bytes in
the KUnit test. The hfsplus_unicode suite passed all 35 tests. The QEMU
reproducer found the alternate 33-mark spelling immediately after creation
(POS_BAD_AFTER_CREATE=1); the 31-mark control also passed. The unchanged
positive-only reproducer exits 1 on the fixed kernel after printing
ORACLE: NOT CONFIRMED. POS_BAD_AFTER_CREATE=1 confirms the alternate
spelling is found before remount, as expected for the fix. The reproducer
and image inputs are unchanged from v1.

Fixes: bbe5ebcbc006 ("hfsplus: canonicalize decomposed catalog names like fsck_hfs expects")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Keep the refill routine in a separate stack frame to reduce stack usage.
- Allocate the full-size KUnit Unicode buffers dynamically.

 fs/hfsplus/unicode.c      | 19 +++++-------
 fs/hfsplus/unicode_test.c | 73 +++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+), 12 deletions(-)

diff --git a/fs/hfsplus/unicode.c b/fs/hfsplus/unicode.c
index 59b8788a69a9e..840a115609aa0 100644
--- a/fs/hfsplus/unicode.c
+++ b/fs/hfsplus/unicode.c
@@ -577,21 +577,15 @@ int hfsplus_asc2uni(struct super_block *sb,
 EXPORT_SYMBOL_IF_KUNIT(hfsplus_asc2uni);
 
 /*
- * Maximum length of a single maximal run of nonzero-combining-class code
- * units that hfsplus_decompose_iter_next() below will canonically
- * reorder. Every code unit with combining class 0 starts a new run, so
- * this only bounds how many *consecutive* combining marks between two
- * base characters get sorted - real text, and even deliberately
- * adversarial "Zalgo" text, essentially never approaches this. Keeping
- * it small means hfsplus_hash_dentry() and hfsplus_compare_dentry() only
- * ever need a tiny amount of lookahead state, rather than buffering an
- * entire (up to 255-unit) name.
+ * A maximal combining run can contain every code unit in an HFS+ catalog
+ * name. Keep the iterator limit aligned with the name limit so it can
+ * reorder the complete run like hfsplus_decompose_str().
  */
-#define HFSPLUS_CCC_RUN_MAX 32
+#define HFSPLUS_CCC_RUN_MAX HFSPLUS_MAX_STRLEN
 
 /*
  * Iterator that produces the canonically-ordered, decomposed code units
- * of a Linux name one at a time, without materializing the whole name.
+ * of a Linux name one combining run at a time.
  * hfsplus_hash_dentry() and hfsplus_compare_dentry() use this so that
  * hashing and comparison always agree with what hfsplus_asc2uni() would
  * actually store, while still comparing lazily (stopping at the first
@@ -630,7 +624,8 @@ static void hfsplus_decompose_iter_init(struct hfsplus_decompose_iter *it,
  * we know the class of the first unit it produces, so decoding it is
  * speculative until that's decided.
  */
-static bool hfsplus_decompose_iter_refill(struct hfsplus_decompose_iter *it)
+static noinline_for_stack bool
+hfsplus_decompose_iter_refill(struct hfsplus_decompose_iter *it)
 {
 	it->run_pos = 0;
 	it->run_len = 0;
diff --git a/fs/hfsplus/unicode_test.c b/fs/hfsplus/unicode_test.c
index a683c6d5fc221..9a50e3fcb7764 100644
--- a/fs/hfsplus/unicode_test.c
+++ b/fs/hfsplus/unicode_test.c
@@ -1479,6 +1479,78 @@ static void hfsplus_hash_dentry_combining_reorder_test(struct kunit *test)
 	free_mock_sb(mock_sb);
 }
 
+static void hfsplus_dentry_combining_reorder_long_test(struct kunit *test)
+{
+	static const char acute[] = "\xcc\x81";
+	static const char dot_below[] = "\xcc\x96";
+	enum { NR_ACUTE = 32, NAME_LEN = 1 + (NR_ACUTE + 1) * 2 + 1 };
+	char acute_first[NAME_LEN], dot_first[NAME_LEN];
+	struct hfsplus_unistr *stored1, *stored2;
+	struct test_mock_sb *mock_sb;
+	struct qstr str1, str2;
+	char *p;
+	int i, result;
+
+	mock_sb = setup_mock_sb();
+	KUNIT_ASSERT_NOT_NULL(test, mock_sb);
+
+	stored1 = kunit_kzalloc(test, sizeof(*stored1), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, stored1);
+	stored2 = kunit_kzalloc(test, sizeof(*stored2), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, stored2);
+
+	setup_mock_dentry(&mock_sb->sb);
+	mock_sb->nls.char2uni = test_char2uni_utf8;
+
+	p = acute_first;
+	*p++ = 'e';
+	for (i = 0; i < NR_ACUTE; i++) {
+		memcpy(p, acute, sizeof(acute) - 1);
+		p += sizeof(acute) - 1;
+	}
+	memcpy(p, dot_below, sizeof(dot_below) - 1);
+	p += sizeof(dot_below) - 1;
+	*p = '\0';
+
+	p = dot_first;
+	*p++ = 'e';
+	memcpy(p, dot_below, sizeof(dot_below) - 1);
+	p += sizeof(dot_below) - 1;
+	for (i = 0; i < NR_ACUTE; i++) {
+		memcpy(p, acute, sizeof(acute) - 1);
+		p += sizeof(acute) - 1;
+	}
+	*p = '\0';
+
+	create_qstr(&str1, acute_first);
+	create_qstr(&str2, dot_first);
+	result = hfsplus_hash_dentry(&test_dentry, &str1);
+	KUNIT_ASSERT_EQ(test, 0, result);
+	result = hfsplus_hash_dentry(&test_dentry, &str2);
+	KUNIT_ASSERT_EQ(test, 0, result);
+	KUNIT_EXPECT_EQ(test, str1.hash, str2.hash);
+
+	KUNIT_EXPECT_EQ(test, 0,
+			hfsplus_compare_dentry(&test_dentry, str1.len,
+					       str1.name, &str2));
+
+	result = hfsplus_asc2uni(&mock_sb->sb, stored1, HFSPLUS_MAX_STRLEN,
+				 str1.name, str1.len, HFS_REGULAR_NAME);
+	KUNIT_ASSERT_EQ(test, 0, result);
+	result = hfsplus_asc2uni(&mock_sb->sb, stored2, HFSPLUS_MAX_STRLEN,
+				 str2.name, str2.len, HFS_REGULAR_NAME);
+	KUNIT_ASSERT_EQ(test, 0, result);
+	KUNIT_EXPECT_EQ(test, be16_to_cpu(stored1->length),
+			be16_to_cpu(stored2->length));
+	KUNIT_EXPECT_EQ(test, 34, be16_to_cpu(stored1->length));
+	KUNIT_EXPECT_EQ(test,
+			memcmp(stored1->unicode, stored2->unicode,
+			       be16_to_cpu(stored1->length) * sizeof(stored1->unicode[0])),
+			0);
+
+	free_mock_sb(mock_sb);
+}
+
 /* Test hfsplus_compare_dentry basic functionality */
 static void hfsplus_compare_dentry_basic_test(struct kunit *test)
 {
@@ -1880,6 +1952,7 @@ static struct kunit_case hfsplus_unicode_test_cases[] = {
 	KUNIT_CASE(hfsplus_hash_dentry_consistency_test),
 	KUNIT_CASE(hfsplus_hash_dentry_edge_cases_test),
 	KUNIT_CASE(hfsplus_hash_dentry_combining_reorder_test),
+	KUNIT_CASE(hfsplus_dentry_combining_reorder_long_test),
 	KUNIT_CASE(hfsplus_compare_dentry_basic_test),
 	KUNIT_CASE(hfsplus_compare_dentry_casefold_test),
 	KUNIT_CASE(hfsplus_compare_dentry_special_chars_test),
-- 
2.34.1

