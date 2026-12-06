Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590613;
	b=dd/AKtHB31/Y6OFL/BVcKCmqX2I2nohAf4pvFzm1NqGQLXOwWWytGAqXxyBKbOGv4nvb
	 obZ+RLXVWHH1CfRxEydOa7OVMZiA9ncQw6tB8vJ9MI2+ZXWUi5D5lbikhxu3zGBkb9t18
	 1DDsoSbmTAMdw0oSRdpHnAzrcTx9uX3k/OgtCOieAETonfxU02tZAC8HwB1rV/JTroM7m
	 MIAQj3ActFhsXz0d2hNiMuVhG9TBfRN9B5ZcpZtIxVj9eS5QlExqnEvKxdxrDzsxp5Zz3
	 d3OWfjuWA5fSBhhwJRrjkW/NZFW9sart4GVFx/hodAvnzdgnM/2NQNwT2PzFsR5MMpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6eWlpqy1PWY268dbeRlJTN0V8z88VJVHT51uEOQ4S4w=;
	b=LeOOtQCkUst93TrzJLXxckETvCvs+DPOzliD9U2KjyJ0kwfHRc38yu5NosISZiKkV0S9
	 pFn/HfUel0g14aau0G/lWGpdIouBhzAefrAAL8W5A4p12VdjS54W2xznMivYD9kC7dIga
	 wn42XhKz+z9N3BTtI80OAr47A2PlH/XWhV5QsbKL+n2wIUalCTx5jEDGsBHOnpL6UHqx5
	 Lf7oi4haSrajHwHDvqttau4D3KQYcIre2iygo9Z3ilYo3uaRfpC7WxYnNWcEj7wapaLHH
	 j7R8b1l8cH94AbZ/6o+livEDF1RPOFybmGSqjlyE1lKmxjJmW/ULeML3RP2Ey/XM0Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xLTu5L4/";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BED8606A322
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 20:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BED8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLTu5L4/
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4515214c88.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 12:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590613; x=1797195413; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6eWlpqy1PWY268dbeRlJTN0V8z88VJVHT51uEOQ4S4w=;
        b=xLTu5L4/FLbaN5SS2ZJDbveXH9eyHwqfs7fxVbfT4Z7t9r6APX+9x5XSvYin1qVVX0
         1dZJ3ndDTb4gY1IW/DezjUUPKqkvj8QS9/4BTDX1qeIyrgf7piGstKqPNxIou7mAfHlg
         xQNC4Rgc6OQ6xN2sqvn5v3JvgTp2Wa/IJIrY59nf9i2SR7515sFxN+/Uadtkb6vEEmNd
         iI6+9DDMO6hZxo0kVvuG6dywUfOrrnrKCVYNNBKPMwFivFHN8eVezyI/Kh19QnKCA/PB
         YVqXj1HmYfstxwvfWF2tI8Dq8D8z6AHQbU9rhCsNg7SK3F59wbo1QH0UxsKkWnfs+VSA
         FnMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590613; x=1797195413;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6eWlpqy1PWY268dbeRlJTN0V8z88VJVHT51uEOQ4S4w=;
        b=E92McHFyOQbZokDA6O4MMs1fxP0uJt/6l1PMHA6sILyravNH8ES/r6itKRJHXqLm7o
         PrOrMrrDKRct2NUvL39Fy8/ZPvFTeSaqfJKoK0SFQATIFswySh3yM3ny32ztvhWw3jYd
         YPA9MKB73DSeU1WU9R/efViea1VMyOAZCUdyYvLeIyurBRc448Kkb/mkwOgVs3v7NPm4
         wNvTejHxW7QdHek8U6I7JyYh2ezdRK7VqkpcyiFh8udg3AsIv8WwK7m7fhcacjEhIAxl
         g/VxZUvaUQNRfPo2JnasdqvWjx3PeUgze6kMaxIEVG2s5BMgXsU7TqSYND0+LCmvu230
         blIQ==
X-Forwarded-Encrypted: i=1; AL+hErFqr4HGY2bF2BlwDibdvIcsnUy8fHbi4ZSMw9UyIA7dZT0Y4Lh8lRz4IQtdGKMSCYM9D4+n9iyYDw5pgh24@vger.kernel.org
X-Gm-Message-State: APuU4Z/GEPd13nLhXpR4MGgB0bYh0hg5rcHcmjWSMdjKh15eE+EADA4t
	LsKJwXz0lBqWPPBRtFq7hsDsigOkz373BBrjR5y/bZipnQg8W8UrUVHX
X-Gm-Gg: AZFdTZffdOXV2y6MpGPS7tELQRo7PzABe+O79qRMVK/u56ZFpcUGdbf9ivphq1Y45Rq
	8BefzWwgLN1G+H8DldYf7uPf2YWOBAM9Yx2O/qxemdvQMl+Javjq7tc7a/O+oMsLHzvD7g643yZ
	J/wf9CQciXy8OhS+c55mHMwMtv8UwzDPZHnQiAa4YGY3IxjbLBE3RWQmewiUNECXrPMJkXPgB1C
	8lzsdDDRJ9/2rQbYuN8vbT/3syhRat8v9zfDk0sRDI4exJ2KUq5Nkentu/jOO42mh5ZBiVJjFxc
	RJ/QRfYCkGVQ7nf8sIZ2im2IpTNIn3Rzo02/6nIVJoE5g6Wtv/z/ME5fu4XtzJ80AdTLZnhHuXL
	ewbYtB1w8pMMX7qpj7Jb3eiZpfKP1P4wgVBdh9OfdTmMhoSBeogN7gGA/Wbq5k99W6rW+dRcYNI
	fB3vK9HaAeRv55oMPhVuosHJNjqTAMW2BYym0l7lkdr75LYhxpgQPGp2ZMA3KbzcvMjYyDnwtK/
	WiWt/ZNdEfsfLXUgZzLIlrn2FVfuK+kMRNjiZOqG80MFOFb3o1ISNxMoftult0V3TJuneIe7dU3
	H5b322lAhti6slEWoOYxFb2gfnrBtDY3okEIu5vgvno5YwzGxhrvavR+
X-Received: by 2002:a05:7022:b1d0:10b0:141:5281:8a41 with SMTP id a92af1059eb24-1b5d70c4758mr7697673c88.9.1796590612429;
        Sun, 06 Dec 2026 12:56:52 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm27368509c88.15.2026.12.06.12.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:56:52 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-fsdevel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 3/5] orangefs: reject undersized readdir downcall trailers
Date: Mon,  7 Dec 2026 04:56:40 +0800
Message-ID: <20261206205642.1575700-4-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261206205642.1575700-1-zong.carry@gmail.com>
References: <20261206205642.1575700-1-zong.carry@gmail.com>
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

do_readdir() checks that op->downcall.trailer_size does not exceed
PART_SIZE, but does not verify that trailer_buf is non-NULL or that
trailer_size covers the mandatory struct orangefs_readdir_response_s
header (24 bytes).

Because parse_readdir() assigns:

  new->len = op->downcall.trailer_size -
      sizeof(struct orangefs_readdir_response_s);

a trailer smaller than 24 bytes (e.g., 8 bytes) underflows size_t
new->len to a huge value, writes struct orangefs_dir_part out of bounds
past the vzalloc(8) buffer, and leaves fill_from_part() unbounded.
Reproduced on v6.19 with KASAN (trailer_size = 8 hits
BUG: KASAN: vmalloc-out-of-bounds in orangefs_dir_more(), write of size
8 at trailer + 8).

Reject any READDIR downcall with a NULL trailer_buf or a trailer_size
smaller than sizeof(struct orangefs_readdir_response_s) with -EIO.
Compile-tested against v7.4-rc5-gd14d00a5fea1.

An AI assistant was used to help draft this patch and changelog.

Fixes: 480e3e532e31 ("orangefs: support very large directories")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/orangefs/dir.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/orangefs/dir.c b/fs/orangefs/dir.c
index 115b2c2f5269..8a5cef1aea2f 100644
--- a/fs/orangefs/dir.c
+++ b/fs/orangefs/dir.c
@@ -117,7 +117,10 @@ static int do_readdir(struct orangefs_dir *od, struct inode *inode,
 	 * The maximum size is size per entry times the 512 entries plus
 	 * the header.  This is well under the limit.
 	 */
-	if (op->downcall.trailer_size > PART_SIZE) {
+	if (!op->downcall.trailer_buf ||
+	    op->downcall.trailer_size <
+	    (__s64)sizeof(struct orangefs_readdir_response_s) ||
+	    op->downcall.trailer_size > PART_SIZE) {
 		vfree(op->downcall.trailer_buf);
 		od->error = -EIO;
 		return -EIO;
-- 
2.49.0

