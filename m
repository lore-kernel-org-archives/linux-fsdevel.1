Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395502;
	b=DkJxHe2TTieS6vrsuqd81FhSTymwn16ehOeCK5haRdeh+b+/4NTa+kHojcRIUVO+W01h
	 0kC1lvjkvbD+Rtpyo9pE6KE8+aRCJ5cqJDZsE8DOCeOuQR7UqDcB1yLG0VrfC2EdaT7TO
	 A/zFYHQti2dOORx2phbCxdquO8LzoZxuvWAFNqxsmL4Z0TCwyZDo+SMJxh5+NSAUpvWNy
	 vbW5ldCk5aUm6NfCfJxgow/YGshHh6dF9gQ86hy1eqLv0PaxPQY7Hwe3IqmhWCKjl+31e
	 l1iP5AO5Ij4RKw85GvQ333j8Vo1aE2QMJW+lHiNKlf9rtir9ix4JHogk2JUCxPaCmzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=I0ULL0dCuQhAnJbd30bUQZmLCrEGGiegwejKRpPHQEc=;
	b=S2gIDIM8d70SaVAb3AYcTD9RGFYhGr8Kq1yr4iKeBHGT/lTopn5FvNLCSN1AtNKPjWHQ
	 N/tfFehWdF1oGC6xaKg1OgZ1Ej8EujFjKh2aM7Aec6DzJgvbO79ufhq0WvSP+CBqqOtRA
	 oQvj/sFqoli00y363DBPu+bWU+C9kOAJqf6vgMONHRZ8AVUm/1Cu5UlvazcNrPKCchs54
	 AQoRKdmxJe4/mKl1eV9nTFlJnhCtyOVfN4B2ZdCkuf71oGtH534EDyQJ4XBWeH/y0fSUV
	 XH4IpRUaYgc2YvxazMNU6wB3vf6ZI7VCeg3tgwNIxWDZ4wwOrmIVtjEwvCwiVtiVz8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJV+k0hF;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94E0606A322
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 14:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C94E0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJV+k0hF
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a9f9473029so552334b3a.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 06:45:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395501; x=1797000301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I0ULL0dCuQhAnJbd30bUQZmLCrEGGiegwejKRpPHQEc=;
        b=cJV+k0hFORxEbY/0gNlH9yZHqSqVDnevWtIkjWaUh7yT+tQ5owOZyYnJnfLG2Wh5mF
         YLLPzd04XaxgNIz6h1Mbl/zGQ+2lrVMZ0plTpKzCynVYz4QXLKUJ8Xj8/KeExv+asiFL
         UpPnQktke58fGuLExfPpTM992ObD43A0/KsPneFzt2cYIMPHxFhQZCxpLPl1KPzknmAa
         xCMqtaLvwpeJBe68BjH1SPGLzesM+/bM5rwFapcxOEOzVqaAyXBP4Ckx4kHaoq5vyElz
         Iyt4bHUy+tiw2YjI/xu82JaDSCtR1ktJwt5a5vytKzoefYYdufZXa7vWQ/a1Wk2Nc4+S
         CEqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395501; x=1797000301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I0ULL0dCuQhAnJbd30bUQZmLCrEGGiegwejKRpPHQEc=;
        b=26nRhUuFZ7g7bVzpByzk5Aakvwngx6kzPiSrFSER7g8yQQMGYHhYxZJYGC0YDq6nYR
         zTnVkiMV1iHGIQ0z5oB8VtWDDVHWP34NBGbJ2wj15UtpZL1Aov9ldo5CNK9NbbVjXWGc
         Q2GRNCNn4KJ/fi3FmnqwY5pZIxPj313jl68inra/XQ025yoilHbeh2ijjbXO+TrSsrdH
         97tHtuoJBXjPkSXuVmbDdTINoMCYu+xq9+NroatLsOW1eDWNxB+3nKgPIXpb7eUpSJa4
         p+q6fp7plpPUiYiZoz9ywBCo14cXnB23/VIi+xb3auvWKDARniUQmoe8+rhE0XD5ZOCC
         OHXw==
X-Gm-Message-State: APuU4Z9mUXuavIqxsjxZ1LkhnBQ+PbKy4wB8wiy8V4jZ1srA0q8+Tmmr
	XV2QwVGCOFKukHP4FzhyY7jvBnkgo8brHOSPGsl5x6OO6UEKl0m7YZkL
X-Gm-Gg: AZFdTZdk+i/NAl+sg4uK/CzkUfpn4rC34Tjh0qiifjG12KFfRXjUtZpEI2tPif00XvB
	KkDAQaaljEdFYwCUEChsnozjv3iLkTrX38cDBzcMgtZDBcyKuQR22ADr5QF3QFe4ggDj05YIDdp
	fPeitU7+h2DTsUIxfPtILQlOsVTVdSf7Fb6HnLkDFxnidYfun9FStSuaybcQqQ9rVg3EYlEHWGe
	bx+9YcSKLf3BDVwLIkcv7mp7yGpSnzsNS6v2m1QCEy/BuK92COhEPCqg0IGhUgkak9E3yGcrkxB
	J6Z0www/otild3zdvE79bWDlrtQxWlll702G64NqXvNMtWysb+/YzLWtPcM3c0aifRlbiYie9Qi
	fvvJD8qV/ABEbSzT0FpyZfB+WW6T6xyAnR6Af+G5nN0kDWi4tZUivjbvCI5RUqw19wM5Vr5C/+5
	5fo32Wd0V+05fed+RiGrjJVj4hI6KdjaKrw2mqUw61jaQRRz/235ZCSKfzSl68phxrPMB4Vy3bL
	WrmmR9s0g0z7lDiGd5MS5SaxsJRWB+OeH/WF8Zgv7MVPUvRCx8IS9dmUN8uUkjdRWgymK6XtE8W
	VrLsl9gZ/Qo7ZKXOY8OpfyMbaCmX6JpdyHUYJKnGqHNtbXGsHdWwvUDqOl4Oi4VFRcJY
X-Received: by 2002:aa7:8894:0:b0:8a5:97ca:1389 with SMTP id d2e1a72fcca58-8de2c860312mr2296050b3a.15.1796395500888;
        Fri, 04 Dec 2026 06:45:00 -0800 (PST)
Received: from localhost.localdomain ([101.132.132.191])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f109dbdsm1766406b3a.8.2026.12.04.06.44.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:45:00 -0800 (PST)
From: Xavier Xia <xavier.qyxia@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org,
	Xavier Xia <xavier.qyxia@gmail.com>
Subject: [PATCH] fs: mpage: account cgroup ownership after the folio is added to the bio
Date: Fri,  4 Dec 2026 22:44:40 +0800
Message-Id: <20261204144441.864090-1-xavier.qyxia@gmail.com>
X-Mailer: git-send-email 2.34.1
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

mpage_write_folio() accounts the folio before trying to add it to the
bio.  When bio_add_folio() fails, the bio is submitted and the folio is
retried from alloc_new, which accounts the same folio again.  A folio
that needs several attempts is therefore counted several times in the
round's cgroup ownership arbitration.

Account the folio after bio_add_folio() succeeded.  Failed attempts no
longer contribute, successful ones contribute exactly once, and the
bio submission order is unchanged.

Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>
---
 fs/mpage.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/mpage.c b/fs/mpage.c
index f02d8ebd72af..acf18cb8f342 100644
--- a/fs/mpage.c
+++ b/fs/mpage.c
@@ -607,12 +607,12 @@ static int mpage_write_folio(struct writeback_control *wbc, struct folio *folio,
 	 * the confused fail path above (OOM) will be very confused when
 	 * it finds all bh marked clean (i.e. it will not write anything)
 	 */
-	wbc_account_cgroup_owner(wbc, folio, folio_size(folio));
 	length = first_unmapped << blkbits;
 	if (!bio_add_folio(bio, folio, length, 0)) {
 		bio = mpage_bio_submit_write(bio);
 		goto alloc_new;
 	}
+	wbc_account_cgroup_owner(wbc, folio, folio_size(folio));
 
 	clean_buffers(folio, first_unmapped);
 
