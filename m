Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709856;
	b=KLKO6CjmnaNgy8W/9ZM1IaMMQgS8uxBk/nUrLmsGyKtyHzlaDBYf73yFkAiSeIXT94Dh
	 9UO9sIaUegvr6/9hwEnZClagn6cTjSvriMJ08CfJt4q3z6h3OUBztq7KwyWN+mUiDZ1yw
	 Y1IEhpdrgBftScBO7SEARjs0j/g7bug+ySV8Ok/fgtl9xRsWet1pItI6hZMEvRwyHOu5y
	 OD//nifWHaSmVUtFMTMil+gaI1lHm8mMD/fNlG+Av83FniOzxOtIaVyw49gK6iPv/etJn
	 VEfnzUUjRyh+YEiNWkWkQ4iELqrCWyz/Y9z4X+GDbbYczGTa76Crt5EUurE/4ZjU/0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709856;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CO-INDEX;
	bh=QGBZLhgpbMUjniOImV8HFKZz2mnZAnZqYJkqd1pByg0=;
	b=p1HD98saLn465kqt0nmCw498fBfq3tik5DOA1cm7TJ2LHqyOy+5bdMOdX/nKKNQRyklr
	 KieiZW9sZMhLGLyn3rQj0imIMyIyhcJZru5Mw6SOMpsRg/viTepw9MVbfO6PVWBVOOJQM
	 /juPjeliBb19h+AAtwq6Q/ueb0q6vvirxWbDe1TFxXW0Otmm7lmuXs2XozMi7RLkkSA16
	 i2Pz/kNLo/PWHTMrwLFz4O6XrqvYZVAf+xeSGD6xokj+OP773/Ylajk0xfWF47+mpMmHV
	 tHJltfYEMKlN8yegCLuAa6ELRAS4TasolQ7lhYwIBS4i4okp/5LJM+jwjpv0cbBWOOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailfence.com;
	spf=pass smtp.mailfrom=mailfence.com;
	dkim=pass header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=IVThJPfF;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D34B606A334;
	Tue,  8 Dec 2026 06:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D34B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailfence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailfence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=IVThJPfF
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id A75E2638;
	Tue,  8 Dec 2026 07:04:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796709852;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=QGBZLhgpbMUjniOImV8HFKZz2mnZAnZqYJkqd1pByg0=;
	b=IVThJPfFKLV2082edqA1nYevw/s3HiG4t1ya8Bmq4om/bHLTFrAP8EDHzU8c/5c/
	Grjcyyebz+/i/KojxOu0uCHp3Sv9ZB7qldpGjqo8xEVN5e3DQBkGws0l51Ja4m+l3PN
	sYEG4TXQjVSUoxDdamagW3kdZWMJ1mfAUIlxfNasvwuo6/UspCmYG+gv2Mg5XOTXpmY
	9LAeiHNhY7mKAwxC+Khjwh5wwaqO74QeM3mFxWVulYvDZ7CzENOriWO4y7A2RkYUpoQ
	3urnz/mUn4yRkxWG8LqEBg+x08rvvZj/VrdnfOnHcH3ZNkWpx72Uujal4C+Kgdpdcms
	mMw8n/D/+w==
Received: by smtp.mailfence.com with ESMTPSA ; Tue, 8 Dec 2026 07:04:11 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Kees Cook <kees@kernel.org>
Cc: Rik van Riel <riel@surriel.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Jann Horn <jannh@google.com>,
	Helge Deller <deller@gmx.de>,
	Justin Stitt <justinstitt@google.com>,
	Daniel Micay <danielmicay@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-hardening@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] selftests/exec: test the argument block's in-page offset
Date: Tue, 8 Dec 2026 07:04:12 +0100 (CET)
Message-ID: <20261208060257.644536-4-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208060257.644536-1-brianwitte@mailfence.com>
References: <20261208060257.644536-1-brianwitte@mailfence.com>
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
X-CO-INDEX: PCm1gBnHNfuvCCyl9NPA/MpYO/yRknbRfO+0INbL5lM=

The previous patch randomizes where the argv, envp and execfn strings
sit within their page, under the same rules as the rest of the address
space: random by default, fixed under ADDR_NO_RANDOMIZE unless the exec
is set-id.

Add the in-page offset of argv[0] as a region of the aslr test, so every
case checks it as well. Without the previous patch, its
random_by_default and setid_ignores_addr_no_randomize cases fail.

Signed-off-by: Brian Witte <brianwitte@mailfence.com>
---
 tools/testing/selftests/exec/aslr.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/exec/aslr.c b/tools/testing/selftests/exec/aslr.c
index 8fa5929dc612..81d57179552f 100644
--- a/tools/testing/selftests/exec/aslr.c
+++ b/tools/testing/selftests/exec/aslr.c
@@ -45,7 +45,7 @@
 #define ELF_RANDOMIZE	false
 #endif
 
-enum region { EXECUTABLE, LDSO, HEAP, ARGV_PAGE };
+enum region { EXECUTABLE, LDSO, HEAP, ARGV_PAGE, ARGV_OFFSET };
 
 struct sample {
 	unsigned long entry;	/* AT_ENTRY */
@@ -94,6 +94,12 @@ FIXTURE_VARIANT_ADD(aslr, argv_page) {
 	.min_randomize_va_space = 1,
 };
 
+/* The stack moves by whole pages; the strings move within their page. */
+FIXTURE_VARIANT_ADD(aslr, argv_offset) {
+	.region = ARGV_OFFSET,
+	.min_randomize_va_space = 1,
+};
+
 static int read_randomize_va_space(void)
 {
 	FILE *f = fopen("/proc/sys/kernel/randomize_va_space", "r");
@@ -159,6 +165,8 @@ static unsigned long placement(const struct sample *s, enum region region)
 		return s->heap;
 	case ARGV_PAGE:
 		return s->argv0 / sysconf(_SC_PAGESIZE);
+	case ARGV_OFFSET:
+		return s->argv0 % sysconf(_SC_PAGESIZE);
 	}
 	return 0;
 }
-- 
2.47.3

