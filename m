Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221982;
	b=gQat7ThObmX12vzqU3nR2PQORolao6jpkVHbzx9cESRtWmsj6Zl5Fr8YDrcE65YPpTrE
	 5PUzTOz9PgeQOEWwCfx6ZG+uLMP8lhSnuZd2XOkNpyNmhiVQ6FKCrP5njq4zEPBqWLwF9
	 j7u1AJZg5jrPj4ZT61BAdvqEtFlR15fGQhOSvlQ74SDHNum8R2aQkLgrEMVvFw12ZH1Lr
	 SvXX5AADu8fz00GhfqZhbYTUH1NCG12u1cozH6Y11zvn9AOo5BknUnV4p5P8YCEb1s4e4
	 ZkkdXN8fEc1A4txh0E/oJuDi7oVR0IrWZlY/qQ44hN0wu4u6B7rEWcCPTyZgBK0U08w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i7/VktU8im1JWPcR5Z+uBca0/lGlvWvco/rXCJXobcQ=;
	b=UFwnp3obsaMO7+zbnl04pBGxv0A5TgXAWRWFx0dc1OJHzWRkLaCbv+lZgOHwCRtAq0CK
	 QR4rBczDk0pNTEnKvjDpvDRDfiUuXcwEywgJJyvGFywQwCEpD8jGfO54rsjYiuth5Yw9b
	 h5T+i5oa087Ec5ZeTflb5rgoi7ceYqpxUUXrhEsiksuYy8YtrCTVoYC6rWVAVfUjh7ufR
	 TUdRn3UHCX/AYEy11tED4FwEPu8ORBf7Qol56QGycFpNeTPoLvNbaDCOue1E0e/2PRmrg
	 pRiEvd68gHmg+6EvWAhRUTXfomchWgdz0BZrrXWhaDrkosrJ3Tvq7L9onJi7CwowNoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMTbTWnE;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F9D606A336
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 04:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F9D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMTbTWnE
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f47b6d9f93so20065525ad.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 20:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221981; x=1797826781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i7/VktU8im1JWPcR5Z+uBca0/lGlvWvco/rXCJXobcQ=;
        b=XMTbTWnELY4gtiJ0AmC7XSEyo/SgBZjM/XTb1EMbx3h0POvZ9jBWJRV5C0wm4yLnPc
         pK9P8jfF82HJtqppUW+uP7hd6zgKSpmuT9Im8L8LFfpddYe8klT9wd0XRPjPiTX4mDFK
         hJTKUySMDNUlplcGTM2nfp6Epw1/yY2HZRWO0JJWgvjvtxr9TzbFV7RRrnokSzZBLzXJ
         XdtJp5Rexd1V+UxxApOPCWC5/L6Gp7vZEjXvjqPRdL8oBGozzrfZ5Asp174lvTtxI9E2
         9bipV5fc2MPxdXLAeKOLLntTPZ4jwripusCLXNTqA+69hSq/iX+ZcvY/u5VcgGKXmlae
         JU6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221981; x=1797826781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i7/VktU8im1JWPcR5Z+uBca0/lGlvWvco/rXCJXobcQ=;
        b=OALbX4zzICtke4VEgeqQ6SBEGT0PcRJnvY6XoIuIi0VJxkES3/SyKcotRHPxntbyV3
         wl+zHvLO/g5BaxpQ5JZowB2O08iya07RECEc8kLgR25yKgwJijhYcU0fKgI1FFetlsvV
         rIQ2/0ubYUx2Xqakrm82CNwdf1gd6XHCLX2A99fYk56ANTcf+0/n29V93gcMOIk5O3gB
         qYQhh7fi8Szq3ek8oWmRM07m9TBkDBShl0fktM0tcCTcC5gBDJVXIXnGd0I6RPtaJzzA
         zoXaH30+Dl3GOAyngCoRLBbtmHVqzIjgGILGISruDh3hB2IHU3iVRaaDqESh0FZNWD6r
         ZWUg==
X-Forwarded-Encrypted: i=1; AL+hErG4BUho8gB5h5sgvpySEe2ni0+NLfSrMxY7pJqeJCEFFcFM8p+GxGtNfv2gxcTpxA+/tjfpTnKZ45rDkFJZ@vger.kernel.org
X-Gm-Message-State: APuU4Z8lWI1Rb8fldwO+1fNNQEoC23A04mHELdSQBPNkCgfwSCYXWQv4
	J34z8t0O1/HeWkd3zae0rLykVw6yBLyNlfJhI4faN3nbuxtWVU5HBL6/
X-Gm-Gg: AZFdTZf810qmJ/VqGjfKQg4qvMDzjrsqD7ZdWVAvyvDmyOErjC7zvD99+YadIOl9Cpe
	jNRGAgL+MCwFIYUILFcEojqIJ70YWs7g3V7cy4nZbuaFrRa88qu2MuHKpQA76F4+n/FfCsMRpV9
	Mhs2XjpoL+3YaRsE2vbx/LtNhJjoUvvWm9uFeY+EfNe4CvGzy2t74faDpGAObEpNMLoRl09QhHV
	uDienG/BGJovIcWPUXnfXvt/+f4VlcYbesDpgrUqXfAoaPyQ6HOAVgNgRukEcc/3mzA6iZD01uH
	mHbADF2yqDLJUm9n/dFtPL/UPWPMeV8N7+w8yDXR3osuLfwUWk/kyibjdRaPbzL3T5Cl62v1BR9
	LTPF/JAZpw8siaZJiUA/qtkhJJJReJx0Hk+eFgwns11JilRawTyfdJr+BwociM8OzHSQFam/u0Z
	rGigVzw9alvS4+vej4DB/fZIQqtL9+z3HU1Y2PIu//ab/D3aUARCf7Q31LAn6R6lX/d7uLPT1vo
	GJRG9Gt2VrBfnv1YqQYWT010jN5lSSrbcVUrbAl8/jf/ePYTAlaa9DBfMZVlFhsIo/U+qx7LndN
	1pqTLZTOKA8xz8HeinRJzt8Mk2SBat++76baKraOmg2QDOTsJ1kYRE1ACrQEE7C/osUfVtiRRdZ
	s9pb0pU+sTwULAiKqTc3j1Zy+mdak8o8Onlp1Tw9LndOuWXnCraW0GehNDPXAKHtrPA==
X-Received: by 2002:a17:902:c40f:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f4a93e8739mr40492985ad.20.1797221980929;
        Sun, 13 Dec 2026 20:19:40 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb9398sm29031815ad.73.2026.12.13.20.19.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:19:40 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] mm: remove __page_cache_alloc()
Date: Mon, 14 Dec 2026 09:49:17 +0530
Message-ID: <20261214041917.2370-3-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214041917.2370-1-adityamerchant08@gmail.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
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

The last two callers of __page_cache_alloc(), in net/ceph/pagelist.c,
now use alloc_page(). Remove the function.

page_cache_alloc() went the same way in commit 3f2ae4ebd53b ("mm:
remove page_cache_alloc()").

Assisted-by: Claude:mythos-5.2
Signed-off-by: Aditya Merchant <adityamerchant08@gmail.com>
---
 include/linux/pagemap.h | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a37367..76c14ac9ae44 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -659,11 +659,6 @@ static inline struct folio *filemap_alloc_folio_noprof(gfp_t gfp, unsigned int o
 #define filemap_alloc_folio(...)				\
 	alloc_hooks(filemap_alloc_folio_noprof(__VA_ARGS__))
 
-static inline struct page *__page_cache_alloc(gfp_t gfp)
-{
-	return &filemap_alloc_folio(gfp, 0, NULL)->page;
-}
-
 static inline gfp_t readahead_gfp_mask(struct address_space *x)
 {
 	return mapping_gfp_mask(x) | __GFP_NORETRY | __GFP_NOWARN;
-- 
2.53.0

