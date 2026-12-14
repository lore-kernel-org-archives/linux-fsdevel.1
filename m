Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221969;
	b=yiorw3Y5NHqHIzK00nOoXnNAI5GFEIpygG5gDoHuWoR6G6jWt1JBKydFBlx5tpM872HF
	 euIT+N0IqyZRSWtv5cp4QWDm2NTwFjbGAAMLrZuj2bNE/O8MLMWyeWlh3xCQ4S8z59xml
	 7AwlLuGXPCDQj7kbMMgIr4qHyHjsR8E/FRmHEN6FEs8gnQeDKyOkiZmHuR2xJCXi6kK0R
	 FicgdHumXe6o5SLH57AXBPKXnvboi8MMvwcmHI10lR8ACy+QJ+PcVUDqnUcYW5GcdJ3BJ
	 qw366g9waXUdG2SixTk5w7Q7x1rud606fwyYseTdrx1uUnd+B8QRFeluZI4WGO+/ozw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tyx6KLIlykSi3smgE/O1kZBTeNvaN5XmXMPnxfQe2fw=;
	b=gDNls8MMJsQrRWwgkVpI9g7k6Zl1YWP4HJTZApRf2Tk6rkdXCjnT3CMaX8rG6ALXPKOx
	 lWTBa451QKRSYw5kWCd0k0rJmnfz6fG5AAhtAhYigpfegTbheEpA0UU8WqkR/HdstdRT8
	 n7KV5Z6nV6TBB95wwkg84hRkhggXRDYLekfpuuSTK0NFUHfHtu0F8t5aBQgww4s9+4c1V
	 G7as/HQsqwRXciynK8BkTJwiLY1Hz6irOXDmMn2uKeU4hKZ1100h4ESri3kAp2Oi0KaQ5
	 puzNN5f3Db8hV5a9ZoimwbFkcCzFo/GW56aTj8AabCmCVI+7rhbq7M77rNeW3FnkUQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QN+zSd29;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D14606A329
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 04:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D14606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QN+zSd29
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f03f3631b2so14388875ad.2
        for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 20:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221968; x=1797826768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tyx6KLIlykSi3smgE/O1kZBTeNvaN5XmXMPnxfQe2fw=;
        b=QN+zSd29U+pk9cMFeDzsE5JdKoccyz86EXvc2rRIdTDLtgy/vXFKSkAcXloRSi2SnJ
         0P4E794yMMgaLo7cs+Rxcqj4JLAmI9kt/NRCf6D5VbzULPl+2ozDQf7gSh9XEetXGjvm
         iHSq2+qHF9Nk5/NKyeBzGfetGnZHsM02o79x9wOguu//pGqzrcfbvyfhtXoWNxPDpDHa
         51ni+upeO7IHTTLdRUe9DD8f1vEFoZ6PskjiSnY+vGSvZYIx5bah2Ku6ipPs2hV/yA6I
         JsJA3MF0POiGcfFnCJvLC8Q215ATlTCBWV60DSu6SRcw2+uMiUV/M8xCXeWCOePjqzlV
         b5SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221968; x=1797826768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tyx6KLIlykSi3smgE/O1kZBTeNvaN5XmXMPnxfQe2fw=;
        b=18LrsN2C5ADjOiXmZo99+cisJNRxVBBKNZmMt37HYmGVMd4Ckn6+RCMP1mBrFHB6s0
         OmpuQBRyq8pqUt1ef3q5CXG2YRD63twoHPIUuL/tFdCbR/8z5ZLYuVlmA/nMlOWQt6kF
         swwtXcyaRdQh3z9ZpGBvc8zzhZJQYLdzy+9kETzUw8lwiz3sPjXhqPx763EZ69z9zOIT
         7HelLNQGdFomm+7JhZeOFzrpvxIKB+6pcSFP06/bdfUagXDkh0iKckbe5Xwejdc/MKcc
         4bZ7IF5g/9PJIFlRRa6SnzLy4y8HTy5iUGwCET0iUFJVsancCB0BBJxZIEAUgu98pRkY
         5zrw==
X-Forwarded-Encrypted: i=1; AL+hErGlTexBeJH5VoD6/tKpCVCwIBGjNB0qvuRGRnWOurupw1AFTdv2rql5IrctdtIrhtQ0JxDpiSgp0+WwFVbM@vger.kernel.org
X-Gm-Message-State: AB4q+uGnfSWhM6oiL0yh76uA7X4R+P8DvPHuHEDFGXUoHSxLwT9amYHu
	n8mo7/s9Yv6P8zEnfq4eCi1aymnEJiwnESWDzar3IQQbnvi/M4hyVEsB
X-Gm-Gg: AZFdTZcM/Ff9dHZZWQRQgovq/srJPGmQgmvOtYNTDS9BySr6jda179yGqIJwjjOXX5O
	TDZ6XwFD8TVFnlC4OuaBUHLzfLDoSnR7q1jcePDEJVPaiqNlg37kBGXNwIOdjhWup2/u447pCzP
	hBX4VipOZnVrNNO/lYDjqKQlPyNM/+R6L16nL2YXBQ6PXNbgxGYzMDYktQuGClvsZdYRyFyZS92
	ZwYybzZiJ5caeFXAQgr+AH5X9M0KH+JildYbtRvrTwNgc+aV01vsWMWsiEpCIaCIwF4KQ4wLYdg
	ZpdkZx6CjEK0/9NxEVVMYMvkmGASie+1GJ6nKwhtMjibwqzdOsAI80+6ICh+wvimzo0hT5cwFx9
	VterBUY6To+NIz3OtBr/iZpfS2ECdiqeOGsaJjXQag+rgD0OAXqBsqm7n3bucAz6DYAFEyoOz8Z
	PV5N/KbWKeNDrslPmT79CC7wjAbMA7Uq5KS6QJM935OoWum/ETKNzqCBgelZZVQ5dY9Md0Yjj3O
	+oEkopJwtddK9X9XCMbrZSGrla8skuCxi0jDfOWo/EkT7lD63J44LJG27f7tfqb6CVY8ixCBc8w
	tSE6qZ5E6GxWzCELbPrgHlR/xWV8LjkYm6IC0YwnJKj/PYep3WaKi4QgoI82tozUwzi/G233QJp
	w2gIsb/dS6y0hmen0PBlw8GBe9JfLX0O+YOtxqdOBjTqfpdJztZpQ3Zlk6FMFVU/JUg==
X-Received: by 2002:a17:903:3c67:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f49f544f80mr41693045ad.34.1797221968199;
        Sun, 13 Dec 2026 20:19:28 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb9398sm29031815ad.73.2026.12.13.20.19.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:19:27 -0800 (PST)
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
Subject: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Mon, 14 Dec 2026 09:49:15 +0530
Message-ID: <20261214041917.2370-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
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

__page_cache_alloc() is slated for removal [1], and its only callers
left are the two page allocations of ceph_pagelist. Patch 1 switches
them to alloc_page(). That also fixes their accounting with
CONFIG_MEM_ALLOC_PROFILING: today they are booked to a line of
pagemap.h (the /proc/allocinfo lines before and after are in the
patch). Patch 2 removes the function.

David Howells's ceph-iter work removes ceph_pagelist altogether [2].
This does not get in its way (it changes two lines that work deletes)
and lets __page_cache_alloc() go without waiting for it.

Patch 2 depends on patch 1. Both could go through the ceph tree with
an ack from the page cache side, or patch 2 can follow through mm once
patch 1 is in; whichever you prefer.

Based on v7.4-rc7. The patches also apply to the ceph testing branch,
mm-unstable and next-20261211 as of today, and none of those trees has
another user of __page_cache_alloc().

Testing (x86_64, GCC 15.2 and Clang 23.1):
- defconfig with CEPH_LIB and MEM_ALLOC_PROFILING builds without
  warnings after each patch, and the GCC kernels boot in QEMU.
- ceph_pagelist was exercised with a small test module (reserve,
  append, read back, release): /proc/allocinfo shows the pages at the
  two call sites, and at zero again after the release.
- allmodconfig with W=1, libceph as a module and built in: net/ceph/,
  fs/ceph/, drivers/block/rbd.o, mm/filemap.o and mm/readahead.o build
  without warnings, before and after.
- arm64 defconfig with Clang: the touched objects build.

Not tested: a Ceph cluster, other architectures, a whole allmodconfig
build. The test module is about 90 lines; I can send it if it is useful.

[1] https://lore.kernel.org/20260913-ceph-alloc-page-v1-0-c436f2f4c068@columbia.edu
[2] https://lore.kernel.org/20250313233341.1675324-21-dhowells@redhat.com

Aditya Merchant (2):
  libceph: use alloc_page() for ceph_pagelist pages
  mm: remove __page_cache_alloc()

 include/linux/pagemap.h | 5 -----
 net/ceph/pagelist.c     | 4 ++--
 2 files changed, 2 insertions(+), 7 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.53.0

