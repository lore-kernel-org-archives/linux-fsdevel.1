Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590615;
	b=CxK0iTZcpOdvop+Rhxi3Xk+gGYjszfwAdX+61XhEmziZ/dYUXnSwIqpSlXPKNbOF0UWY
	 jA48vQnNkLupTltx3i1Iod64RTGcslQsORswaHy/cK8nbRwNoCnHsvtsf+eG5ATGPu0h4
	 dlI2MZ7NKjPMFuPbLwcXfgsTljt+UsuHHcu3O7qVZV3h5NlfwyhB+7EFMwEiJM4AYsnZb
	 hIPk2hQpT4M2XAO3EIDUwYD+yk74kLHjIEC1btA7NJ4lgHUCJXGNL2sgyjNjhJB39m/vB
	 KxSlDSWQnmQ51URLrFjjdNYKa/OwwMmzmiVZSbhgV0UqZZiDtdJuZacMbTI2OiGYFmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=81m3rZWIkhCxBfyXNPpWxbf3gHcghHTEK2yv5m1SL4w=;
	b=VXNxsvAamJOPYpJ63r+ycEL3sU6qHKn79zQjom2oQpGgYoyYa/mXUe6BcmVKHkIlwg1k
	 Cf9oOud4/XGDWaefpBH1BAztO5Z1kuFiLsj7uANYpD6GKalbKpOYnLEBWE1ZKOkYZjdKx
	 X2kEvvGF0ZnTlQUxWwa45liXI55J7YGJdTqYiB6ZUDbdiiP9ANqjMzXoYm+vIo3Rn8OG4
	 CHydsXPqQ/hH+hM95JTuZMfbYOz+HngN5osBsDuekgsQIrtmiJAK52UX66NWUySpJlQ+V
	 KFg84ExG5ksT3KNq5zWwwi5s2+wQo5TSIApxixqmxm7oYVBSTJCv2rOHTXg+7niYDJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBZpWMnm;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653A4606A321
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 20:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 653A4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBZpWMnm
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so671968c88.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 12:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590614; x=1797195414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=81m3rZWIkhCxBfyXNPpWxbf3gHcghHTEK2yv5m1SL4w=;
        b=SBZpWMnmO0aib8VQfoT3se5OlYY08/618rvtFegOseGug1uLWaedfL3HCYAe5DIuGi
         hlFHZMjcYsgf1DQCKBADXqbx87AK6XpP2CO3upqVjFWg1+IKsKOc2xuaBCxg/TYqTXsW
         gtfZksgjCjRcbfofl/eUUV0L0F036i6xneVZ3jiAymRij/uY5OOTp91AXQAP2abiYa+v
         w6jTJIgdGVJcBFPOhcN1dTrtOcYsgG+o7LQjaVNf/Bp2D0KKKw60Sp5jlNG5PR3dxvrH
         Wa40fpE3c4aMoTEahk29UPP73k6ghdAc7a/kEU/jWjvZBJPvNmvzq+OOzGgS7JBCWKvY
         uKog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590614; x=1797195414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=81m3rZWIkhCxBfyXNPpWxbf3gHcghHTEK2yv5m1SL4w=;
        b=2BPxPe7Fqfs+kXU+2IiV4pcN0fWjd+uk+Ift+uA+JS8Lnej7M5IeheVgKWA2CzeHbO
         HVkvGi8amCYgVcqXyjm5xUcj7h6CnjxZnmfHvMmn27G45tIOJ5KfR8wHltORL8VRZFFd
         ZouEqfH9Sd6xcOebRXEnsGSFMLRaFPc6khLLHViHzAEm6Xf0scPrB9w5TeixD8CvuYCK
         9eMo0+WJAWxHpMr0E4hvFpnkNsX6phJJRQRGpbN4ynz/sTzdK/9+QIFAqiWNRD6yeJkl
         fUEi+ddyALxRN3p8aI2cgUQBmCMjnSj4nutUKo9S6voMo5wyVuLKijpjwsSki6MvP6ko
         ogSQ==
X-Forwarded-Encrypted: i=1; AL+hErFr2P2FeIg+8UO20ZTY21p1PxgjdDveNCBTSuyQZ/Uep37pJ+MqZ28DBe1eVAio773MUDFCMQE1qm6PJuen@vger.kernel.org
X-Gm-Message-State: APuU4Z9e8/FTKfmM95O6bqgmAJe92kyh6bmVu7NwV8HbuvNkDfSkzfot
	c2Po08jmvduLf7dqKCDvLnHqgiPKpYdareHc8fa+HM4zhNMDRD9eqVTk
X-Gm-Gg: AZFdTZd6B8YExRXkqGxpt9PV05+dTcBfs3rnBwBOE1jegD1VK8SdKrWTAXoQKlrbNuV
	1b6iWITw4vVmGGu8TgPi8/muHGj2RHNUdMv21ZTUKmFjIf/6/KKWHcRH6nEuAIXUQSXD+NOnD3F
	LoYIyteFS3JMxSl3/TSi5QS33ZMiwJWV36h8hx00rFXHALQnDnCkurbty2KoXLgULwYI6sJ35OU
	diInfi5IKF0ke82XISS4iy58SPn+uzuubRQfAwivetctMM48jc+W9BF8g6L3DbG35u/Si96/PS6
	JS/jgK4Ukdp+LFkUaJHDXmbzpCJ9ixzeInMN050XLihszXW+1GBlFqd7IomKSV6cgyH6zUkFZeb
	kkhZm9H1omSmGHOyZpmRW+gxIFegJYzeUCuED+IaEzI5Oog54+J6Qlu8+6p7mXK5DmHhsEjaOy2
	MRIYKp1+++h/XNS/re2kmB3fmd1b224VRFkkxEFUAkwTEIN6Vw8H+YEaNXy0ie71Zp7PZX6ynT+
	QAcAp5BaUkfF6rTi/DWmbWY0BOknIiLqmn2N5ewAPed6Qx8REof5U4FMPvoKZ0dQ+xrC8WORaW8
	u7osdHNlb0bKuHk+591+tsd8f31i52r2xIrRK+cN36KC3Ootax2bdnbgs4WTHmbtyEOMoAV/jJV
	/
X-Received: by 2002:a05:701b:240d:b0:1ae:d447:6c84 with SMTP id a92af1059eb24-1b5cedcd9bbmr10529303c88.19.1796590614226;
        Sun, 06 Dec 2026 12:56:54 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm27368509c88.15.2026.12.06.12.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:56:53 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-fsdevel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 4/5] orangefs: prevent zero or overflowing sizes in orangefs_bufmap_initialize()
Date: Mon,  7 Dec 2026 04:56:41 +0800
Message-ID: <20261206205642.1575700-5-zong.carry@gmail.com>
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

orangefs_bufmap_initialize() validates ORANGEFS_dev_map_desc using
'< 0' checks and a 32-bit signed multiplication:

  if (user_desc->total_size != (user_desc->size * user_desc->count))

A descriptor with {total_size = 0, size = 65536, count = 65536} passes
all negativity, alignment, page-divisibility, and product checks.
orangefs_bufmap_alloc() then computes page_count = 0 and calls
kzalloc_objs(struct page *, 0), returning ZERO_SIZE_PTR (0x10), which
passes the '!bufmap->page_array' check and crashes inside
pin_user_pages_fast().  Reproduced on v6.19 with KASAN
(KASAN: null-ptr-deref in range [0x10-0x17] in gup_fast_fallback()).
Overflowing size * count to a smaller positive total_size likewise
desynchronizes desc_count from page_count.

Require strictly positive total_size, size, and count, and use
check_mul_overflow() to validate user_desc->size * user_desc->count.
Compile-tested against v7.4-rc5-gd14d00a5fea1.

An AI assistant was used to help draft this patch and changelog.

Fixes: 274dcf55bd4a ("Orangefs: kernel client part 3")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/orangefs/orangefs-bufmap.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/fs/orangefs/orangefs-bufmap.c b/fs/orangefs/orangefs-bufmap.c
index a557e1cf7436..249d6f9a5bb3 100644
--- a/fs/orangefs/orangefs-bufmap.c
+++ b/fs/orangefs/orangefs-bufmap.c
@@ -4,6 +4,7 @@
  *
  * See COPYING in top-level directory.
  */
+#include <linux/overflow.h>
 #include "protocol.h"
 #include "orangefs-kernel.h"
 #include "orangefs-bufmap.h"
@@ -477,6 +478,7 @@ static int orangefs_bufmap_map(struct orangefs_bufmap *bufmap,
 int orangefs_bufmap_initialize(struct ORANGEFS_dev_map_desc *user_desc)
 {
 	struct orangefs_bufmap *bufmap;
+	int expected_size;
 	int ret = -EINVAL;
 
 	gossip_debug(GOSSIP_BUFMAP_DEBUG,
@@ -486,9 +488,9 @@ int orangefs_bufmap_initialize(struct ORANGEFS_dev_map_desc *user_desc)
 		     user_desc->size,
 		     user_desc->count);
 
-	if (user_desc->total_size < 0 ||
-	    user_desc->size < 0 ||
-	    user_desc->count < 0)
+	if (user_desc->total_size <= 0 ||
+	    user_desc->size <= 0 ||
+	    user_desc->count <= 0)
 		goto out;
 
 	/*
@@ -510,7 +512,9 @@ int orangefs_bufmap_initialize(struct ORANGEFS_dev_map_desc *user_desc)
 		goto out;
 	}
 
-	if (user_desc->total_size != (user_desc->size * user_desc->count)) {
+	if (check_mul_overflow(user_desc->size, user_desc->count,
+			       &expected_size) ||
+	    user_desc->total_size != expected_size) {
 		gossip_err("orangefs error: user provided an oddly sized buffer: (%d, %d, %d)\n",
 			   user_desc->total_size,
 			   user_desc->size,
-- 
2.49.0

