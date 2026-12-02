Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181360;
	b=qacDV3kjG7QjS2ewQFahbqT5kBfkjYV82+Q3oO6gY8my6a11YCwo5NMOab7MiosQ8HNk
	 q0YWGgVvaZTpZonNIwXb3sAcBqcIsgr2x4jofyEcIH+HpJ0t9O9DikEF/ijCcgeGqx0Cs
	 HGU0k3ntWMAJ/76o4bsRUUL4gaBcRb2r2ZG8wgALs0l/f5JiotCE7jaSiHTgFr3vUu2iX
	 hhcPPOG5myU4STjI+loJrPF0/xB4dK69meGE6ajPbQHj82AutmZEMvBVLd8QQobufNjRV
	 HCS0ABiu4pZYuCE4xSOm5YkeqcgbyhOWoJI4c79vV6oGEVSxninPQJa9/N0xmPuI3mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NPZ9b0IE1mZpK1GUPjzCHEsy3SGwGI9IHJdymLogKkI=;
	b=Ob88xJ01AnOZmL98vNX9ybjZsdtchkhn+x9cMdQ++FsO5w/Sc2vQmgFkZakt5LmsN4Nt
	 fLfxMXmQr8POeLxbCVFDQDGH0mq0NqmV7RGtzykSxtMTb4bX4IYJ0ZBVUW2Y1+WiGMly6
	 0ZhCIIZCnF8/28lrYlX2I0WuykBGBk3mrM7+pwdqYiY84PBQ6eJLtrmXkK6tG196TE4XF
	 nj+/fhPhlYLj/nAYgXjhO+LpxjIR8vJnrYv3tqROC9FTFaehqhCI4D3m1oZeiTmvkEUrt
	 2PuGaAqMoX5mJHQLKasO0AGGNFLqXz4gYQsChhbiGTE5kyqpW4WmAfESJasaMQdp1dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDq91vvY;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEC5606A332
	for <linux-fsdevel@vger.kernel.org>; Wed,  2 Dec 2026 03:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DEC5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDq91vvY
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso5739787f8f.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 19:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181359; x=1796786159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NPZ9b0IE1mZpK1GUPjzCHEsy3SGwGI9IHJdymLogKkI=;
        b=wDq91vvY22rTL035xEDfjnMPc/qwSj18WtILmfq1rv/N/4fO8UFDmXjlxVWIYt0vMU
         4c6WFHuTew/33VsKYutRwWezGfxT/gAy3QjZ7ZtHeFVps/310PBB5Ums6npYqHgX1bJp
         2jOMhbbrA/IV2CoJsJB1B8Zn4ymgVzXUb1PncD0gw608YbLfMfh+xLPf/ObKqaZzJPic
         TUG3GTnnWzGK81MglXhJrrOZ7W9jFSHsZbXEhGVxgTuZcMuheuVtaZ5t9v8224nNy+/c
         +a32ZyTMW2z1R+yyi7fwtzP64HpsFlow6k7zs7wV8QXGEy3rJpy2NrkeROcTTJJrkB5z
         V3dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181359; x=1796786159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NPZ9b0IE1mZpK1GUPjzCHEsy3SGwGI9IHJdymLogKkI=;
        b=pz5eWff+3/F7OJsOfQd3GJtFZoR1LffwJHmN60Eflsz7v5TbETagKLM3dZ1JLRHV1k
         AEDXgjIaOXKGipR/NVuByR9pwB23mubkACVqInzPFqGzIi7KaGu+cfXf+kX4PEaBlUR4
         q15+Ew8k9p5srt+VfqSYhwTjxh+PVmj/sHTAJhhUZkLhTJv8yZzq5icBiz5Q26Tj292i
         XIzcwZyBfri1wHzTgQV1R0rETNyhfRZNJO07Lpcpz3WqFxI+F93aDgxfoEYKdoPkjlX6
         VIVzPXC+Vsi41W8rzNNS8hPJgloAGg47tZfd0oYv43uyMrrKEOOyRuada05ZilSYIhu3
         pHSw==
X-Forwarded-Encrypted: i=1; AL+hErFwZJPItGcPeXVeMo9QwthSfw+6UUTkdxUpxGQLryrUTmA17UM6o1F4AWUXVL+z31Qhn+cHPs0Zg2e6nMCw@vger.kernel.org
X-Gm-Message-State: APuU4Z8uYE60XQWr6lPOlC98g5qDXyR1yi4gEf0dl9zj7cV69QGHanR5
	OUJkcA8P6vsVjSW/Wpn7IjFx/9stz7Xp+8cD6Bznisc2RijIzHrwRtGF
X-Gm-Gg: AZFdTZenRyqkWD7c7z+LpvThgAoeCTOIbR5g4LqgX5TV6GQnzZGG1YzaOcLFajBFz/w
	YUcFOPvT/0idpZEiqJn9FTZ1ncmJLyN5FiIfjzZb1eVV69WTc5Ex/aoJxz8CTJE72DnQfvr4POP
	V28omIPBSfAdGSjCpBk+TcCnTwDhBUhweHCbAs5MhItCpu8QdixFpTJX5LjK6k1DL+FedkzwNEa
	6NQfTMxRIXIVnRLr+8hspydLN1lAd8NwpFtxS1SaAbi0bPfPhRu7Fw7geow/20E91ElFJ2IHiQZ
	krGIuTaBk5aBqKF9tU3W/KJivyinBdr6PyUbQxG5ubT2ccsEDARrXZiamNoKqwNWnuKQmEbmCxW
	DjyHsZQASOAS9pZf6040sE1OUsuynTsh8TQwn4w9zCB/sfFnllo/WNTDUniDOw1eGDmIJQEOFQE
	J+L3nTxlGvmsfJhJOlSVpYaj6ud3Se3GxLWheZMR9+/yYDdtME2Rp7kRKjWoj1+YDNz5fVRLtsI
	ScwSJHUSnuMAQgrmkH8gyo8tLQi55PvsXT5tZqKr4+rlLxFW8p49I2KQkE8UAjgCCqO3t7USyJE
	11c2AVHCvGzzM+Y3Miet0ad7NhdoqH1rE33f4g==
X-Received: by 2002:a05:6000:2602:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4abb3b42d6amr75325007f8f.13.1796181358586;
        Tue, 01 Dec 2026 19:15:58 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:57 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org
Subject: [RFC PATCH v2 08/22] isofs: Use PAGE_SIZE_MAX for zisofs_sink_page
Date: Wed,  2 Dec 2026 03:15:11 +0000
Message-ID: <20261202031533.1665444-9-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot size the static zisofs_sink_page[] array.

Size the array with PAGE_SIZE_MAX so that it can absorb a full page for
any supported page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/isofs/compress.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/isofs/compress.c b/fs/isofs/compress.c
index 2d23abaeb874..66cc6e36526c 100644
--- a/fs/isofs/compress.c
+++ b/fs/isofs/compress.c
@@ -23,7 +23,7 @@
 #include "zisofs.h"
 
 /* This should probably be global. */
-static char zisofs_sink_page[PAGE_SIZE];
+static char zisofs_sink_page[PAGE_SIZE_MAX];
 
 /*
  * This contains the zlib memory allocation and the mutex for the
