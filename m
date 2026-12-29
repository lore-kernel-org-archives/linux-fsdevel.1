Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519580;
	b=oBdPoXTowYgEfVSUti7lRBLM89IbmeIIz1Z6BY+BcVbrrRN3yNz4SWVu69DWsC/HJrpt
	 vhD978VnKCFpDRfiVXj9MBq8I1dAhE8k3G1FplCCJtyBeOfV/7kYfk3goLi4uhD6BkqDx
	 up+mt7cO19DDZxAKJQoTzK4KCjR/R4FAovf756hQdRZbTMqIheUJyMVl0df5sJActS35Z
	 /ynKlcyItwTQvbsJF8zIqlG/p7StyhMSiX8+ThZuof4snrc2v/lJz9Tm++1QtHUcZXXQV
	 9Y1ZrsY6QXsbOUqnnvN6l4WmJBGpKy5tTwSNMY4cRl4U4R68B+WKLeupWeDBtNr3DLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519580;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mLAWLtJjr/bE9nlPvhnE4GXwPzCgPgXPbFY1GYv0z5k=;
	b=5ijqVGTUK1NqvvWSKx5UjaRDLuFwujjuYYOnm7QmHDCHxaATibgdfvJhJhiCRfnIGZ37
	 9wyY2uzkMnWsktDBFC93So86R3KhZUMPmmou4TXXAOVVmklRG+UrUd4k/gTQoTfXn7U01
	 wjzo25+eKC3TOb6X7wYVaZoPpDT0bpm88MbJtUxAazbDGQahp7zhpVzufZx6zVUbGKFo8
	 uDhSPD0qUQhZSdMiqe4XQ3ihKMjR0QfmmnaJMvhO+w9D9vN0mRiwh5HRx8sW0LsmRJy5x
	 poKzyFlshTASnsFkSefo9UoYRZSgtefz0dapTAcolauSYejzxc2AGvjCd3xxffW4UWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="B/PiJ2w+";
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D968606A330;
	Tue, 29 Dec 2026 04:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D968606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=B/PiJ2w+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798519574; bh=mLAWLtJjr/bE9nlPvhnE4GXwPzCgPgXPbFY1GYv0z5k=;
	h=From:To:Cc:Subject:Date;
	b=B/PiJ2w+ThfT9R+W23Rs977rraCpTPyi1lN3qJJJp3S2oIUuNuLTwePbRwBiUAxUH
	 KwPUbR4CQLOA+LNaKkjXK0m6nFugOFRaTe7jOKEsdpWix/6nB/5Q4flWXP98eXwWL4
	 ApTOw9TEgoeuA9CqTQbTsQeK6xHHQfQRr2J25hPw=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id B8B316E9; Tue, 29 Dec 2026 12:46:11 +0800
X-QQ-mid: xmsmtpt1798519571tu6u7s5li
Message-ID: <tencent_8108C5C1DBA0CDB62C9D62B83BE83657DC0A@qq.com>
X-QQ-XMAILINFO: MOnz+xTS1+9iesNRDlLT36zErnEZV3Ytk9255C4jeQ17VvJjAmxeJj0JqaybTE
	 5g4vDHsbBfW4Pfi47k9O1Znxfn4vqTiuQZoIYXdY50XLPrdLMfVSyd/nofUWh2hjSMfRAk/gL62H
	 j4A8TBswznCtiK+EgW5S+VA22nhDHun7gA0cH2OFT1YrA6vB1sybHXunK1lMROHxmhIpf+q9gWyP
	 HbkcEdfRYjFs2wEu4LQoSR9FYzRcVAxD4vEt/j32oA4oM2PbkKwi5kbQ2eRzSY5BYrzcUFRG0J/S
	 JMLmh29SvNKT4Nw9z1NqrVhCZzD57HwTKXod1+MTXC84F1e0rSG3+pzq+/8QWNRVd/aAGrcGK9KA
	 KaF8gCXC9OEdeurgGpRVk5R0eC5rQO7ENarcYB4Hg3t/e9E0eRLSWC3KOW8KKYeBI1M/zboPuG9T
	 n8eVrUR7XXVTwuNViv3yw5YuJEl5FG6DMfOv4rpkKRG4NqX0R4/tWQuklZwiDHPdjLQI7KfHnC9S
	 E2+uMtQvG4RvDIiECmPPNz/q+iUIcOMq1nKvn4ljYkDdpy/yLJ//7XFWaUiX1kdnp7A08Bxmfxia
	 4x6/mzNE5liRLDxwv+PIIDv2XSbhQPAVRfhqQwQM2GR149Btj0gQQxvEW8QgSJ6EY2Bux8Nf8tFI
	 LNIaQP4RASVELQ+rI6oJPdNIasSuY/EyXZWY8wZK86Z/lPGnh1/y49FOeEZhwv9QbgdeMVvw2qyW
	 72nfDiRDDBy3VE/goveqzUR/2DVz04lZtYiyAELAjri3lRW7968rBCoCa7BW2hAIY9/BSnwufrnn
	 rOIKRff0CsGzgeTfe3pzb6xiTHQuHDFXzo0fO0blHnkF6f/h6LwGaS/mqh6dk20YT/LAQj7HLXgh
	 kSbMyKE8UlDGeZ46hA41zOgLK+sWUX4ZY46anA/1vPIPGH1/vTCZDiQfGWcbRAK7SKDZ30+qLOL2
	 N1BonRGgA7ZRA/Z9io2KiuwPFwx3bY6RaJpEv5qtxEwY+h2j9SN0WBXEdWteQDTF8gvQrZE4rlly
	 nfDR2bobPdlhb+JRt6CkTDsBT3upCTJGoSI25say9T9qAqMok/ZCss5MPEPM3fD4R1Tkwga+DNM0
	 l4Nwiv
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Jingyi Sun <1045704958@qq.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>
Cc: Baoquan He <bhe@redhat.com>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	kexec@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH] initramfs: use exclusive end address for crashk_res in kexec_free_initrd()
Date: Tue, 29 Dec 2026 12:46:03 +0800
X-OQ-MSGID: <20261229044603.23947-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

struct resource uses an inclusive end address (crashk_res.end =
crash_base + crash_size - 1), whereas initrd_start/initrd_end and
free_initrd_mem(start, end) use half-open [start, end) intervals.

kexec_free_initrd() sets:

	unsigned long crashk_end = (unsigned long)__va(crashk_res.end);

without adding 1, leaving crashk_end 1 byte inside the crashkernel
reservation and unaligned (typically ending in 0xfff). When initrd
overlaps crashk_res and initrd_end > crashk_end, calling
free_initrd_mem(crashk_end, initrd_end) causes:
- On x86, free_init_pages() hits WARN_ON(begin_aligned != begin ||
  end_aligned != end) because free_initrd_mem() only page-aligns end.
- On 32-bit ARM, free_initrd_mem() does not round start when
  start != initrd_start and calls poison_init_mem() starting at
  __va(crashk_res.end), poisoning the last byte of the crashkernel area.
- When initrd is completely contained within crashk_res and ends at
  crashk_res.end + 1, initrd_end > crashk_end spuriously evaluates true
  and invokes free_initrd_mem() on a 1-byte unaligned range.

Return false early when !crashk_res.end (avoiding __va(0) when no
crashkernel is reserved) and compute crashk_end as
(unsigned long)__va(crashk_res.end) + 1 so the virtual address addition
yields the page-aligned exclusive end without passing an out-of-range
physical address to __va().

Discovered by a cross-layer static precondition analysis of
free_initrd_mem(), validated by code inspection across architectures,
and compile-tested on x86_64, arm64, and 32-bit ARM. Not dynamically
tested with an overlapping crashkernel/initrd boot layout.

Fixes: 9c15e852a524 ("[PATCH] kexec: fix in free initrd when overlapped with crashkernel region")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 init/initramfs.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/init/initramfs.c b/init/initramfs.c
index 11030cc..67aef92 100644
--- a/init/initramfs.c
+++ b/init/initramfs.c
@@ -670,8 +670,13 @@ void __weak __init free_initrd_mem(unsigned long start, unsigned long end)
 #ifdef CONFIG_CRASH_RESERVE
 static bool __init kexec_free_initrd(void)
 {
-	unsigned long crashk_start = (unsigned long)__va(crashk_res.start);
-	unsigned long crashk_end   = (unsigned long)__va(crashk_res.end);
+	unsigned long crashk_start, crashk_end;
+
+	if (!crashk_res.end)
+		return false;
+
+	crashk_start = (unsigned long)__va(crashk_res.start);
+	crashk_end   = (unsigned long)__va(crashk_res.end) + 1;
 
 	/*
 	 * If the initrd region is overlapped with crashkernel reserved region,
-- 
2.43.0

